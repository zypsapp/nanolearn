// NanoLearn payments: Supabase Edge Function "payments".
// Secrets (Supabase > Edge Functions > Secrets): CASHFREE_CLIENT_ID, CASHFREE_CLIENT_SECRET, CASHFREE_MODE (TEST or PROD).
// SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are provided by Supabase automatically.
// The secret key never leaves this function. Access is granted only after Cashfree itself says the order is PAID.

const CF_ID = Deno.env.get("CASHFREE_CLIENT_ID") ?? "";
const CF_SECRET = Deno.env.get("CASHFREE_CLIENT_SECRET") ?? "";
const PROD = (Deno.env.get("CASHFREE_MODE") ?? "TEST").toUpperCase() === "PROD";
const CF_BASE = PROD ? "https://api.cashfree.com/pg" : "https://sandbox.cashfree.com/pg";
const CF_VERSION = "2025-01-01";
const DB = Deno.env.get("SUPABASE_URL") + "/rest/v1";
// New Supabase projects provide secret keys in SUPABASE_SECRET_KEYS (JSON); older ones in SUPABASE_SERVICE_ROLE_KEY.
function serviceKey(): string {
  const legacy = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (legacy) return legacy;
  try { const k = JSON.parse(Deno.env.get("SUPABASE_SECRET_KEYS") ?? "{}"); return k.default ?? Object.values(k)[0] ?? ""; } catch { return ""; }
}
const SERVICE = serviceKey();
const SITE = "https://nanolearn.zypsapp.com";
const PRICE_INR = 99;   // Rs 99 before tax, the published price
const GST_RATE = 0.18;  // 18% GST added on top (domestic). Confirm with CA.

const CORS = {
  "Access-Control-Allow-Origin": SITE,
  "Access-Control-Allow-Headers": "authorization, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};
const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { ...CORS, "Content-Type": "application/json" } });

async function db(path: string, init: RequestInit = {}) {
  const r = await fetch(`${DB}/${path}`, {
    ...init,
    headers: { apikey: SERVICE, Authorization: `Bearer ${SERVICE}`, "Content-Type": "application/json", Prefer: "return=representation", ...(init.headers ?? {}) },
  });
  const text = await r.text();
  if (!r.ok) throw new Error(`db ${r.status}: ${text}`);
  return text ? JSON.parse(text) : null;
}
function cf(path: string, init: RequestInit = {}) {
  return fetch(`${CF_BASE}${path}`, {
    ...init,
    headers: { "x-client-id": CF_ID, "x-client-secret": CF_SECRET, "x-api-version": CF_VERSION, "Content-Type": "application/json", ...(init.headers ?? {}) },
  });
}

const EMAIL = /^[^@\s]{1,64}@[^@\s]{1,190}\.[^@\s]{2,}$/;
const PHONE = /^\+?[0-9 ]{10,16}$/;
const SLUG = /^[a-z0-9-]{3,80}$/;

async function setting(key: string, fallback: number) {
  const r = (await db(`settings?key=eq.${key}&select=value`))[0];
  const n = Number(r?.value);
  return Number.isFinite(n) && n >= 0 && n <= 100 ? n : fallback;
}

