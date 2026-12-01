// Anonymous usage tracking for NanoLearn analytics. Stores no name, email or IP.
(function () {
  var URL_ = "https://secgvlcrusnemhwlovml.supabase.co";
  var KEY = "sb_publishable_k9aEo-fouSsccq53uN4-hQ_uO3-Sv5C";
  var SLUGS = { "course-1": "gemini-your-day", "course-2": "hello-chatgpt", "course-3": "connect-claude-work",
                "course-4": "the-call-that-closes", "course-5": "cut-subscriptions" };
  var sid;
  try { sid = sessionStorage.getItem("nl_sid"); } catch (e) {}
  if (!sid) { sid = Math.random().toString(36).slice(2) + Date.now().toString(36); try { sessionStorage.setItem("nl_sid", sid); } catch (e) {} }
  var file = (location.pathname.split("/").pop() || "index.html").replace(".html", "");
  var course = SLUGS[file] || new URLSearchParams(location.search).get("course") || "";
  function rpc(name, body) {
    try {
      fetch(URL_ + "/rest/v1/rpc/" + name, { method: "POST", keepalive: true,
        headers: { "Content-Type": "application/json", apikey: KEY, Authorization: "Bearer " + KEY },
        body: JSON.stringify(body) }).catch(function () {});
    } catch (e) {}
  }
  window.NLTrack = function (type, slug) { rpc("log_event", { p_session: sid, p_type: type, p_page: location.pathname.slice(0, 80), p_course: slug || course }); };
  window.NLFeedback = function (data) { return fetch(URL_ + "/rest/v1/rpc/submit_feedback", { method: "POST",
    headers: { "Content-Type": "application/json", apikey: KEY, Authorization: "Bearer " + KEY }, body: JSON.stringify(data) }); };
  // Remember a friend's referral code from a shared link, for checkout.
  try { var ref = new URLSearchParams(location.search).get("ref"); if (ref && /^NL-[A-Z0-9]{6}$/i.test(ref)) localStorage.setItem("nl_ref", ref.toUpperCase()); } catch (e) {}
  if (/^admin/.test(file)) return;            // never track admin pages
  NLTrack("page_view");
  if (course) NLTrack("course_view");
})();
