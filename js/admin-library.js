// Genre, course and schedule manager. Uses Supabase with the publishable key only.
// Access is enforced by the database (is_admin()), not by this page.
(function () {
  var URL_ = "https://secgvlcrusnemhwlovml.supabase.co";
  var KEY = "sb_publishable_k9aEo-fouSsccq53uN4-hQ_uO3-Sv5C";
  var sb = window.supabase.createClient(URL_, KEY);
  var $ = function (id) { return document.getElementById(id); };
  var genres = [], courses = [];
  var STATUSES = ["idea", "drafting", "review", "approved", "live"];

  function say(id, msg) { $(id).textContent = msg; }
  function el(tag, attrs, kids) {
    var e = document.createElement(tag);
    Object.keys(attrs || {}).forEach(function (k) { e[k] = attrs[k]; });
    (kids || []).forEach(function (c) { e.appendChild(typeof c === "string" ? document.createTextNode(c) : c); });
    return e;
  }

  $("lib-signin").addEventListener("submit", function (e) {
    e.preventDefault();
    say("lib-signin-status", "Signing in...");
    sb.auth.signInWithPassword({ email: $("lib-email").value.trim(), password: $("lib-password").value })
      .then(function (r) {
        if (r.error) { say("lib-signin-status", "Sign-in failed. Check the email and password."); return; }
        $("lib-password").value = "";
        mfaGate();
      });
  });
  $("lib-signout").addEventListener("click", function () {
    sb.auth.signOut().then(function () { location.reload(); });
  });

  var access = null;
  function can(p) { return access && access.permissions.indexOf(p) !== -1; }
  function load() {
    sb.rpc("my_access").then(function (a) {
      var me = a.data && a.data[0];
      if (!me) { $("lib-signin-card").hidden = false; say("lib-signin-status", "This account does not have staff access."); return; }
      access = me;
      $("lib-signin-card").hidden = true; $("lib-panels").hidden = false;
      $("who").textContent = "Signed in as " + (me.name || me.email) + (me.role === "owner" ? " (owner)" : "");
      // Show only what this person may use. The database enforces the same rules.
      document.querySelectorAll("[data-perm]").forEach(function (el) { el.hidden = !can(el.getAttribute("data-perm")); });
      if (can("library")) {
        Promise.all([
          sb.from("genres").select("*").order("sort_order"),
          sb.from("courses").select("*").order("created_at")
        ]).then(function (r) {
          if (r[0].error || r[1].error) { say("lib-status", "Could not load the library."); return; }
          genres = r[0].data; courses = r[1].data; render();
        });
      }
      if (window.NLAdminReady) window.NLAdminReady(sb, can);
    });
  }

  function genreSelect(current, onchange) {
    var s = el("select", { onchange: onchange });
    s.appendChild(el("option", { value: "", textContent: "No genre" }));
    genres.forEach(function (g) {
      var o = el("option", { value: g.id, textContent: g.name });
      if (g.id === current) o.selected = true;
      s.appendChild(o);
    });
    return s;
  }

  function render() {
    // Genres
    var gl = $("genre-list"); gl.innerHTML = "";
    genres.forEach(function (g, i) {
      var name = el("input", { type: "text", value: g.name, "aria-label": "Genre name" });
      var save = el("button", { className: "btn btn-secondary", type: "button", textContent: "Rename", onclick: function () {
        sb.from("genres").update({ name: name.value.trim() }).eq("id", g.id).then(function (r) { say("lib-status", r.error ? "Could not rename (name may exist)." : "Renamed."); load(); });
      } });
      var up = el("button", { className: "btn btn-text", type: "button", textContent: "Up", disabled: i === 0, onclick: function () { swap(i, i - 1); } });
      var down = el("button", { className: "btn btn-text", type: "button", textContent: "Down", disabled: i === genres.length - 1, onclick: function () { swap(i, i + 1); } });
      var count = courses.filter(function (c) { return c.genre_id === g.id; }).length;
      var del = el("button", { className: "btn btn-text", type: "button", textContent: "Delete", onclick: function () {
        if (!confirm("Delete this genre? Its " + count + " course(s) will move to 'No genre'.")) return;
        sb.from("genres").delete().eq("id", g.id).then(function () { say("lib-status", "Genre deleted."); load(); });
      } });
      gl.appendChild(el("li", { className: "card" }, [name, el("p", { className: "meta", textContent: count + " course(s)" }), el("div", { className: "btn-row" }, [save, up, down, del])]));
    });

    // Courses
    var cl = $("course-table"); cl.innerHTML = "";
    courses.forEach(function (c) {
      var gsel = genreSelect(c.genre_id, function () {
        sb.from("courses").update({ genre_id: gsel.value || null }).eq("slug", c.slug).then(function (r) { say("lib-status", r.error ? "Could not move." : "Moved to " + (gsel.options[gsel.selectedIndex].text) + "."); load(); });
      });
      var ssel = el("select", { onchange: function () {
        sb.from("courses").update({ status: ssel.value }).eq("slug", c.slug).then(function (r) { say("lib-status", r.error ? "Could not update status." : "Status updated."); load(); });
      } });
      STATUSES.forEach(function (s) { var o = el("option", { value: s, textContent: s }); if (s === c.status) o.selected = true; ssel.appendChild(o); });
      var date = el("input", { type: "date", value: c.draft_start || "", onchange: function () {
        sb.from("courses").update({ draft_start: date.value || null }).eq("slug", c.slug).then(function (r) { say("lib-status", r.error ? "Could not set date." : "Drafting date saved. Review and go-live dates update automatically."); load(); });
      } });
      var plan = c.draft_start ? "Review due " + c.review_due + ". Go live " + c.go_live_on + "." : "No drafting day set.";
      var tIn = el("input", { type: "text", value: c.title, "aria-label": "Course name" });
      var tSave = el("button", { className: "btn btn-secondary", type: "button", textContent: "Rename", onclick: function () {
        var v = tIn.value.trim(); if (v.length < 3) { say("lib-status", "Enter a course name."); return; }
        sb.from("courses").update({ title: v }).eq("slug", c.slug).then(function (r) { say("lib-status", r.error ? "Could not rename." : "Course renamed."); load(); });
      } });
      cl.appendChild(el("li", { className: "card" }, [
        el("label", { textContent: "Course name" }), tIn, tSave,
        el("label", { textContent: "Genre" }), gsel,
        el("label", { textContent: "Status" }), ssel,
        el("label", { textContent: "Drafting starts" }), date,
        el("p", { className: "meta", textContent: plan })
      ]));
    });
    var ng = $("new-course-genre"); ng.innerHTML = "";
    genres.forEach(function (g) { ng.appendChild(el("option", { value: g.id, textContent: g.name })); });
  }

  function swap(a, b) {
    var ga = genres[a], gb = genres[b];
    Promise.all([
      sb.from("genres").update({ sort_order: gb.sort_order }).eq("id", ga.id),
      sb.from("genres").update({ sort_order: ga.sort_order }).eq("id", gb.id)
    ]).then(load);
  }

  $("genre-add").addEventListener("submit", function (e) {
    e.preventDefault();
    var n = $("genre-new").value.trim(); if (n.length < 2) { say("lib-status", "Enter a genre name."); return; }
    var max = genres.reduce(function (m, g) { return Math.max(m, g.sort_order); }, 0);
    sb.from("genres").insert({ name: n, sort_order: max + 1 }).then(function (r) {
      say("lib-status", r.error ? "Could not add (it may already exist)." : "Genre added."); $("genre-new").value = ""; load();
    });
  });

  $("course-add").addEventListener("submit", function (e) {
    e.preventDefault();
    var t = $("new-course-title").value.trim(); if (!t) { say("lib-status", "Enter a course title."); return; }
    var slug = t.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "").slice(0, 60);
    sb.from("courses").insert({ slug: slug, title: t, genre_id: $("new-course-genre").value || null, status: "idea", draft_start: $("new-course-date").value || null })
      .then(function (r) { say("lib-status", r.error ? "Could not add (title may already exist)." : "Course added as an idea."); $("new-course-title").value = ""; load(); });
  });

  // ---- New staff: create password with invite code ----
  $("join-form").addEventListener("submit", function (e) {
    e.preventDefault();
    var email = $("join-email").value.trim().toLowerCase(), code = $("join-code").value.trim(), pass = $("join-pass").value;
    if (!email || !code) { say("join-status", "Enter your email and invite code."); return; }
    if (pass.length < 10) { say("join-status", "The password needs at least 10 characters."); return; }
    say("join-status", "Setting up...");
    function claim() {
      sb.rpc("claim_staff_invite", { p_code: code }).then(function (r) {
        if (r.error || !r.data) { say("join-status", "That invite code did not work. It may be wrong, used or older than 7 days. Ask the owner for a new one."); sb.auth.signOut(); return; }
        $("join-pass").value = ""; say("join-status", "Account ready. Now set up your authenticator app.");
        mfaGate();
      });
    }
    sb.auth.signUp({ email: email, password: pass }).then(function (r) {
      if (r.data && r.data.session) { claim(); return; }
      // Already registered: try signing in with this password, then claim.
      sb.auth.signInWithPassword({ email: email, password: pass }).then(function (s) {
        if (s.error) { say("join-status", "Could not create the account. If you already have one, sign in above, or ask the owner to reset you."); return; }
        claim();
      });
    });
  });

  // ---- Backup authenticator (second phone or second app) ----
  $("add-backup").addEventListener("click", function () {
    sb.auth.mfa.enroll({ factorType: "totp", friendlyName: "Backup " + Date.now() }).then(function (e) {
      if (e.error) { say("lib-status", "Could not start. Sign out and in again, then try."); return; }
      pendingFactor = e.data.id; backupMode = true;
      $("mfa-qr").src = e.data.totp.qr_code; $("mfa-secret").textContent = e.data.totp.secret;
      $("mfa-setup").hidden = false; $("mfa-card").hidden = false; $("lib-panels").hidden = true;
      say("mfa-status", "Scan this with your second phone or app, then enter its 6-digit code.");
    });
  });
  var backupMode = false;

  // ---- Two-factor sign-in (authenticator app, TOTP) ----
  var pendingFactor = null;
  function mfaGate() {
    sb.auth.mfa.getAuthenticatorAssuranceLevel().then(function (r) {
      var d = r.data || {};
      if (d.currentLevel === "aal2") { $("mfa-card").hidden = true; load(); return; }
      sb.auth.mfa.listFactors().then(function (f) {
        var totp = ((f.data && f.data.totp) || []).filter(function (x) { return x.status === "verified"; });
        $("lib-signin-card").hidden = true; $("mfa-card").hidden = false;
        if (totp.length) {
          pendingFactor = totp[0].id;
          $("mfa-setup").hidden = true;
          say("mfa-status", "Open your authenticator app and enter the 6-digit code for NanoLearn.");
        } else {
          sb.auth.mfa.enroll({ factorType: "totp", friendlyName: "NanoLearn admin " + Date.now() }).then(function (e) {
            if (e.error) { say("mfa-status", "Could not start set-up. Refresh and try again."); return; }
            pendingFactor = e.data.id;
            $("mfa-qr").src = e.data.totp.qr_code;
            $("mfa-secret").textContent = e.data.totp.secret;
            $("mfa-setup").hidden = false;
            say("mfa-status", "Scan the code with your authenticator app, then enter the 6-digit code it shows.");
          });
        }
      });
    });
  }
  $("mfa-form").addEventListener("submit", function (e) {
    e.preventDefault();
    var code = $("mfa-code").value.replace(/\s/g, "");
    if (!/^\d{6}$/.test(code)) { say("mfa-status", "Enter the 6-digit code."); return; }
    sb.auth.mfa.challengeAndVerify({ factorId: pendingFactor, code: code }).then(function (r) {
      if (r.error) { say("mfa-status", "That code did not work. Wait for a new code and try again."); return; }
      $("mfa-code").value = ""; $("mfa-card").hidden = true;
      if (backupMode) { backupMode = false; $("lib-panels").hidden = false; say("lib-status", "Backup authenticator added. Either phone's code now works."); return; }
      load();
    });
  });

  sb.auth.getSession().then(function (s) { if (s.data.session) mfaGate(); });
})();