async function priceFor(courseSlug: string, couponCode: string | null, email = "") {
  const course = (await db(`courses?slug=eq.${courseSlug}&select=slug,title,status`))[0];
  if (!course) return { error: "course" };
  // While testing, review courses can be bought. In production only live courses.
  if (PROD && course.status !== "live") return { error: "course" };
  let amount = PRICE_INR, coupon = null, referral = null;
  if (couponCode) {
    const c = (await db(`coupons?code=eq.${encodeURIComponent(couponCode)}&select=*`))[0];
    const today = new Date().toISOString().slice(0, 10);
    if (c) {
      if (!c.active || c.used_count >= c.max_uses || (c.expires_on && c.expires_on < today)) return { error: "coupon" };
      if (c.kind === "referral" && email && c.owner_email && c.owner_email.toLowerCase() !== email) return { error: "coupon_owner" };
      amount = Math.round(PRICE_INR * (100 - c.percent_off)) / 100;
      coupon = c.code;
    } else {
      // A friend's referral code: a discount on a first purchase only, and never your own code.
      const r = (await db(`referral_codes?code=eq.${encodeURIComponent(couponCode)}&select=code,email`))[0];
      if (!r) return { error: "coupon" };
      if (email) {
        if (r.email === email) return { error: "own_code" };
        const before = await db(`orders?learner_email=eq.${encodeURIComponent(email)}&status=eq.paid&select=id&limit=1`);
        if (before.length) return { error: "not_new" };
      }
      const pct = await setting("referral_new_percent", 20);
      amount = Math.round(PRICE_INR * (100 - pct)) / 100;
      referral = r.code;
    }
  }
  const base = Math.max(1, amount);                       // Cashfree minimum is Rs 1
  const gst = Math.round(base * GST_RATE * 100) / 100;
  const total = Math.round((base + gst) * 100) / 100;
  return { course, base, gst, amount: total, coupon, referral };
}

async function rewardReferrer(order: Record<string, unknown>) {
  if (!order.referral_code) return;
  const r = (await db(`referral_codes?code=eq.${encodeURIComponent(String(order.referral_code))}&select=email`))[0];
  if (!r) return;
  const already = await db(`coupons?from_order=eq.${encodeURIComponent(String(order.id))}&select=code`);
  if (already.length) return;
  const pct = await setting("referral_reward_percent", 20);
  if (pct <= 0) return;
  const code = "R-" + crypto.randomUUID().replace(/-/g, "").slice(0, 8).toUpperCase();
  await db("coupons", { method: "POST", body: JSON.stringify({
    code, kind: "referral", percent_off: pct, max_uses: 1, owner_email: r.email, from_order: order.id,
  }) });
}

async function confirm(orderId: string) {
  const order = (await db(`orders?id=eq.${encodeURIComponent(orderId)}&select=*`))[0];
  if (!order) return { status: "unknown" };
  if (order.status === "paid") return { status: "paid", course: order.course_slug };
  const r = await cf(`/orders/${encodeURIComponent(orderId)}`);
  if (!r.ok) return { status: "pending" };
  const o = await r.json();
  if (o.order_status === "PAID" && Number(o.order_amount) === Number(order.amount) && o.order_currency === order.currency) {
    // Mark paid only once, even if the webhook and the return page arrive together.
    const updated = await db(`orders?id=eq.${encodeURIComponent(orderId)}&status=eq.pending`, {
      method: "PATCH", body: JSON.stringify({ status: "paid", paid_at: new Date().toISOString() }),
    });
    if (updated?.length && order.coupon_code) {
      await db(`rpc/use_coupon`, { method: "POST", body: JSON.stringify({ p_code: order.coupon_code }) });
    }
    if (updated?.length) await rewardReferrer(order);
    return { status: "paid", course: order.course_slug };
  }
  if (["EXPIRED", "TERMINATED"].includes(o.order_status)) {
    await db(`orders?id=eq.${encodeURIComponent(orderId)}&status=eq.pending`, { method: "PATCH", body: JSON.stringify({ status: "failed" }) });
    return { status: "failed" };
  }
  return { status: "pending" };
}

