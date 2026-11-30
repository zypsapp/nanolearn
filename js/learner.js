// Learner accounts and course access. Uses the publishable key only; the database decides access.
(function () {
  var sb = window.supabase.createClient("https://secgvlcrusnemhwlovml.supabase.co", "sb_publishable_k9aEo-fouSsccq53uN4-hQ_uO3-Sv5C");
  var L = window.NLL = { sb: sb };
  L.$ = function (id) { return document.getElementById(id); };
  L.param = function (k) { return new URLSearchParams(location.search).get(k) || ""; };
  L.user = function () { return sb.auth.getSession().then(function (r) { return r.data.session ? r.data.session.user : null; }); };
  // Send to sign-in and come back here afterwards.
  L.requireUser = function () {
    return L.user().then(function (u) {
      if (!u) { location.href = "sign-in.html?next=" + encodeURIComponent(location.pathname.split("/").pop() + location.search); return new Promise(function () {}); }
      return u;
    });
  };
  // Create an account, or sign in if the email already has one.
  L.enter = function (email, password) {
    return sb.auth.signInWithPassword({ email: email, password: password }).then(function (r) {
      if (!r.error) return { ok: true };
      return sb.auth.signUp({ email: email, password: password }).then(function (s) {
        if (s.data && s.data.session) return { ok: true, created: true };
        if (s.data && s.data.user && !s.data.session) return { ok: false, msg: "Your account was created but could not be opened yet. Please email connect.nanolearn@gmail.com and we will switch it on." };
        return { ok: false, msg: /registered|exists/i.test((s.error || {}).message || "") ? "That email already has an account and the password is wrong." : "Could not sign in. Check your email and password." };
      });
    });
  };
  L.signOut = function () { return sb.auth.signOut().then(function () { location.href = "index.html"; }); };
  L.navAccount = function () {
    L.user().then(function (u) {
      var a = document.querySelector('.nav-list a[href="sign-in.html"]');
      if (u && a) { a.textContent = "My courses"; a.href = "my-courses.html"; }
    });
  };
  document.addEventListener("DOMContentLoaded", L.navAccount);
})();
