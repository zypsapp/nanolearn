// Admin: upload slides, voiceovers and videos per module. Needs the "library" permission.
(function () {
  var $ = function (id) { return document.getElementById(id); };
  var prev = window.NLAdminReady;
  window.NLAdminReady = function (sb, can) {
    if (prev) prev(sb, can);
    if (!can("library") || window.__nlContent) return; window.__nlContent = true;
    var KINDS = { slides: "Slides (PDF or image)", audio: "Voiceover (MP3)", video: "Video file (MP4)", video_link: "Video link (streaming embed)" };
    var ACCEPT = { slides: ".pdf,.png,.jpg,.jpeg,.webp", audio: ".mp3,.m4a,.aac,.wav", video: ".mp4,.webm" };
    function el(t, p, kids) { var e = document.createElement(t); Object.keys(p || {}).forEach(function (k) { e[k] = p[k]; }); (kids || []).forEach(function (c) { e.appendChild(typeof c === "string" ? document.createTextNode(c) : c); }); return e; }
    function status(m) { $("lib-status").textContent = m; }
    sb.from("courses").select("slug,title").order("created_at").then(function (r) {
      var s = $("ct-course"); s.innerHTML = "";
      (r.data || []).forEach(function (c) { s.appendChild(el("option", { value: c.slug, textContent: c.title })); });
      s.onchange = load; load();
    });
    function load() {
      var slug = $("ct-course").value, box = $("ct-modules"); box.innerHTML = "Loading...";
      Promise.all([sb.from("course_modules").select("module_no,title,minutes").eq("course_slug", slug).order("module_no"),
                   sb.from("course_media").select("*").eq("course_slug", slug).order("id")]).then(function (r) {
        box.innerHTML = "";
        if (r[0].error) { box.textContent = "Run database scripts 009 and 010 first."; return; }
        var mods = r[0].data || [], media = r[1].data || [];
        if (!mods.length) { box.textContent = "This course has no modules yet. Module text is added from the vetted outline."; return; }
        mods.forEach(function (m) {
          var card = el("div", { className: "card ct-mod" }, [el("h3", { textContent: "Module " + m.module_no + ": " + m.title })]);
          var list = el("ul", { className: "ct-files" });
          media.filter(function (x) { return x.module_no === m.module_no; }).forEach(function (x) {
            var del = el("button", { type: "button", className: "btn btn-text", textContent: "Remove", onclick: function () {
              if (!confirm("Remove this file from the module?")) return;
              var go = x.path ? sb.storage.from("course-media").remove([x.path]) : Promise.resolve();
              go.then(function () { return sb.from("course_media").delete().eq("id", x.id); }).then(function () { status("Removed."); load(); });
            } });
            list.appendChild(el("li", {}, [KINDS[x.kind] + ": " + (x.label || (x.path || x.url || "").split("/").pop()) + " ", del]));
          });
          if (!list.children.length) list.appendChild(el("li", { className: "meta", textContent: "No files yet. Learners see the written lesson only." }));
          card.appendChild(list);
          var kind = el("select", { "aria-label": "Type of file" });
          Object.keys(KINDS).forEach(function (k) { kind.appendChild(el("option", { value: k, textContent: KINDS[k] })); });
          var file = el("input", { type: "file", "aria-label": "File" });
          var link = el("input", { type: "url", placeholder: "https://iframe.mediadelivery.net/embed/...", "aria-label": "Video link" }); link.hidden = true;
          var label = el("input", { type: "text", placeholder: "Label (optional), e.g. Module 1 slides", "aria-label": "Label" });
          kind.onchange = function () { var isLink = kind.value === "video_link"; link.hidden = !isLink; file.hidden = isLink; file.accept = ACCEPT[kind.value] || ""; };
          kind.onchange();
          var add = el("button", { type: "button", className: "btn", textContent: "Add to module", onclick: function () {
            var k = kind.value;
            if (k === "video_link") {
              if (!/^https:\/\/[^\s]+$/.test(link.value.trim())) { status("Enter a full https link."); return; }
              sb.from("course_media").insert({ course_slug: slug, module_no: m.module_no, kind: k, url: link.value.trim(), label: label.value.trim() || null })
                .then(function (x) { status(x.error ? "Could not add the link." : "Link added."); load(); });
              return;
            }
            var f = file.files[0]; if (!f) { status("Choose a file first."); return; }
            if (f.size > 52428800) { status("That file is over 50 MB. For long videos use a video link instead."); return; }
            var safe = f.name.toLowerCase().replace(/[^a-z0-9.]+/g, "-").slice(-60);
            var path = slug + "/" + m.module_no + "/" + Date.now() + "-" + safe;
            add.disabled = true; status("Uploading " + f.name + "...");
            sb.storage.from("course-media").upload(path, f, { contentType: f.type || undefined, upsert: false }).then(function (u) {
              if (u.error) { add.disabled = false; status("Upload failed: " + u.error.message); return; }
              return sb.from("course_media").insert({ course_slug: slug, module_no: m.module_no, kind: k, path: path, label: label.value.trim() || null })
                .then(function (x) { add.disabled = false; status(x.error ? "Saved the file but could not list it." : "Uploaded."); load(); });
            });
          } });
          card.appendChild(el("div", { className: "ct-add" }, [kind, file, link, label, add]));
          box.appendChild(card);
        });
      });
    }
  };
})();
