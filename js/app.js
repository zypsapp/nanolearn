/*
 * NanoLearn page script, integrated build v0.2 (Agent 4, coordinator).
 * Plain browser JavaScript. No build step, no dependencies.
 *
 * Rules for this file:
 * - Nothing here grants access. Access is decided on the server (Supabase row-level
 *   security, and the Cashfree webhook for payments).
 * - Every function in NL.stub is a STUB. Its comment says what replaces it and what the
 *   real call returns. Stubs return { notConnected: true }, so no page shows a result it does not have.
 * - Course names and prices are read from data/courses.json only. None are typed here or in the HTML.
 * - Pages load the catalogue with fetch(), so serve the folder over http. Opening the
 *   files with file:// will not load the course list.
 */
(function () {
  "use strict";

  var NL = (window.NL = {});

  // Owner decision, 30 Nov 2026: full refund within 7 days if the course will not load or play.
  NL.REFUND_WINDOW_DAYS = 7;

  // Session: learners are warned NL.SESSION_WARN_MINUTES before the idle timeout.
  // The idle length is not confirmed by the owner.
  NL.SESSION_IDLE_MINUTES = 30; // [SESSION_IDLE_MINUTES: to be confirmed by the owner]
  NL.SESSION_WARN_MINUTES = 2; // Owner brief: warn two minutes before a timeout.

  var ICON_ERROR =
    '<svg aria-hidden="true" focusable="false" width="20" height="20" viewBox="0 0 24 24" fill="none" ' +
    'stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">' +
    '<circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/>' +
    '<line x1="12" y1="16" x2="12.01" y2="16"/></svg>';

  NL.ICON_ERROR = ICON_ERROR;

  NL.$ = function (id) {
    return document.getElementById(id);
  };

  NL.esc = function (value) {
    return String(value === null || value === undefined ? "" : value).replace(/[&<>"']/g, function (ch) {
      return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[ch];
    });
  };

  NL.param = function (name) {
    return new URLSearchParams(window.location.search).get(name);
  };

  // Only pages in this build may be a "next" destination after sign-in.
  NL.safeNext = function (value) {
    var allowed = ["my-courses.html", "devices.html", "receipts.html", "welcome.html", "lesson.html", "add-device.html"];
    var path = String(value || "").split("?")[0];
    return allowed.indexOf(path) !== -1 ? String(value) : "my-courses.html";
  };

  // "Try again" buttons marked data-action="reload" reload the page.
  document.addEventListener("click", function (event) {
    if (event.target.closest && event.target.closest('[data-action="reload"]')) {
      window.location.reload();
    }
  });

  // ---- Storage on this device (notes and form drafts). Returns false when storage is unavailable. ----

  NL.store = {
    get: function (key) {
      try {
        return window.localStorage.getItem(key) || "";
      } catch (e) {
        return "";
      }
    },
    set: function (key, value) {
      try {
        window.localStorage.setItem(key, value);
        return true;
      } catch (e) {
        return false;
      }
    },
    remove: function (key) {
      try {
        window.localStorage.removeItem(key);
      } catch (e) {
        // Nothing to remove if storage is unavailable.
      }
    }
  };

  // ---- Course data: the single source is data/courses.json ----

  NL.loadCatalogue = function () {
    return fetch("data/courses.json", { cache: "no-store" }).then(function (res) {
      if (!res.ok) {
        throw new Error("Course data request failed: " + res.status);
      }
      return res.json();
    });
  };

  NL.findCourse = function (catalogue, slug) {
    var list = (catalogue && catalogue.courses) || [];
    for (var i = 0; i < list.length; i++) {
      if (list[i].slug === slug) {
        return list[i];
      }
    }
    return null;
  };

  // ---- Prices: amounts come from data/courses.json; the text is built here ----

  NL.money = function (amount, currency) {
    return (currency === "INR" ? "Rs " : "USD ") + amount;
  };

  NL.priceText = function (price) {
    return NL.money(price.amount, price.currency);
  };

  NL.priceLine = function (cat) {
    return NL.priceText(cat.prices.IN) + " in India. " + NL.priceText(cat.prices.OTHER) + " in other countries.";
  };

  // Fills every element with data-price="IN" or data-price="OTHER".
  NL.fillPrices = function (cat) {
    var els = document.querySelectorAll("[data-price]");
    for (var i = 0; i < els.length; i++) {
      var price = cat.prices[els[i].getAttribute("data-price")];
      if (price) {
        els[i].textContent = NL.priceText(price);
      }
    }
  };

  // ---- Price zone and rules (SPEC: country from mobile country code; Cashfree billing country is the final check) ----

  NL.isValidMobile = function (value) {
    return /^\+\d{1,3}[\s-]?\d[\d\s-]{5,14}$/.test(String(value || "").trim());
  };

  NL.priceZone = function (mobile) {
    if (!NL.isValidMobile(mobile)) {
      return null;
    }
    return String(mobile).replace(/[\s-]/g, "").indexOf("+91") === 0 ? "IN" : "OTHER";
  };

  NL.isValidEmail = function (value) {
    return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(String(value || "").trim());
  };

  NL.isMoney = function (value) {
    return /^\d+(\.\d{1,2})?$/.test(String(value || "").trim());
  };

  // Returns true or false, or null when the purchase date is unknown.
  NL.withinRefundWindow = function (purchasedAt) {
    var time = new Date(purchasedAt).getTime();
    if (isNaN(time)) {
      return null;
    }
    return Date.now() - time <= NL.REFUND_WINDOW_DAYS * 24 * 60 * 60 * 1000;
  };

  NL.daysSince = function (purchasedAt) {
    var time = new Date(purchasedAt).getTime();
    if (isNaN(time)) {
      return null;
    }
    return Math.floor((Date.now() - time) / (24 * 60 * 60 * 1000));
  };

  // Device name filled in for the learner, for example "Chrome on Android". Editable.
  NL.deviceName = function () {
    var ua = navigator.userAgent || "";
    var browser = /Edg\//.test(ua) ? "Edge" : /OPR\//.test(ua) ? "Opera" : /Firefox\//.test(ua) ? "Firefox" :
      /Chrome\//.test(ua) ? "Chrome" : /Safari\//.test(ua) ? "Safari" : "Browser";
    var os = /Android/.test(ua) ? "Android" : /iPhone|iPad|iPod/.test(ua) ? "iOS" : /Windows/.test(ua) ? "Windows" :
      /Mac OS X/.test(ua) ? "Mac" : /Linux/.test(ua) ? "Linux" : "device";
    return browser + " on " + os;
  };

  // ---- Form validation: errors sit beside the field and in a summary, and focus moves to the first error ----

  // The error element for a field is named by data-error-id, or else "<field id>-error".
  NL.errorFor = function (field) {
    return NL.$(field.getAttribute("data-error-id") || field.id + "-error");
  };

  NL.syncDescribedBy = function (field) {
    var ids = [];
    var hint = field.getAttribute("data-hint");
    if (hint) {
      ids.push(hint);
    }
    var err = NL.errorFor(field);
    if (err && !err.hidden) {
      ids.push(err.id);
    }
    if (ids.length) {
      field.setAttribute("aria-describedby", ids.join(" "));
    } else {
      field.removeAttribute("aria-describedby");
    }
  };

  NL.setFieldError = function (field, message) {
    var err = NL.errorFor(field);
    field.setAttribute("aria-invalid", "true");
    if (err) {
      err.innerHTML = ICON_ERROR + "<span>" + NL.esc(message) + "</span>";
      err.hidden = false;
    }
    NL.syncDescribedBy(field);
  };

  NL.clearFieldError = function (field) {
    var err = NL.errorFor(field);
    field.removeAttribute("aria-invalid");
    if (err) {
      err.hidden = true;
      err.innerHTML = "";
    }
    NL.syncDescribedBy(field);
  };

  NL.showSummary = function (form, failures) {
    var box = form.querySelector(".error-summary");
    if (!box) {
      return;
    }
    if (!failures.length) {
      box.hidden = true;
      box.innerHTML = "";
      return;
    }
    var heading =
      failures.length === 1 ? "There is 1 problem with this form." : "There are " + failures.length + " problems with this form.";
    var items = failures
      .map(function (f) {
        return '<li><a href="#' + f.field.id + '">' + NL.esc(f.message) + "</a></li>";
      })
      .join("");
    box.innerHTML = ICON_ERROR + '<div><p class="alert-title">' + heading + "</p><ul>" + items + "</ul></div>";
    box.hidden = false;
  };

  // rules: [{ field: element, message: string, valid: function() -> boolean }]
  NL.validate = function (form, rules) {
    rules.forEach(function (r) {
      NL.clearFieldError(r.field);
    });
    var failures = rules.filter(function (r) {
      return !r.valid();
    });
    failures.forEach(function (r) {
      NL.setFieldError(r.field, r.message);
    });
    NL.showSummary(form, failures);
    if (failures.length) {
      failures[0].field.focus();
      return false;
    }
    return true;
  };

  // A server error on one field: same display as a local check, and focus moves to the field.
  NL.failField = function (form, field, message) {
    NL.setFieldError(field, message);
    NL.showSummary(form, [{ field: field, message: message }]);
    field.focus();
  };

  NL.setStatus = function (id, message, kind) {
    var el = NL.$(id);
    if (!el) {
      return;
    }
    el.className = "status" + (kind === "error" ? " status-error" : kind === "success" ? " status-success" : "");
    el.innerHTML = message ? (kind === "error" ? ICON_ERROR : "") + "<span>" + NL.esc(message) + "</span>" : "";
  };

  // ---- Form drafts: fields marked data-draft keep what was typed on this device (session timeout promise) ----

  NL.draftKey = function (name) {
    return "nanolearn:draft:" + name;
  };

  NL.restoreDrafts = function () {
    var fields = document.querySelectorAll("[data-draft]");
    for (var i = 0; i < fields.length; i++) {
      (function (field) {
        var key = NL.draftKey(field.getAttribute("data-draft"));
        if (!field.value) {
          field.value = NL.store.get(key);
        }
        field.addEventListener("input", function () {
          NL.store.set(key, field.value);
        });
      })(fields[i]);
    }
  };

  // ---- Session timeout warning (learner pages; admin after sign-in) ----
  // A dialog opens NL.SESSION_WARN_MINUTES before the idle timeout. It shows no countdown.
  // Stay signed in extends the session. Esc closes the dialog without extending it.
  NL.session = {
    started: false,
    start: function (idleMinutes) {
      if (this.started) {
        return;
      }
      this.started = true;
      var idleMs = idleMinutes * 60000;
      var warnMs = NL.SESSION_WARN_MINUTES * 60000;
      var warnTimer = null;
      var endTimer = null;
      var dialog = null;
      var lastFocus = null;

      function clearTimers() {
        clearTimeout(warnTimer);
        clearTimeout(endTimer);
      }

      function reset() {
        if (dialog) {
          return;
        }
        clearTimers();
        warnTimer = setTimeout(openDialog, idleMs - warnMs);
        endTimer = setTimeout(timeOut, idleMs);
      }

      function closeDialog() {
        if (!dialog) {
          return;
        }
        document.body.removeChild(dialog);
        dialog = null;
        if (lastFocus && lastFocus.focus) {
          lastFocus.focus();
        }
      }

      function onKey(event) {
        if (event.key === "Escape") {
          event.preventDefault();
          closeDialog();
          return;
        }
        if (event.key !== "Tab" || !dialog) {
          return;
        }
        var items = Array.prototype.slice.call(dialog.querySelectorAll("h2[tabindex], button"));
        var first = items[0];
        var last = items[items.length - 1];
        if (event.shiftKey && document.activeElement === first) {
          event.preventDefault();
          last.focus();
        } else if (!event.shiftKey && document.activeElement === last) {
          event.preventDefault();
          first.focus();
        }
      }

      function endSession(target) {
        clearTimers();
        closeDialog();
        function go() {
          window.location.assign(target);
        }
        NL.stub.signOut().then(go, go);
      }

      function stay() {
        closeDialog();
        NL.stub.extendSession().then(reset, reset);
      }

      function timeOut() {
        endSession("sign-in.html?reason=timeout");
      }

      function openDialog() {
        if (dialog) {
          return;
        }
        lastFocus = document.activeElement;
        dialog = document.createElement("div");
        dialog.className = "dialog-scrim";
        dialog.innerHTML =
          '<div class="dialog" role="dialog" aria-modal="true" aria-labelledby="session-heading">' +
          '<h2 id="session-heading" tabindex="-1">Are you still there?</h2>' +
          "<p>You have not used NanoLearn for a while. Stay signed in to keep your place. " +
          "Drafts of the refund and checkout forms are kept on this device.</p>" +
          '<div class="btn-row">' +
          '<button class="btn" type="button" data-session-stay>Stay signed in</button>' +
          '<button class="btn btn-secondary" type="button" data-session-out>Sign out</button>' +
          "</div></div>";
        document.body.appendChild(dialog);
        dialog.addEventListener("click", function (event) {
          if (event.target.closest && event.target.closest("[data-session-stay]")) {
            stay();
          } else if (event.target.closest && event.target.closest("[data-session-out]")) {
            endSession("sign-in.html?reason=signed-out");
          }
        });
        dialog.addEventListener("keydown", onKey);
        dialog.querySelector("h2").focus();
      }

      ["pointerdown", "keydown", "scroll", "touchstart"].forEach(function (name) {
        document.addEventListener(name, reset, { passive: true });
      });
      reset();
    }
  };

  // ---- STUBS: replace each body with the real call. None of these grant access. ----
  // Each stub's comment gives the shape the real call should return.

  NL.stub = {
    // STUB: Supabase Auth email one-time code. Replace with supabase.auth.signInWithOtp({ email }).
    // Returns { ok: true } or { error: "network" }.
    sendSignInCode: function (email) {
      return Promise.resolve({ notConnected: true, email: email });
    },

    // STUB: Supabase Auth verify. Replace with supabase.auth.verifyOtp({ email, token: code, type: "email" }).
    // Returns { ok: true } or { error: "wrong_code" | "expired" | "too_many" | "network" }.
    verifySignInCode: function (email, code) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: end the session. Replace with supabase.auth.signOut().
    signOut: function () {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: keep the session alive after "Stay signed in". Replace with a session refresh.
    extendSession: function () {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: server route that creates a Cashfree order and returns the payment page URL as redirectUrl.
    // Only the course slug, the email and the price zone are sent. The mobile number is not sent.
    // Access is granted later, only after the Cashfree webhook is verified on the server.
    startCheckout: function (details) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: server route that reads the order status (written by the verified Cashfree webhook).
    // Returns { status: "confirmed" | "failed" | "bank_pending" | "country_mismatch", country, price }.
    // Anything else is shown as "confirming". country and price are used only for country_mismatch.
    getOrderStatus: function (orderId) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: server route returning the learner's courses. Item shape: { slug, completedModules }.
    getEnrolments: function () {
      return Promise.resolve({ notConnected: true, items: [] });
    },

    // STUB: server route returning progress for one course. Shape: { completedModules }.
    getProgress: function (slug) {
      return Promise.resolve({ notConnected: true, completedModules: 0 });
    },

    // STUB: server route that saves a finished lesson. Replace with a Supabase insert under row-level security.
    // Returns { ok: true } or { error }.
    saveProgress: function (slug, lessonNo) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: server route that issues the certificate PDF once every module is complete. Returns { ok }.
    downloadCertificate: function (slug) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: is this device already on the account? Returns
    // { status: "known" | "new" | "full", devicesInUse, limit, suggestedName }.
    // "new" means fewer than the limit are in use; "full" means both are in use.
    checkDevice: function (slug, lessonNo) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: add this device to the account. Returns { ok: true } or { error: "full" | "network" }.
    addDevice: function (name) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: server route returning devices on the account. Item shape: { id, name, lastUsed, current }.
    // limit is 2 per account, shared across all NanoLearn courses (owner decision).
    getDevices: function () {
      return Promise.resolve({ notConnected: true, items: [], limit: 2 });
    },

    // STUB: server route that removes a device from the account.
    // Returns { ok: true }, { alreadyRemoved: true } or { error: "network" }.
    removeDevice: function (deviceId) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: server route returning the learner's orders.
    // Item shape: { orderId, slug, title, date, purchasedAt, amountText, statusText }.
    getReceipts: function () {
      return Promise.resolve({ notConnected: true, items: [] });
    },

    // STUB: server route that returns a short-lived invoice PDF link for one order. Returns { url }.
    downloadInvoice: function (orderId) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: server route for a refund request or a message (kind: "refund" or "message").
    // The server checks the 7-day window and records the request. The page never decides approval.
    // Returns { ok: true } or { error: "already_refunded" | "request_open" | "network" }.
    sendRefundRequest: function (payload) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: Bunny Stream signed, short-lived URL with a licence-ID watermark.
    // The server issues it only after an access check. Return { url: null } until connected.
    getLessonVideoUrl: function (slug, lessonNo) {
      return Promise.resolve({ notConnected: true, url: null });
    },

    // STUB: caption track (WebVTT) for the lesson video. Captions are required on all video.
    getCaptionUrl: function (slug, lessonNo) {
      return Promise.resolve({ notConnected: true, url: null });
    },

    // STUB: admin sign-in with password and two-factor code, on a separate admin login.
    // Returns { ok: true } or { error }.
    adminSignIn: function (email, password, code) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: admin order search by email or order ID. Returns { items } with
    // item shape { orderId, email, title, date }.
    searchOrders: function (query) {
      return Promise.resolve({ notConnected: true, items: [] });
    },

    // STUB: admin reads one order. Returns { order } with shape
    // { orderId, email, title, purchasedAt, amount, currency, statusText, status }.
    // status is "paid", "refund_pending", "refunded" or "refunded_full".
    getAdminOrder: function (orderId) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: admin issues a refund. Sends to Cashfree, then the webhook sets Pending and later Refund complete.
    // payload: { orderId, amount, reason, note, code }. Returns { ok: true, status: "pending" } or
    // { error: "wrong_code" | "cashfree_rejected" | "already_refunded" | "amount_too_high" | "network" }.
    issueRefund: function (payload) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: admin saves a course name. Replace with a database update. data/courses.json is the seed only.
    saveCourseName: function (slug, title) {
      return Promise.resolve({ notConnected: true });
    },

    // STUB: admin saves the two prices. prices: { IN: number, OTHER: number }.
    savePrices: function (prices) {
      return Promise.resolve({ notConnected: true });
    }
  };

  NL.pages = {};

  // ---- Catalogue (index.html) ----
  NL.pages.catalogue = function () {
    var list = NL.$("course-list");
    var error = NL.$("catalogue-error");
    NL.loadCatalogue()
      .then(function (cat) {
        list.innerHTML = cat.courses
          .map(function (c) {
            var href = "course.html?course=" + encodeURIComponent(c.slug);
            return (
              '<li class="card course-card">' +
              '<p class="card-outcome">' + NL.esc(c.outcome) + "</p>" +
              '<h3><a class="card-link" href="' + href + '">' + NL.esc(c.title) + "</a></h3>" +
              '<p class="meta">Total time: ' + NL.esc(c.totalTime) + ". Level: " + NL.esc(c.level) + ".</p>" +
              '<p class="meta">' + NL.esc(NL.priceLine(cat)) + "</p>" +
              '<p><a href="' + href + '">View course<span class="sr-only">: ' + NL.esc(c.title) + "</span></a></p>" +
              "</li>"
            );
          })
          .join("");
      })
      .catch(function () {
        error.hidden = false;
      });
  };

  // ---- Course page (course.html?course=slug) ----
  NL.pages.course = function () {
    var slug = NL.param("course");
    NL.loadCatalogue()
      .then(function (cat) {
        var c = NL.findCourse(cat, slug);
        if (!c) {
          NL.$("course-title").textContent = "Course not found";
          NL.$("course-missing").hidden = false;
          return;
        }
        document.title = c.title + " | NanoLearn";
        NL.$("course-title").textContent = c.title;
        NL.$("course-outcome").textContent = c.outcome;
        NL.$("course-time").textContent = c.totalTime;
        NL.$("course-level").textContent = c.level;
        // The course page cannot know the country yet (it is taken from the mobile number at checkout),
        // so the button names both prices.
        NL.$("course-buy").textContent = "Buy for " + NL.priceText(cat.prices.IN) + " or " + NL.priceText(cat.prices.OTHER);
        NL.$("course-buy").href = "checkout.html?course=" + encodeURIComponent(c.slug);
        NL.$("course-prices").innerHTML = ["IN", "OTHER"]
          .map(function (zone) {
            var p = cat.prices[zone];
            return '<p class="price">' + NL.esc(NL.priceText(p)) + '</p><p class="meta">' + NL.esc(p.label) + ". Tax shown at checkout.</p>";
          })
          .join("");
        NL.$("course-modules").innerHTML = c.modules
          .map(function (m, i) {
            return (
              '<li class="module-row">' +
              '<span class="num">' + (i + 1) + "</span>" +
              '<span class="module-title">' + NL.esc(m.title) + "</span>" +
              '<span class="meta">' + NL.esc(m.minutes) + "</span>" +
              (i === 0 ? '<span class="badge badge-info">Free preview</span>' : "") +
              "</li>"
            );
          })
          .join("");
      })
      .catch(function () {
        NL.$("course-error").hidden = false;
      });
  };

  // ---- Checkout (checkout.html?course=slug) ----
  NL.pages.checkout = function () {
    var slug = NL.param("course");
    var form = NL.$("checkout-form");
    var email = NL.$("email");
    var mobile = NL.$("mobile");
    var terms = NL.$("terms");
    var pay = NL.$("pay-button");

    NL.loadCatalogue()
      .then(function (cat) {
        var c = NL.findCourse(cat, slug);
        if (!c) {
          NL.$("checkout-course").textContent = "We could not find this course.";
          form.hidden = true;
          return;
        }
        NL.$("checkout-course").textContent = c.title;
        NL.$("checkout-back").href = "course.html?course=" + encodeURIComponent(c.slug);

        function updatePrice() {
          var zone = NL.priceZone(mobile.value);
          NL.$("checkout-price").textContent = zone
            ? "Price: " + NL.priceText(cat.prices[zone]) + " (" + cat.prices[zone].label + "). Tax shown at checkout."
            : "Price: " + NL.priceText(cat.prices.IN) + " for India or " + NL.priceText(cat.prices.OTHER) +
              " for other countries. Enter your mobile number to see your price.";
        }
        mobile.addEventListener("input", updatePrice);
        updatePrice();

        function paymentUnreachable() {
          pay.disabled = false;
          pay.textContent = "Try again";
          NL.setStatus("checkout-status", "We could not reach the payment page. Try again in a few minutes.", "error");
        }

        form.addEventListener("submit", function (event) {
          event.preventDefault();
          var ok = NL.validate(form, [
            {
              field: email,
              message: "Enter an email address, like name@example.com.",
              valid: function () { return NL.isValidEmail(email.value); }
            },
            {
              field: mobile,
              message: "Enter a mobile number with its country code, like +91 98765 43210.",
              valid: function () { return NL.isValidMobile(mobile.value); }
            },
            {
              field: terms,
              message: "Tick the box to agree to the terms to continue.",
              valid: function () { return terms.checked; }
            }
          ]);
          if (!ok) {
            return;
          }
          pay.disabled = true;
          NL.setStatus("checkout-status", "Preparing your payment.", "");
          NL.stub
            .startCheckout({ course: c.slug, email: email.value.trim(), zone: NL.priceZone(mobile.value) })
            .then(function (res) {
              if (res && res.redirectUrl) {
                NL.setStatus("checkout-status", "Taking you to the payment page.", "");
                window.location.assign(res.redirectUrl);
                return;
              }
              paymentUnreachable();
            })
            .catch(paymentUnreachable);
        });
      })
      .catch(function () {
        NL.$("checkout-course").textContent = "We could not load this course. Check your connection and try again.";
        form.hidden = true;
      });
  };

  // ---- Post-payment welcome (welcome.html?order=ID&course=slug) ----
  // Access is shown only when the server reports "confirmed". The page never claims access early.
  NL.pages.welcome = function () {
    var orderId = NL.param("order");
    var slug = NL.param("course");
    var box = NL.$("welcome-state");

    box.addEventListener("click", function (event) {
      if (event.target.closest && event.target.closest("[data-check]")) {
        check();
      }
    });

    function showConfirming() {
      box.innerHTML =
        '<div class="alert alert-info" role="status"><div><p class="alert-title">We are confirming your payment.</p>' +
        "<p>This usually takes a minute.</p></div></div>" +
        '<p><button class="btn btn-secondary" type="button" data-check>Check again</button></p>';
    }

    function showFailed() {
      box.innerHTML =
        '<div class="alert alert-error" role="alert">' + ICON_ERROR +
        "<div><p>Your payment did not go through. No course access has been given.</p></div></div>" +
        '<div class="btn-row"><a class="btn" href="checkout.html?course=' + encodeURIComponent(slug || "") + '">Try payment again</a>' +
        '<a class="btn btn-secondary" href="course.html?course=' + encodeURIComponent(slug || "") + '">Back to course</a></div>';
    }

    function showPending() {
      box.innerHTML =
        '<div class="alert alert-warning" role="status"><div><p class="alert-title">Your payment is pending.</p>' +
        "<p>We will email you when it is confirmed. You do not need to pay again.</p></div></div>";
    }

    function showCountryMismatch(res) {
      var country = res.country || "[country]";
      var price = res.price || "[price]";
      box.innerHTML =
        '<div class="alert alert-warning" role="status"><div><p>' +
        NL.esc("Your payment country is " + country + ". Your price is " + price + ". [Final price rule to be confirmed.]") +
        "</p></div></div>";
    }

    function showConfirmed(cat) {
      var c = NL.findCourse(cat, slug);
      var name = c ? c.title : "Your course";
      box.innerHTML =
        '<div class="alert alert-success" role="status" tabindex="-1" data-focus><div>' +
        '<p class="alert-title">Your course is ready. Lesson 1 starts below.</p>' +
        "<p>" + NL.esc(name) + " is now in My courses.</p></div></div>" +
        '<div class="card"><h2>Your licence</h2>' +
        "<p>This licence works on up to 2 devices. The limit is shared across all NanoLearn courses on your account.</p>" +
        '<p class="meta">Full refund within 7 days if the course will not load or play. <a href="help.html#refund-policy">Read the full policy.</a></p>' +
        '<div class="btn-row"><a class="btn" href="lesson.html?course=' + encodeURIComponent(slug || "") + '&amp;lesson=1">Start lesson 1</a>' +
        '<a class="btn btn-secondary" href="my-courses.html">Go to My courses</a></div></div>';
      box.querySelector("[data-focus]").focus();
    }

    function check() {
      showConfirming();
      Promise.all([NL.loadCatalogue(), NL.stub.getOrderStatus(orderId)])
        .then(function (r) {
          var res = r[1] || {};
          if (res.status === "confirmed") {
            showConfirmed(r[0]);
          } else if (res.status === "failed") {
            showFailed();
          } else if (res.status === "bank_pending") {
            showPending();
          } else if (res.status === "country_mismatch") {
            showCountryMismatch(res);
          } else {
            showConfirming();
          }
        })
        .catch(showConfirming);
    }

    check();
  };

  // ---- Lesson player (lesson.html?course=slug&lesson=n) ----
  NL.pages.lesson = function () {
    var slug = NL.param("course");
    var lessonNo = parseInt(NL.param("lesson") || "1", 10);
    var video = NL.$("lesson-video");
    var videoEmpty = NL.$("video-empty");
    var speed = NL.$("speed");
    var captionsBtn = NL.$("captions-toggle");
    var captionsOn = NL.store.get("nanolearn:captions") !== "off";

    speed.addEventListener("change", function () {
      video.playbackRate = parseFloat(speed.value);
    });

    function applyCaptions() {
      captionsBtn.setAttribute("aria-pressed", String(captionsOn));
      NL.$("captions-state").textContent = captionsOn ? "On" : "Off";
      if (video.textTracks) {
        for (var i = 0; i < video.textTracks.length; i++) {
          video.textTracks[i].mode = captionsOn ? "showing" : "hidden";
        }
      }
    }

    captionsBtn.addEventListener("click", function () {
      captionsOn = !captionsOn;
      NL.store.set("nanolearn:captions", captionsOn ? "on" : "off");
      applyCaptions();
    });
    applyCaptions();

    // Check question: the button stays disabled until one option is chosen. The answer key is not in this build.
    var quizForm = NL.$("quiz-form");
    var quizSubmit = NL.$("quiz-submit");
    quizForm.addEventListener("change", function () {
      quizSubmit.disabled = !quizForm.querySelector('input[name="quiz"]:checked');
    });
    quizForm.addEventListener("submit", function (event) {
      event.preventDefault();
      if (quizSubmit.disabled) {
        return;
      }
      NL.setStatus("quiz-status", "Answer checking is not connected yet.", "");
    });

    // Same-device lesson check: a new or full device goes to the add-device page. The server decides access.
    NL.stub.checkDevice(slug, lessonNo).then(function (res) {
      if (res && (res.status === "new" || res.status === "full")) {
        window.location.replace("add-device.html?course=" + encodeURIComponent(slug || "") + "&lesson=" + lessonNo);
      }
    });

    Promise.all([NL.loadCatalogue(), NL.stub.getProgress(slug)])
      .then(function (r) {
        var cat = r[0];
        var done = (r[1] && r[1].completedModules) || 0;
        var c = NL.findCourse(cat, slug);
        if (!c) {
          NL.$("lesson-title").textContent = "Course not found";
          videoEmpty.textContent = "This course could not be found.";
          return;
        }
        var total = c.modules.length;
        if (!(lessonNo >= 1 && lessonNo <= total)) {
          lessonNo = 1;
        }
        var mod = c.modules[lessonNo - 1];
        var pct = Math.round((done / total) * 100);
        document.title = "Module " + lessonNo + " | " + c.title + " | NanoLearn";
        NL.$("lesson-course").textContent = c.title;
        NL.$("lesson-title").textContent = "Module " + lessonNo + ": " + mod.title;
        NL.$("lesson-progress").textContent = "Module " + lessonNo + " of " + total + ", " + pct + "% complete";
        NL.$("progress-meter").setAttribute("aria-valuenow", String(pct));
        NL.$("progress-fill").style.width = pct + "%";

        NL.$("module-nav").innerHTML = c.modules
          .map(function (m, i) {
            var n = i + 1;
            var state = n <= done ? "Completed" : n === lessonNo ? "In progress" : "Not started";
            return (
              "<li>" +
              '<a href="lesson.html?course=' + encodeURIComponent(slug) + "&amp;lesson=" + n + '"' +
              (n === lessonNo ? ' aria-current="step"' : "") + ">" + n + ". " + NL.esc(m.title) + "</a> " +
              '<span class="meta">' + state + "</span></li>"
            );
          })
          .join("");

        // Notes: saved on this device only. Save is disabled while the box is empty.
        var notes = NL.$("lesson-notes");
        var saveNotes = NL.$("save-notes");
        var noteKey = "nanolearn:notes:" + slug + ":" + lessonNo;
        notes.value = NL.store.get(noteKey);
        function syncSave() {
          saveNotes.disabled = !notes.value.trim();
        }
        notes.addEventListener("input", syncSave);
        syncSave();
        saveNotes.addEventListener("click", function () {
          if (NL.store.set(noteKey, notes.value)) {
            NL.setStatus("notes-status", "Notes saved on this device.", "success");
          } else {
            NL.setStatus("notes-status", "We could not save your notes. Your text is still here. Try again.", "error");
          }
        });

        NL.$("mark-complete").addEventListener("click", function () {
          NL.stub
            .saveProgress(slug, lessonNo)
            .then(function (res) {
              if (res && res.ok) {
                NL.setStatus("progress-status", "Progress saved.", "success");
              } else {
                NL.setStatus("progress-status", "We could not save your progress. Check your connection and try again.", "error");
              }
            })
            .catch(function () {
              NL.setStatus("progress-status", "We could not save your progress. Check your connection and try again.", "error");
            });
        });
      })
      .catch(function () {
        videoEmpty.textContent = "We could not load this lesson. Check your connection and try again.";
      });

    NL.stub.getLessonVideoUrl(slug, lessonNo).then(function (res) {
      if (res && res.url) {
        video.src = res.url;
        video.hidden = false;
        videoEmpty.hidden = true;
        video.playbackRate = parseFloat(speed.value);
      }
    });

    NL.stub.getCaptionUrl(slug, lessonNo).then(function (res) {
      if (res && res.url) {
        var track = document.createElement("track");
        track.kind = "captions";
        track.label = "English";
        track.srclang = "en";
        track.src = res.url;
        track.default = true;
        video.appendChild(track);
        applyCaptions();
      }
    });
  };

  // ---- Add this device (add-device.html?course=slug&lesson=n) ----
  // Reached from the lesson page when the device is new or the device limit is full.
  NL.pages.addDevice = function () {
    var slug = NL.param("course") || "";
    var lessonNo = NL.param("lesson") || "1";
    var lessonUrl = "lesson.html?course=" + encodeURIComponent(slug) + "&lesson=" + encodeURIComponent(lessonNo);
    var newSection = NL.$("add-new");
    var fullSection = NL.$("add-full");
    var errorBox = NL.$("add-error");
    var form = NL.$("add-form");
    var nameInput = NL.$("device-name");
    var count = NL.$("add-count");
    var submit = NL.$("add-submit");

    NL.$("add-cancel").href = "my-courses.html";
    NL.$("add-cancel-full").href = "my-courses.html";

    function showNew(res) {
      newSection.hidden = false;
      fullSection.hidden = true;
      count.textContent = "Add this device to your account? " + res.devicesInUse + " of " + res.limit +
        " devices in use across NanoLearn.";
      if (!nameInput.value) {
        nameInput.value = res.suggestedName || NL.deviceName();
      }
      nameInput.focus();
    }

    function showFull() {
      newSection.hidden = true;
      fullSection.hidden = false;
      fullSection.querySelector("h2").focus();
    }

    function showAddError() {
      errorBox.innerHTML =
        '<div class="alert alert-error" role="alert">' + ICON_ERROR +
        "<div><p>We could not add this device. Check your internet connection and try again.</p>" +
        '<button class="btn btn-secondary" type="button" data-retry-add>Try again</button></div></div>';
      errorBox.hidden = false;
    }

    function addDevice() {
      submit.disabled = true;
      errorBox.hidden = true;
      errorBox.innerHTML = "";
      NL.stub
        .addDevice(nameInput.value.trim())
        .then(function (res) {
          submit.disabled = false;
          if (res && res.ok) {
            window.location.assign(lessonUrl);
          } else if (res && res.error === "full") {
            showFull();
          } else {
            showAddError();
          }
        })
        .catch(function () {
          submit.disabled = false;
          showAddError();
        });
    }

    form.addEventListener("submit", function (event) {
      event.preventDefault();
      var ok = NL.validate(form, [
        {
          field: nameInput,
          message: "Enter a name for this device.",
          valid: function () { return nameInput.value.trim() !== ""; }
        }
      ]);
      if (ok) {
        addDevice();
      }
    });

    errorBox.addEventListener("click", function (event) {
      if (event.target.closest && event.target.closest("[data-retry-add]")) {
        addDevice();
      }
    });

    NL.stub
      .checkDevice(slug, lessonNo)
      .then(function (res) {
        if (!res || res.notConnected) {
          NL.setStatus("add-status", "Device checks are not connected in this build. No device was added.", "error");
          return;
        }
        if (res.status === "known") {
          window.location.replace(lessonUrl);
        } else if (res.status === "full") {
          showFull();
        } else {
          showNew(res);
        }
      })
      .catch(function () {
        showAddError();
      });
  };

  // ---- My courses ----
  NL.pages.myCourses = function () {
    var list = NL.$("my-list");
    var empty = NL.$("my-empty");
    var error = NL.$("my-error");

    list.addEventListener("click", function (event) {
      var cert = event.target.closest && event.target.closest("[data-cert]");
      if (cert) {
        NL.stub.downloadCertificate(cert.getAttribute("data-cert")).then(function (res) {
          if (!(res && res.ok)) {
            NL.setStatus("my-status", "We could not download the certificate. Check your connection and try again.", "error");
          }
        });
      }
    });

    Promise.all([NL.loadCatalogue(), NL.stub.getEnrolments()])
      .then(function (r) {
        var cat = r[0];
        var items = ((r[1] && r[1].items) || []).filter(function (item) {
          return NL.findCourse(cat, item.slug);
        });
        if (!items.length) {
          empty.hidden = false;
          return;
        }
        list.innerHTML = items
          .map(function (item, index) {
            var c = NL.findCourse(cat, item.slug);
            var total = c.modules.length;
            var done = Math.min(item.completedModules || 0, total);
            var pct = Math.round((done / total) * 100);
            var next = done >= total ? total : done + 1;
            var mod = c.modules[next - 1];
            var href = "lesson.html?course=" + encodeURIComponent(c.slug) + "&amp;lesson=" + next;
            // One primary action per view: the first course is the one to continue.
            var action;
            if (index === 0) {
              var label = done === 0 ? "Start" : done >= total ? "Review" : "Continue where you left off";
              action = '<a class="btn" href="' + href + '">' + label + ": Module " + next + ", " + NL.esc(mod.minutes) + "</a>";
            } else {
              action = '<a class="btn btn-secondary" href="' + href + '">Open course</a>';
            }
            var certificate =
              done === total
                ? '<p><button class="btn btn-secondary" type="button" data-cert="' + NL.esc(c.slug) + '">Download certificate</button></p>'
                : '<p class="meta">Available when all modules are complete.</p>';
            return (
              '<li class="card">' +
              "<h3>" + NL.esc(c.title) + "</h3>" +
              '<div class="progress" role="progressbar" aria-label="Progress for ' + NL.esc(c.title) +
              '" aria-valuemin="0" aria-valuemax="100" aria-valuenow="' + pct + '">' +
              '<span class="progress-bar" style="width:' + pct + '%"></span></div>' +
              "<p>" + done + " of " + total + " modules, " + pct + "%</p>" +
              "<p>" + action + "</p>" +
              certificate +
              "</li>"
            );
          })
          .join("");
      })
      .catch(function () {
        error.hidden = false;
      });
  };

  // ---- Devices (2 per account, shared across courses) ----
  NL.pages.devices = function () {
    var list = NL.$("device-list");
    var count = NL.$("device-count");
    var empty = NL.$("device-empty");
    var errorBox = NL.$("device-error");
    var devices = [];
    var limit = 2;
    var openId = null;
    var retryId = null;

    function render() {
      count.textContent = devices.length + " of " + limit + " devices in use";
      empty.hidden = devices.length > 0;
      list.innerHTML = devices
        .map(function (d) {
          var id = NL.esc(d.id);
          var rowHtml =
            '<li class="card" data-device="' + id + '">' +
            "<h3>" + NL.esc(d.name) + "</h3>" +
            '<p class="meta">Last used: ' + NL.esc(d.lastUsed) + (d.current ? " (this device)" : "") + "</p>";
          if (openId === d.id) {
            rowHtml +=
              '<div class="sidebar-block" role="group" aria-label="Confirm removal">' +
              '<p tabindex="-1" data-confirm-text>Remove ' + NL.esc(d.name) +
              "? It will be signed out of all NanoLearn courses. You can add a device again later, while fewer than two are in use." +
              (d.current ? " You will be signed out on this device." : "") + "</p>" +
              '<div class="btn-row"><button class="btn btn-danger" type="button" data-confirm="' + id + '">Remove device</button>' +
              '<button class="btn btn-secondary" type="button" data-keep>Keep device</button></div></div>';
          } else {
            rowHtml +=
              '<button class="btn btn-secondary" type="button" data-remove="' + id + '">Remove<span class="sr-only"> ' +
              NL.esc(d.name) + "</span></button>";
          }
          return rowHtml + "</li>";
        })
        .join("");
    }

    function showRemoveError() {
      errorBox.innerHTML =
        '<div class="alert alert-error" role="alert">' + ICON_ERROR +
        "<div><p>We could not remove this device. Check your connection and try again.</p>" +
        '<button class="btn btn-secondary" type="button" data-retry-remove>Try again</button></div></div>';
      errorBox.hidden = false;
    }

    function removeDevice(id) {
      retryId = id;
      errorBox.hidden = true;
      errorBox.innerHTML = "";
      NL.stub
        .removeDevice(id)
        .then(function (res) {
          if (res && res.ok) {
            devices = devices.filter(function (d) { return d.id !== id; });
            openId = null;
            retryId = null;
            render();
            NL.setStatus("device-status", "Device removed. " + devices.length + " of " + limit + " devices in use.", "success");
          } else if (res && res.alreadyRemoved) {
            openId = null;
            retryId = null;
            render();
            NL.setStatus("device-status", "This device was already removed. Refresh the page to see your devices.", "error");
          } else {
            showRemoveError();
          }
        })
        .catch(showRemoveError);
    }

    list.addEventListener("click", function (event) {
      var t = event.target;
      var remove = t.closest && t.closest("[data-remove]");
      var keep = t.closest && t.closest("[data-keep]");
      var confirm = t.closest && t.closest("[data-confirm]");
      if (remove) {
        openId = remove.getAttribute("data-remove");
        render();
        var text = list.querySelector("[data-confirm-text]");
        if (text) {
          text.focus();
        }
      } else if (keep) {
        openId = null;
        render();
      } else if (confirm) {
        removeDevice(confirm.getAttribute("data-confirm"));
      }
    });

    errorBox.addEventListener("click", function (event) {
      if (event.target.closest && event.target.closest("[data-retry-remove]") && retryId) {
        removeDevice(retryId);
      }
    });

    NL.stub
      .getDevices()
      .then(function (res) {
        devices = (res && res.items) || [];
        limit = (res && res.limit) || 2;
        render();
      })
      .catch(function () {
        count.textContent = "We could not load your devices.";
        NL.setStatus("device-status", "Check your connection and refresh the page.", "error");
      });
  };

  // ---- Receipts ----
  NL.pages.receipts = function () {
    var list = NL.$("receipt-list");
    var empty = NL.$("receipt-empty");

    list.addEventListener("click", function (event) {
      var inv = event.target.closest && event.target.closest("[data-invoice]");
      if (inv) {
        NL.stub.downloadInvoice(inv.getAttribute("data-invoice")).then(function (res) {
          if (!(res && res.url)) {
            NL.setStatus("receipt-status", "We could not download this invoice. Check your connection and try again.", "error");
          }
        });
      }
    });

    Promise.all([NL.loadCatalogue(), NL.stub.getReceipts()])
      .then(function (r) {
        var cat = r[0];
        var items = (r[1] && r[1].items) || [];
        empty.hidden = items.length > 0;
        list.innerHTML = items
          .map(function (o) {
            var c = NL.findCourse(cat, o.slug);
            var name = c ? c.title : o.title;
            return (
              '<li class="card">' +
              "<h3>" + NL.esc(name) + "</h3>" +
              '<p class="meta">Order ' + NL.esc(o.orderId) + " &middot; " + NL.esc(o.date) + " &middot; " + NL.esc(o.amountText) + "</p>" +
              '<p><span class="badge badge-success">' + NL.esc(o.statusText) + "</span></p>" +
              '<div class="btn-row">' +
              '<button class="btn btn-secondary" type="button" data-invoice="' + NL.esc(o.orderId) + '">Download invoice</button>' +
              '<a class="btn btn-text" href="help.html?order=' + encodeURIComponent(o.orderId) + '#request-refund">Request refund</a>' +
              "</div></li>"
            );
          })
          .join("");
      })
      .catch(function () {
        NL.setStatus("receipt-status", "We could not load your receipts. Check your connection and try again.", "error");
      });
  };

  // ---- Sign in with an email code (sign-in.html) ----
  NL.pages.signIn = function () {
    var emailForm = NL.$("signin-email-form");
    var codeForm = NL.$("signin-code-form");
    var emailInput = NL.$("signin-email");
    var codeInput = NL.$("signin-code");
    var sentTo = NL.$("signin-sent-to");
    var sendButton = NL.$("send-code");
    var resendButton = NL.$("send-new-code");
    var signInButton = NL.$("sign-in-button");
    var next = NL.safeNext(NL.param("next"));
    var currentEmail = "";

    var reason = NL.param("reason");
    if (reason === "timeout") {
      NL.setStatus("signin-status", "You were signed out after a period without activity. Sign in again to keep going.", "");
    } else if (reason === "signed-out") {
      NL.setStatus("signin-status", "You have signed out.", "success");
    }

    var CODE_ERRORS = {
      wrong_code: "That code is not correct. Check it and try again.",
      expired: "That code has expired. Send a new code.",
      too_many: "Too many attempts. Wait a few minutes, then send a new code.",
      network: "We could not check your code. Check your connection and try again."
    };

    function sendCode(email, button, onSent) {
      button.disabled = true;
      NL.setStatus("signin-status", "Sending your code.", "");
      NL.stub
        .sendSignInCode(email)
        .then(function (res) {
          button.disabled = false;
          if (res && res.ok) {
            NL.setStatus("signin-status", "", "");
            onSent();
          } else if (res && res.notConnected) {
            NL.setStatus("signin-status", "Sign-in is not connected in this build. No code was sent.", "error");
          } else {
            NL.setStatus("signin-status", "We could not send a code. Check your connection and try again.", "error");
          }
        })
        .catch(function () {
          button.disabled = false;
          NL.setStatus("signin-status", "We could not send a code. Check your connection and try again.", "error");
        });
    }

    emailForm.addEventListener("submit", function (event) {
      event.preventDefault();
      var ok = NL.validate(emailForm, [
        {
          field: emailInput,
          message: "Enter an email address, like name@example.com.",
          valid: function () { return NL.isValidEmail(emailInput.value); }
        }
      ]);
      if (!ok) {
        return;
      }
      currentEmail = emailInput.value.trim();
      sendCode(currentEmail, sendButton, function () {
        sentTo.textContent = "We sent a code to " + currentEmail + ". Check your spam folder if you do not see it.";
        emailForm.hidden = true;
        codeForm.hidden = false;
        codeInput.focus();
      });
    });

    codeForm.addEventListener("submit", function (event) {
      event.preventDefault();
      var code = codeInput.value.replace(/\s/g, "");
      var ok = NL.validate(codeForm, [
        {
          field: codeInput,
          message: CODE_ERRORS.wrong_code,
          valid: function () { return /^\d{6}$/.test(code); }
        }
      ]);
      if (!ok) {
        return;
      }
      signInButton.disabled = true;
      NL.stub
        .verifySignInCode(currentEmail, code)
        .then(function (res) {
          signInButton.disabled = false;
          if (res && res.ok) {
            window.location.assign(next);
          } else if (res && res.notConnected) {
            NL.failField(codeForm, codeInput, "Sign-in is not connected in this build. No one has been signed in.");
          } else {
            NL.failField(codeForm, codeInput, CODE_ERRORS[res && res.error] || CODE_ERRORS.network);
          }
        })
        .catch(function () {
          signInButton.disabled = false;
          NL.failField(codeForm, codeInput, CODE_ERRORS.network);
        });
    });

    // Resend: the code field is cleared because the new code replaces the old one.
    resendButton.addEventListener("click", function () {
      sendCode(currentEmail, resendButton, function () {
        codeInput.value = "";
        NL.clearFieldError(codeInput);
        NL.setStatus("signin-status", "We sent a new code to " + currentEmail + ".", "success");
        codeInput.focus();
      });
    });
  };

  // ---- Help and refunds (refund form) ----
  NL.pages.help = function () {
    var form = NL.$("refund-form");
    var select = NL.$("refund-order");
    var email = NL.$("refund-email");
    var submit = NL.$("refund-submit");
    var detailField = NL.$("refund-detail-field");
    var detail = NL.$("refund-detail");
    var notice = NL.$("refund-outside");
    var done = NL.$("refund-done");
    var doneText = NL.$("refund-done-text");
    var radios = form.querySelectorAll('input[name="reason"]');
    var purchases = [];

    function reasonValue() {
      var r = form.querySelector('input[name="reason"]:checked');
      return r ? r.value : "";
    }

    function hideNotice() {
      notice.hidden = true;
      notice.innerHTML = "";
      submit.hidden = false;
    }

    Array.prototype.forEach.call(radios, function (r) {
      r.addEventListener("change", function () {
        hideNotice();
        detailField.hidden = reasonValue() !== "other";
      });
    });

    NL.stub.getReceipts().then(function (res) {
      purchases = (res && res.items) || [];
      select.innerHTML =
        '<option value="">Choose a purchase</option>' +
        purchases
          .map(function (o) {
            return '<option value="' + NL.esc(o.orderId) + '">' + NL.esc(o.title) + " (" + NL.esc(o.date) + ")</option>";
          })
          .join("");
      var preselect = NL.param("order");
      if (preselect) {
        select.value = preselect;
      }
    });

    function refundError(res) {
      if (res && res.error === "already_refunded") {
        return "This purchase has already been refunded. You can see it in Receipts.";
      }
      if (res && res.error === "request_open") {
        return "We already have a request open for this purchase. We will email you when we reply.";
      }
      return "Your request was not sent. Check your connection and try again.";
    }

    function send(kind, button) {
      button.disabled = true;
      NL.setStatus("refund-status", kind === "message" ? "Sending your message." : "Sending your request.", "");
      NL.stub
        .sendRefundRequest({
          orderId: select.value,
          kind: kind,
          reason: reasonValue(),
          detail: detail.value.trim(),
          email: email.value.trim()
        })
        .then(function (res) {
          button.disabled = false;
          if (res && res.ok) {
            NL.store.remove(NL.draftKey("refund-detail"));
            doneText.textContent =
              (kind === "message" ? "We have received your message." : "We have received your request.") +
              " We will reply by email within 3 business days.";
            form.hidden = true;
            done.hidden = false;
            done.focus();
          } else {
            NL.setStatus("refund-status", refundError(res), "error");
          }
        })
        .catch(function () {
          button.disabled = false;
          NL.setStatus("refund-status", "Your request was not sent. Check your connection and try again.", "error");
        });
    }

    // Outside the window, or the course plays: explain once, then offer a message instead.
    function showNotice() {
      submit.hidden = true;
      notice.innerHTML =
        "<div><p>Refunds are for courses that will not load or play, requested within 7 days of purchase. " +
        'This purchase does not qualify. If you still have a problem, you can write to our <a href="#grievance">grievance officer</a>.</p>' +
        '<div class="btn-row"><button class="btn" type="button" data-send-message>Send a message</button>' +
        '<a class="btn btn-secondary" href="my-courses.html">Back to my courses</a></div></div>';
      notice.hidden = false;
      notice.querySelector("[data-send-message]").focus();
    }

    notice.addEventListener("click", function (event) {
      var btn = event.target.closest && event.target.closest("[data-send-message]");
      if (btn) {
        send("message", btn);
      }
    });

    form.addEventListener("submit", function (event) {
      event.preventDefault();
      var ok = NL.validate(form, [
        {
          field: select,
          message: "Choose the purchase you want refunded.",
          valid: function () { return select.value !== ""; }
        },
        {
          field: radios[0],
          message: "Choose what happened.",
          valid: function () { return reasonValue() !== ""; }
        },
        {
          field: email,
          message: "Enter an email address, like name@example.com.",
          valid: function () { return NL.isValidEmail(email.value); }
        }
      ]);
      if (!ok) {
        return;
      }

      var chosen = purchases.filter(function (o) { return o.orderId === select.value; })[0];
      var within = chosen ? NL.withinRefundWindow(chosen.purchasedAt) : null;
      var qualifies = within !== false && reasonValue() === "broken";
      if (!qualifies) {
        showNotice();
        return;
      }
      send("refund", submit);
    });
  };

  // ---- Admin (separate sign-in; client-side hiding is not security, the server enforces access) ----
  NL.pages.admin = function () {
    var signin = NL.$("admin-signin-form");
    var panels = NL.$("admin-panels");
    var courseList = NL.$("admin-course-list");
    var order = null;

    // Sign-in: session timeout starts only after a successful admin sign-in.
    signin.addEventListener("submit", function (event) {
      event.preventDefault();
      var email = NL.$("admin-email");
      var password = NL.$("admin-password");
      var code = NL.$("admin-code");
      var ok = NL.validate(signin, [
        {
          field: email,
          message: "Enter an email address, like name@example.com.",
          valid: function () { return NL.isValidEmail(email.value); }
        },
        {
          field: password,
          message: "Enter your password.",
          valid: function () { return password.value.length > 0; }
        },
        {
          field: code,
          message: "Enter the two-factor code from your authenticator app.",
          valid: function () { return code.value.trim().length > 0; }
        }
      ]);
      if (!ok) {
        return;
      }
      NL.stub.adminSignIn(email.value.trim(), password.value, code.value.trim()).then(function (res) {
        if (res && res.ok) {
          signin.hidden = true;
          panels.hidden = false;
          NL.session.start(NL.SESSION_IDLE_MINUTES);
        } else {
          NL.setStatus("admin-status", "Admin sign-in is not connected yet. No admin data is shown.", "error");
        }
      });
    });

    // Course names
    courseList.addEventListener("click", function (event) {
      var save = event.target.closest && event.target.closest("[data-save-course]");
      if (!save) {
        return;
      }
      var slug = save.getAttribute("data-save-course");
      var input = NL.$("course-name-" + slug);
      var title = input.value.trim();
      if (!title) {
        NL.setStatus("course-status", "Enter a course name before saving.", "error");
        input.focus();
        return;
      }
      NL.stub.saveCourseName(slug, title).then(function (res) {
        if (res && res.ok) {
          NL.setStatus("course-status", "Course name saved.", "success");
        } else {
          NL.setStatus("course-status", "The course name was not saved. The database is not connected yet.", "error");
        }
      });
    });

    // Prices
    var priceForm = NL.$("price-form");
    var priceIn = NL.$("price-in");
    var priceOther = NL.$("price-other");
    priceForm.addEventListener("submit", function (event) {
      event.preventDefault();
      var ok = NL.validate(priceForm, [
        {
          field: priceIn,
          message: "Enter the India price as a whole number, like 99.",
          valid: function () { return /^\d+$/.test(priceIn.value.trim()) && Number(priceIn.value) > 0; }
        },
        {
          field: priceOther,
          message: "Enter the price for other countries as a whole number, like 5.",
          valid: function () { return /^\d+$/.test(priceOther.value.trim()) && Number(priceOther.value) > 0; }
        }
      ]);
      if (!ok) {
        return;
      }
      NL.stub
        .savePrices({ IN: Number(priceIn.value), OTHER: Number(priceOther.value) })
        .then(function (res) {
          if (res && res.ok) {
            NL.setStatus("price-status", "Prices saved.", "success");
          } else {
            NL.setStatus("price-status", "The prices were not saved. The database is not connected yet.", "error");
          }
        });
    });

    // Orders: search, open an order, then refund
    var searchForm = NL.$("order-search-form");
    var searchInput = NL.$("order-search");
    var results = NL.$("order-results");

    searchForm.addEventListener("submit", function (event) {
      event.preventDefault();
      var ok = NL.validate(searchForm, [
        {
          field: searchInput,
          message: "Enter an email address or order ID to search.",
          valid: function () { return searchInput.value.trim() !== ""; }
        }
      ]);
      if (!ok) {
        return;
      }
      NL.stub.searchOrders(searchInput.value.trim()).then(function (res) {
        if (!res || res.notConnected) {
          NL.setStatus("order-status", "Order search is not connected yet.", "");
          return;
        }
        var items = res.items || [];
        results.innerHTML = items
          .map(function (item) {
            return (
              '<li class="card"><p class="meta">Order ' + NL.esc(item.orderId) + " &middot; " + NL.esc(item.date) + "</p>" +
              "<p>" + NL.esc(item.email) + "</p><p>" + NL.esc(item.title) + "</p>" +
              '<p><button class="btn btn-secondary" type="button" data-open-order="' + NL.esc(item.orderId) + '">Open order</button></p></li>'
            );
          })
          .join("");
        results.hidden = items.length === 0;
        NL.setStatus("order-status", items.length ? items.length + " found." : "No orders match this search.", "");
      });
    });

    results.addEventListener("click", function (event) {
      var open = event.target.closest && event.target.closest("[data-open-order]");
      if (open) {
        openOrder(open.getAttribute("data-open-order"));
      }
    });

    var detail = NL.$("order-detail");
    var review = NL.$("refund-review");
    var reviewForm = NL.$("refund-review-form");
    var amountInput = NL.$("refund-amount");
    var reasonRadios = reviewForm.querySelectorAll('input[name="refund-reason"]');
    var windowAlert = NL.$("refund-window");
    var noteField = NL.$("refund-note-field");
    var noteInput = NL.$("refund-note");
    var noteRevealed = false;
    var confirm = NL.$("refund-confirm");
    var confirmForm = NL.$("refund-confirm-form");
    var codeInput = NL.$("refund-code");
    var issueButton = NL.$("refund-issue");
    var goBackButton = NL.$("refund-go-back");
    var result = NL.$("refund-result");
    var pendingAmount = null;

    function reasonValue() {
      var r = reviewForm.querySelector('input[name="refund-reason"]:checked');
      return r ? r.value : "";
    }

    function isOverWindow() {
      return order ? NL.withinRefundWindow(order.purchasedAt) === false : false;
    }

    // Reason "course will not load or play" after 7 days needs a note (exception). "Other" always needs a note.
    function syncReview() {
      var reason = reasonValue();
      var exception = reason === "course" && isOverWindow();
      windowAlert.hidden = !exception;
      noteField.hidden = !(reason === "other" || (exception && noteRevealed));
    }

    Array.prototype.forEach.call(reasonRadios, function (r) {
      r.addEventListener("change", syncReview);
    });

    NL.$("refund-add-note").addEventListener("click", function () {
      noteRevealed = true;
      syncReview();
      noteInput.focus();
    });

    function showOrder() {
      var days = NL.daysSince(order.purchasedAt);
      NL.$("order-email").textContent = order.email;
      NL.$("order-course").textContent = order.title;
      NL.$("order-amount").textContent = NL.money(order.amount, order.currency);
      NL.$("order-date").textContent = order.purchasedAt ? new Date(order.purchasedAt).toDateString() : "[Purchase date unknown]";
      NL.$("order-days").textContent = days === null ? "[Unknown]" : days + (days === 1 ? " day" : " days");
      NL.$("order-status-value").textContent = order.statusText;
      var fullyRefunded = order.status === "refunded_full";
      NL.$("order-refunded-full").hidden = !fullyRefunded;
      NL.$("open-refund").hidden = fullyRefunded;
      detail.hidden = false;
      review.hidden = true;
      confirm.hidden = true;
      result.hidden = true;
      NL.setStatus("order-status", "", "");
    }

    function openOrder(id) {
      NL.stub
        .getAdminOrder(id)
        .then(function (res) {
          if (res && res.order) {
            order = res.order;
            showOrder();
            NL.$("order-heading").focus();
          } else if (res && res.notConnected) {
            NL.setStatus("order-status", "Order lookup is not connected yet. No order is shown.", "");
          } else {
            NL.setStatus("order-status", "We could not open this order. Check your connection and try again.", "error");
          }
        })
        .catch(function () {
          NL.setStatus("order-status", "We could not open this order. Check your connection and try again.", "error");
        });
    }

    NL.$("open-refund").addEventListener("click", function () {
      amountInput.value = String(order.amount);
      Array.prototype.forEach.call(reasonRadios, function (r) { r.checked = false; });
      noteInput.value = "";
      noteRevealed = false;
      NL.clearFieldError(amountInput);
      NL.clearFieldError(reasonRadios[0]);
      NL.clearFieldError(noteInput);
      NL.showSummary(reviewForm, []);
      syncReview();
      review.hidden = false;
      confirm.hidden = true;
      NL.$("refund-review-heading").focus();
    });

    NL.$("refund-review-back").addEventListener("click", function () {
      review.hidden = true;
      NL.$("order-heading").focus();
    });

    reviewForm.addEventListener("submit", function (event) {
      event.preventDefault();
      var amount = amountInput.value.trim();
      var overLimit = NL.isMoney(amount) && Number(amount) > order.amount;
      var amountMessage = !NL.isMoney(amount) || Number(amount) <= 0
        ? "Enter an amount, like " + order.amount + "."
        : "The refund cannot be more than " + NL.money(order.amount, order.currency) + ", the amount paid.";
      var reason = reasonValue();
      var exception = reason === "course" && isOverWindow();
      var noteNeeded = reason === "other" || exception;
      var ok = NL.validate(reviewForm, [
        {
          field: amountInput,
          message: amountMessage,
          valid: function () { return NL.isMoney(amount) && Number(amount) > 0 && !overLimit; }
        },
        {
          field: reasonRadios[0],
          message: "Choose a reason for the refund.",
          valid: function () { return reason !== ""; }
        },
        {
          field: noteInput,
          message: exception ? "Add a note explaining the exception to continue." : "Add a note explaining the refund.",
          valid: function () { return !noteNeeded || noteInput.value.trim() !== ""; }
        }
      ]);
      if (!ok) {
        if (exception && !noteInput.value.trim()) {
          noteRevealed = true;
          syncReview();
        }
        return;
      }
      pendingAmount = amount;
      NL.$("refund-confirm-text").textContent =
        "Refund " + NL.money(amount, order.currency) + " to the original payment method? It is sent to Cashfree and cannot be cancelled from this page.";
      codeInput.value = "";
      NL.clearFieldError(codeInput);
      NL.setStatus("refund-confirm-status", "", "");
      review.hidden = true;
      confirm.hidden = false;
      NL.$("refund-confirm-heading").focus();
    });

    goBackButton.addEventListener("click", function () {
      confirm.hidden = true;
      review.hidden = false;
      NL.$("refund-review-heading").focus();
    });

    function showResult() {
      confirm.hidden = true;
      review.hidden = true;
      NL.$("open-refund").disabled = true;
      result.hidden = false;
      NL.$("refund-result-text").textContent =
        "Refund " + NL.money(pendingAmount, order.currency) + " sent to Cashfree. Status: Pending. " +
        "It changes to Refund complete when Cashfree confirms it. The learner gets the same status by email. " +
        "An audit entry records the admin, the amount and the reason.";
      result.focus();
    }

    confirmForm.addEventListener("submit", function (event) {
      event.preventDefault();
      var ok = NL.validate(confirmForm, [
        {
          field: codeInput,
          message: "Enter the two-factor code from your authenticator app.",
          valid: function () { return codeInput.value.trim().length > 0; }
        }
      ]);
      if (!ok) {
        return;
      }
      issueButton.disabled = true;
      goBackButton.disabled = true;
      NL.setStatus("refund-confirm-status", "Sending the refund to Cashfree.", "");
      NL.stub
        .issueRefund({
          orderId: order.orderId,
          amount: Number(pendingAmount),
          reason: reasonValue(),
          note: noteInput.value.trim(),
          code: codeInput.value.trim()
        })
        .then(function (res) {
          issueButton.disabled = false;
          goBackButton.disabled = false;
          if (res && res.ok) {
            showResult();
          } else if (res && res.notConnected) {
            NL.setStatus("refund-confirm-status", "Refunds are not connected in this build. No refund was sent.", "error");
          } else if (res && res.error === "wrong_code") {
            codeInput.value = "";
            NL.failField(confirmForm, codeInput, "That code is not correct. Enter a new code from your authenticator app.");
          } else if (res && res.error === "cashfree_rejected") {
            NL.setStatus("refund-confirm-status",
              "Cashfree did not accept the refund. The refund was not sent. Try again, or check the order in the Cashfree dashboard.", "error");
          } else if (res && res.error === "already_refunded") {
            NL.setStatus("refund-confirm-status", "This order has already been refunded in full.", "error");
          } else if (res && res.error === "amount_too_high") {
            NL.setStatus("refund-confirm-status",
              "The refund cannot be more than " + NL.money(order.amount, order.currency) + ", the amount paid.", "error");
          } else {
            NL.setStatus("refund-confirm-status", "We could not send the refund. Check your connection and try again.", "error");
          }
        })
        .catch(function () {
          issueButton.disabled = false;
          goBackButton.disabled = false;
          NL.setStatus("refund-confirm-status", "We could not send the refund. Check your connection and try again.", "error");
        });
    });

    NL.loadCatalogue().then(function (cat) {
      NL.$("price-in").value = String(cat.prices.IN.amount);
      NL.$("price-other").value = String(cat.prices.OTHER.amount);
      courseList.innerHTML = cat.courses
        .map(function (c) {
          return (
            '<li class="card">' +
            '<label for="course-name-' + NL.esc(c.slug) + '">Course name</label>' +
            '<input id="course-name-' + NL.esc(c.slug) + '" type="text" value="' + NL.esc(c.title) + '">' +
            '<p class="meta">Slug: ' + NL.esc(c.slug) + "</p>" +
            '<p><button class="btn btn-secondary" type="button" data-save-course="' + NL.esc(c.slug) + '">Save name</button></p>' +
            "</li>"
          );
        })
        .join("");
    });
  };

  document.addEventListener("DOMContentLoaded", function () {
    var body = document.body;
    var page = body.getAttribute("data-page");

    NL.restoreDrafts();

    if (document.querySelector("[data-price]")) {
      NL.loadCatalogue().then(NL.fillPrices).catch(function () {});
    }

    if (body.getAttribute("data-session") === "learner") {
      NL.session.start(NL.SESSION_IDLE_MINUTES);
    }

    if (page && NL.pages[page]) {
      NL.pages[page]();
    }
  });
})();
