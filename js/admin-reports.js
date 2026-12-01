// Analytics, coupons, licences, completions and feedback for the admin page.
// Runs only after the admin has passed password + authenticator sign-in (see admin-library.js).
(function () {
  var $ = function (id) { return document.getElementById(id); };
  function table(id, head, rows, empty) {
    var t = $(id); t.innerHTML = "";
    var tr = document.createElement("tr");
    head.forEach(function (h) { var th = document.createElement("th"); th.textContent = h; tr.appendChild(th); });
    t.appendChild(tr);
    if (!rows.length) { var r = document.createElement("tr"), td = document.createElement("td"); td.colSpan = head.length; td.textContent = empty; r.appendChild(td); t.appendChild(r); return; }
    rows.forEach(function (row) {
      var r = document.createElement("tr");
      row.forEach(function (v) { var td = document.createElement("td"); td.textContent = v === null || v === undefined ? "-" : String(v); r.appendChild(td); });
      t.appendChild(r);
    });
  }
  function pct(a, b) { return b ? Math.round(100 * a / b) + "%" : "-"; }
  function tile(label, value) {
    var li = document.createElement("li"); li.className = "card";
    var p1 = document.createElement("p"); p1.className = "meta"; p1.textContent = label;
    var p2 = document.createElement("p"); p2.className = "price"; p2.textContent = value;
    li.appendChild(p1); li.appendChild(p2); return li;
  }

  var started = false, prevReady = window.NLAdminReady;
  window.NLAdminReady = function (sb, can) {
    if (prevReady) prevReady(sb, can);
    if (started) return; started = true;
    function analytics() {
      var days = parseInt($("an-days").value, 10);
      Promise.all([sb.rpc("course_stats", { p_days: days }), sb.rpc("daily_visits", { p_days: days })]).then(function (r) {
        var cs = r[0].data || [], dv = r[1].data || [];
        if (r[0].error) { $("an-totals").textContent = "Analytics is not set up yet (run SQL 004)."; return; }
        var sum = function (k) { return cs.reduce(function (a, c) { return a + Number(c[k] || 0); }, 0); };
        var tot = $("an-totals"); tot.innerHTML = "";
        var visitors = dv.reduce(function (a, d) { return a + Number(d.visitors); }, 0);
        [["Visitors", visitors], ["Course views", sum("views")], ["Previews started", sum("previews")],
         ["Buy clicks", sum("buy_clicks")], ["Sales", sum("sales")], ["Revenue (Rs)", sum("revenue_inr")],
         ["View to sale", pct(sum("sales"), sum("views"))], ["Completions", sum("completions")]]
          .forEach(function (x) { tot.appendChild(tile(x[0], x[1])); });
        var g = {};
        cs.forEach(function (c) { var k = c.genre || "No genre"; g[k] = g[k] || { v: 0, s: 0, c: 0, n: 0 }; g[k].v += +c.views; g[k].s += +c.sales; g[k].c += +c.completions; g[k].n++; });
        table("an-genres", ["Genre", "Courses", "Views", "Sales", "View to sale", "Completions"],
          Object.keys(g).sort(function (a, b) { return g[b].v - g[a].v; }).map(function (k) { return [k, g[k].n, g[k].v, g[k].s, pct(g[k].s, g[k].v), g[k].c]; }), "No data yet.");
        table("an-courses", ["Course", "Genre", "Views", "Previews", "Buy clicks", "Sales", "View to sale", "Completions", "Rating", "Feedback"],
          cs.map(function (c) { return [c.title, c.genre, c.views, c.previews, c.buy_clicks, c.sales, pct(c.sales, c.views), c.completions, c.avg_rating, c.feedback_count]; }), "No data yet.");
        var d = $("an-daily"); d.innerHTML = "";
        var max = Math.max.apply(null, dv.map(function (x) { return +x.visitors; }).concat([1]));
        if (!dv.length) d.textContent = "No visits recorded yet.";
        dv.forEach(function (x) {
          var b = document.createElement("span"); b.className = "bar";
          b.style.height = Math.max(4, Math.round(80 * x.visitors / max)) + "px";
          b.title = x.day + ": " + x.visitors + " visitors"; d.appendChild(b);
        });
      });
    }
    $("an-days").addEventListener("change", analytics);

    function coupons() {
      sb.from("coupons").select("*").order("created_at", { ascending: false }).then(function (r) {
        table("cp-table", ["Code", "Type", "Off", "Used", "Expires", "Active"],
          (r.data || []).map(function (c) { return [c.code, c.kind, c.percent_off + "%", c.used_count + " of " + c.max_uses, c.expires_on, c.active ? "Yes" : "No"]; }),
          r.error ? "Coupons are not set up yet (run SQL 004)." : "No coupons yet.");
      });
    }
    $("cp-form").addEventListener("submit", function (e) {
      e.preventDefault();
      var code = $("cp-code").value.trim().toUpperCase();
      if (!/^[A-Z0-9-]{4,30}$/.test(code)) { $("lib-status").textContent = "Coupon code: 4 to 30 capital letters, numbers or dashes."; return; }
      sb.from("coupons").insert({ code: code, percent_off: +$("cp-pct").value, max_uses: +$("cp-uses").value, expires_on: $("cp-exp").value || null })
        .then(function (r) { $("lib-status").textContent = r.error ? "Could not create (code may exist)." : "Coupon " + code + " created."; coupons(); });
    });

    if (can("licences")) sb.from("orders").select("*").order("paid_at", { ascending: false }).limit(200).then(function (r) {
      table("li-table", ["Order", "Email", "Course", "Amount", "Coupon", "Status", "Devices", "Paid"],
        (r.data || []).map(function (o) { return [o.id, o.learner_email, o.course_slug, o.amount + " " + o.currency, o.coupon_code, o.status, o.devices_used + " of 2", (o.paid_at || "").slice(0, 10)]; }),
        "No orders yet. Orders appear here once payments are connected.");
    });
    if (can("completions")) sb.from("progress").select("*").limit(500).then(function (r) {
      table("co-table", ["Email", "Course", "Modules done", "Completed", "Certificate"],
        (r.data || []).map(function (p) { return [p.learner_email, p.course_slug, p.modules_done + " of " + p.modules_total, (p.completed_at || "").slice(0, 10), p.certificate_id]; }),
        "No learners yet.");
    });
    if (can("feedback")) sb.from("feedback").select("*").order("at", { ascending: false }).limit(200).then(function (r) {
      table("fb-table", ["Date", "Course", "Rating", "Recommend", "Helped", "Unclear", "Change", "Reply to"],
        (r.data || []).map(function (f) { return [(f.at || "").slice(0, 10), f.course_slug, f.rating, f.recommend, f.helped, f.unclear, f.change, f.reply_email]; }),
        "No feedback yet.");
    });
    if (can("analytics")) analytics();
    if (can("coupons")) { coupons(); refSettings(); }
    function refSettings() {
      sb.from("settings").select("*").then(function (x) {
        (x.data || []).forEach(function (s) {
          if (s.key === "referral_new_percent") $("ref-new-pct").value = s.value;
          if (s.key === "referral_reward_percent") $("ref-reward-pct").value = s.value;
        });
      });
    }
    $("ref-form").addEventListener("submit", function (e) {
      e.preventDefault();
      var a = +$("ref-new-pct").value, b = +$("ref-reward-pct").value;
      if (!(a >= 0 && a <= 100 && b >= 0 && b <= 100)) { $("lib-status").textContent = "Percentages must be between 0 and 100."; return; }
      Promise.all([sb.from("settings").update({ value: String(a) }).eq("key", "referral_new_percent"),
                   sb.from("settings").update({ value: String(b) }).eq("key", "referral_reward_percent")])
        .then(function (x) { $("lib-status").textContent = (x[0].error || x[1].error) ? "Could not save the referral settings." : "Referral settings saved."; });
    });
    if (can("staff")) staff();

    var LABEL = { library: "Library", analytics: "Analytics", coupons: "Coupons", licences: "Licences", completions: "Completions", feedback: "Feedback" };
    function staff() {
      sb.from("staff").select("*").order("created_at").then(function (res) {
        var t = $("st-table"), rows = res.data || [];
        table("st-table", ["Email", "Name", "Access", "Status", ""], rows.map(function (s) {
          var st = !s.active ? "Switched off" : s.user_id ? "Active" : s.invite_expires ? "Invited, code valid until " + s.invite_expires.slice(0, 10) : "Not signed up";
          return [s.email, s.name, s.role === "owner" ? "Everything (owner)" : (s.permissions || []).map(function (p) { return LABEL[p] || p; }).join(", ") || "Nothing", st, ""];
        }), "No staff yet.");
        var trs = t.querySelectorAll("tr");
        rows.forEach(function (s, i) {
          if (s.role === "owner") return;
          var cell = trs[i + 1].lastChild;
          function btn(label, fn) { var b = document.createElement("button"); b.type = "button"; b.className = "btn btn-text"; b.textContent = label; b.onclick = fn; cell.appendChild(b); }
          btn("Edit", function () {
            $("st-email").value = s.email; $("st-name").value = s.name || "";
            document.querySelectorAll("#st-form input[type=checkbox]").forEach(function (c) { c.checked = (s.permissions || []).indexOf(c.value) !== -1; });
            $("st-email").focus();
          });
          btn("Reset", function () {
            if (!confirm("Reset " + s.email + "? Their password and authenticator stop working and they get a new invite code.")) return;
            sb.rpc("reset_staff", { p_email: s.email }).then(function (x) { if (!x.error) showInvite(s.email, x.data); staff(); });
          });
          btn(s.active ? "Switch off" : "Switch on", function () {
            sb.rpc("set_staff_active", { p_email: s.email, p_active: !s.active }).then(staff);
          });
          btn("Remove", function () {
            if (confirm("Remove " + s.email + "? Their login is deleted.")) sb.rpc("remove_staff", { p_email: s.email }).then(staff);
          });
        });
      });
    }
    function showInvite(email, code) {
      var box = $("st-invite"); box.hidden = !code; if (!code) return;
      box.textContent = "Invite code for " + email + ": " + code + ". Valid for 7 days, works once. Send it with this page's address: " + location.origin + location.pathname;
    }
    $("st-form").addEventListener("submit", function (e) {
      e.preventDefault();
      var email = $("st-email").value.trim().toLowerCase();
      if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email)) { $("lib-status").textContent = "Enter a valid staff email."; return; }
      var perms = []; document.querySelectorAll("#st-form input[type=checkbox]:checked").forEach(function (c) { perms.push(c.value); });
      sb.rpc("save_staff", { p_email: email, p_name: $("st-name").value.trim(), p_perms: perms }).then(function (x) {
        if (x.error) { $("lib-status").textContent = "Could not save: " + x.error.message; return; }
        $("lib-status").textContent = "Saved " + email + "."; showInvite(email, x.data); $("st-form").reset(); staff();
      });
    });
  };
})();
