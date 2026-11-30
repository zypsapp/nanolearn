# NanoLearn pages: integration notes (Agent 4, coordinator)

Folder: /home/claude/nanolearn/pages
Build: v0.2 (integrated). Source: SPEC.md (Confirmed decisions, 30 Nov 2026), ui/design-system.md, ux/ux-spec.md.

## 1. What was checked and fixed

Design tokens: every colour, spacing, radius and font size in styles.css matches ui/design-system.md. Added the desktop type scale (body 18/28, H2 24/32, H3 20/28), which was missing.

Shared layout:
- Header navigation now follows the UX sitemap. Public pages show Courses, Help, Sign in. Learner pages show My courses, Devices, Receipts, Help. The admin page has no learner links.
- Every page carries the same footer, with the grievance officer line.
- Prices are no longer typed into any page. They fill from data/courses.json through data-price attributes. Price text is built from the amounts.

Catalogue and course page:
- Course card leads with the outcome sentence, as the design system specifies.
- Course page button now reads "Buy for Rs 99 or USD 5" (see decision 2 below).
- Module rows show no purchase state other than "Free preview" on module 1. The "After purchase" badge is removed.
- Refund summary replaced with the exact UX policy summary.

Checkout:
- Mobile helper text and error message replaced with the exact UX copy.
- Terms hint replaced with the checkout short form.
- "Try again" button label appears when the payment page cannot be reached.
- Email, mobile, GST and terms values are kept as drafts on this device.

Welcome page:
- Confirmation changed to "Your course is ready. Lesson 1 starts below." Focus moves to it.
- Added the country-mismatch message, with its placeholders.

Lesson player:
- Module states changed to Completed, In progress, Not started.
- Check answer is disabled until one option is chosen, as the design system requires. Radios start unselected.
- Captions control added (on by default, choice remembered).
- Notes now use an explicit Save button, disabled while empty.
- Transcript section added with a placeholder.
- Language line added (English only for now).
- Worksheet line now reads "Download worksheet (PDF, [size])".
- The lesson checks the device and sends a new or full device to the add-device page.

My courses:
- One primary action per view: "Continue where you left off: Module N, X min" on the first course. Other courses use a secondary "Open course".
- Certificate wording changed to "Available when all modules are complete."

Devices:
- Removal confirmation text replaced with the exact UX copy.
- Removal error has a "Try again" button.
- "Already removed" case handled.

Help and refunds:
- Refund form now asks "What happened?" as a required choice, with the two UX options. "Something else" shows an optional detail box.
- Outside the window, or for "something else", the exact UX notice appears with Send a message and Back to my courses.
- Error copy replaced with the UX wording (already refunded, request open, network).
- Confirmation says "within 3 business days" (see decision 3).

Admin:
- Course names remain editable. Price fields are added (see decision 7).

## 2. What was added

- sign-in.html: email one-time code sign-in (UX flow f). Email step, then a 6-digit code step with resend. Wrong, expired and too-many-attempts messages. Stubbed.
- add-device.html: add-device flow (UX flow b), reached from a lesson on a new or full device. Editable device name filled in automatically ("Chrome on Android"). Full-state message with Manage devices and Cancel. Network error with Try again. Stubbed.
- admin.html refund flow (UX flow e): order lookup, order page (amount, purchase date, days since purchase, status, Issue refund), refund review (amount, reason, 7-day exception note with "Add note"), confirmation with a new two-factor code, and Pending result with the audit line. Stubbed.
- Session timeout warning (js/app.js, NL.session): a dialog opens 2 minutes before the idle timeout, with "Stay signed in" and "Sign out" at equal size. Esc closes it. Focus is trapped. No countdown is shown. Learner pages and admin (after sign-in) use it.
- Form drafts (data-draft): refund and checkout fields keep their text on this device if the session ends.
- Course data: genre and level set from the confirmed genre list (Beginner or Intermediate). Prices are stored as amounts, with currency and label.
- Admin prices: India price and other-countries price fields, with a stub save (SPEC: price rule editable in the admin panel).

## 3. Stubs (none grants access, none calls a server)