async function verifySignature(raw: string, ts: string, sig: string) {
  const key = await crypto.subtle.importKey("raw", new TextEncoder().encode(CF_SECRET), { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
  const mac = await crypto.subtle.sign("HMAC", key, new TextEncoder().encode(ts + raw));
  const expected = btoa(String.fromCharCode(...new Uint8Array(mac)));
  if (expected.length !== sig.length) return false;
  let diff = 0;
  for (let i = 0; i < expected.length; i++) diff |= expected.charCodeAt(i) ^ sig.charCodeAt(i);
  return diff === 0;
}

Deno.serve(async (req) => {
  try { return await handle(req); } catch (e) {
    console.error("payments error", e);
    // In test mode say what failed, to make setup problems easy to see. Never in production.
    return json({ error: "server", detail: PROD ? undefined : String((e as Error)?.message ?? e).slice(0, 300) }, 500);
  }
});

async function handle(req: Request): Promise<Response> {
  if (req.method === "OPTIONS") return new Response(null, { headers: CORS });
  if (req.method !== "POST") return json({ error: "method" }, 405);
  if (!CF_ID || !CF_SECRET) return json({ error: "not_configured" }, 503);

  // Cashfree webhook: verify the signature, then confirm with Cashfree directly.
  const sig = req.headers.get("x-webhook-signature");
  if (sig) {
    const raw = await req.text();
    const ts = req.headers.get("x-webhook-timestamp") ?? "";
    if (!(await verifySignature(raw, ts, sig))) return json({ error: "signature" }, 401);
    let orderId = "";
    try { orderId = JSON.parse(raw)?.data?.order?.order_id ?? ""; } catch { /* ignore */ }
    if (orderId) await confirm(orderId);
    return json({ ok: true });
  }

  let body: Record<string, unknown>;
  try { body = await req.json(); } catch { return json({ error: "bad_request" }, 400); }

  if (body.action === "quote" || body.action === "create") {
    const slug = String(body.course ?? ""), email = String(body.email ?? "").trim().toLowerCase();
    const phone = String(body.phone ?? "").replace(/\s/g, ""), code = body.coupon ? String(body.coupon).trim().toUpperCase() : null;
    if (!SLUG.test(slug)) return json({ error: "course" }, 400);
    const p = await priceFor(slug, code, body.action === "create" ? email : "");
    if (p.error) return json({ error: p.error }, 400);
    if (body.action === "quote") return json({ base: p.base, gst: p.gst, amount: p.amount, currency: "INR", title: p.course.title, coupon: p.coupon ?? p.referral });

    if (!EMAIL.test(email)) return json({ error: "email" }, 400);
    if (!PHONE.test(phone)) return json({ error: "phone" }, 400);
    if (body.consent !== true) return json({ error: "consent" }, 400);

    const id = "NL" + Date.now().toString(36).toUpperCase() + crypto.randomUUID().slice(0, 6).toUpperCase();
    await db("orders", { method: "POST", body: JSON.stringify({
      id, learner_email: email, learner_phone: phone, course_slug: slug, amount: p.amount, base_amount: p.base, gst_amount: p.gst, currency: "INR",
      coupon_code: p.coupon, referral_code: p.referral, status: "pending",
    }) });
    const r = await cf("/orders", { method: "POST", body: JSON.stringify({
      order_id: id, order_amount: p.amount, order_currency: "INR",
      customer_details: { customer_id: id, customer_email: email, customer_phone: phone },
      order_meta: { return_url: `${SITE}/welcome.html?order_id=${id}` },
      order_note: p.course.title.slice(0, 100),
    }) });
    const o = await r.json();
    if (!r.ok || !o.payment_session_id) {
      await db(`orders?id=eq.${id}`, { method: "PATCH", body: JSON.stringify({ status: "failed" }) });
      console.error("cashfree create failed", r.status, JSON.stringify(o).slice(0, 300));
      return json({ error: "gateway" }, 502);
    }
    return json({ order_id: id, payment_session_id: o.payment_session_id, mode: PROD ? "production" : "sandbox" });
  }

  if (body.action === "confirm") {
    const id = String(body.order_id ?? "");
    if (!/^NL[A-Z0-9]{8,30}$/.test(id)) return json({ error: "order" }, 400);
    return json(await confirm(id));
  }
  return json({ error: "action" }, 400);
}
