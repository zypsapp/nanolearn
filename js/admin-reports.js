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

  window.NLAdminReady = function (sb) {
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

    sb.from("orders").select("*").order("paid_at", { ascending: false }).limit(200).then(function (r) {
      table("li-table", ["Order", "Email", "Course", "Amount", "Coupon", "Status", "Devices", "Paid"],
        (r.data || []).map(function (o) { return [o.id, o.learner_email, o.course_slug, o.amount + " " + o.currency, o.coupon_code, o.status, o.devices_used + " of 2", (o.paid_at || "").slice(0, 10)]; }),
        "No orders yet. Orders appear here once payments are connected.");
    });
    sb.from("progress").select("*").limit(500).then(function (r) {
      table("co-table", ["Email", "Course", "Modules done", "Completed", "Certificate"],
        (r.data || []).map(function (p) { return [p.learner_email, p.course_slug, p.modules_done + " of " + p.modules_total, (p.completed_at || "").slice(0, 10), p.certificate_id]; }),
        "No learners yet.");
    });
    sb.from("feedback").select("*").order("at", { ascending: false }).limit(200).then(function (r) {
      table("fb-table", ["Date", "Course", "Rating", "Recommend", "Helped", "Unclear", "Change", "Reply to"],
        (r.data || []).map(function (f) { return [(f.at || "").slice(0, 10), f.course_slug, f.rating, f.recommend, f.helped, f.unclear, f.change, f.reply_email]; }),
        "No feedback yet.");
    });
    analytics(); coupons();
  };
})();