All in NL.stub inside js/app.js. Each comment gives the replacement call and the return shape:
sendSignInCode, verifySignInCode, signOut, extendSession, startCheckout, getOrderStatus, getEnrolments, getProgress, saveProgress, downloadCertificate, checkDevice, addDevice, getDevices, removeDevice, getReceipts, downloadInvoice, sendRefundRequest, getLessonVideoUrl, getCaptionUrl, adminSignIn, searchOrders, getAdminOrder, issueRefund, saveCourseName, savePrices.

The 7-day window is checked in the browser only to choose which notice to show. The server must enforce it, and must also decide every refund. The "days since purchase" figure on the admin page is computed on the device and must come from the server.

## 4. Open placeholders

91 placeholder occurrences in the pages and JSON, covering 21 distinct items. Each is visible text in square brackets.

| Count | Placeholder | Where |
|---|---|---|
| 15 | [GRIEVANCE_EMAIL] | footers on all pages, help grievances section, refund policy text (course page, help) |
| 30 | [N] min (totalTime and each module) | data/courses.json, 5 courses |
| 6 | [Outcome statement: to be confirmed] | data/courses.json (5), course page default |
| 25 | [Module 1 to 5 title] | data/courses.json (5 each) |
| 3 | [count] | admin dashboard |
| 1 | [Preview video to be added] | course page |
| 1 | [Published reviews appear here, with the reviewer's name and date.] | course page |
| 1 | [Quiz question to be added], [Answer option A], [B], [C] (4 total) | lesson page |
| 1 | [Caption file to be added] | lesson page |
| 1 | [size to be added] and [Worksheet PDF to be added] | lesson page |
| 1 | [Transcript to be added. Expected date to be confirmed.] | lesson page |
| 1 | [Terms of sale text: to be confirmed by the owner] | help page |
| 1 | [Coupon rules: to be confirmed by the owner] | admin page |

Runtime-only placeholders in js/app.js:
- [Final price rule to be confirmed.] (shown on a country mismatch)
- [SESSION_IDLE_MINUTES: to be confirmed by the owner] (the 30 minute idle value)
- Fallback text "[Unknown]" and "[Purchase date unknown]" (admin order page)

Not built as placeholders: Hindi and Hinglish content, reviews data, quiz answer key ("Not quite. Here is why:").

## 5. Decisions needed from the owner

1. Grievance email. Still [GRIEVANCE_EMAIL]. SPEC says it will be set in the admin panel, but no field for it exists yet.
2. Course page button. It shows both prices ("Buy for Rs 99 or USD 5") because the country is only known at checkout. The UX example implies one price. Confirm this.
3. Reply time. Set to "within 3 business days" (the page format "[N] business days" with N = 3). The SPEC says "3 days". Confirm whether "business" stays.
4. Session idle length. 30 minutes is a placeholder. The warning shows 2 minutes before it.
5. Mobile number. SPEC collects it for country detection. The UX sign-in asks only for email, so it is collected at checkout only. Confirm.
6. Admin prices. Added, per SPEC. UX only lists course names under /admin/courses. Confirm.
7. Level. Derived from the genre list (Beginner or Intermediate). Confirm.
8. Free preview badge on module 1 of the course page. UX says no states before purchase. Confirm whether this badge is wanted.
9. Final price rule wording for a country mismatch.
10. Notes. Stored on this device only, as the page says. Search across notes (UX) is not built.
11. Lesson video controls. The "4 of 9 min" control is left to the browser's native controls.

## 6. Verification (static, run 30 Nov 2026)

- JavaScript syntax: `node --check js/app.js` passes.
- Script load: app.js loads against a stub DOM without errors. Every page's data-page value has a handler.
- JSON: data/courses.json parses. Five courses, names as confirmed.
- IDs: 111 IDs read by the script exist in the HTML. None are missing. Every validated field has an error element.
- HTML nesting: all 12 pages are balanced.
- Pre-ticked boxes or pre-selected radios: none. Terms box, GST details and the quiz are unticked or closed.
- Countdown or urgency wording: none in the page text. The only matches were code identifiers (for example "warnTimer") and a code comment.
- Hard-coded prices and course names: none in the HTML or the script.
- Not done: a browser run, screen-reader testing, and a contrast re-check of the rendered page. These need a served copy of the folder.
