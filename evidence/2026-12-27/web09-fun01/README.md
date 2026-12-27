# WEB09 public rollout prep, DNS auth check, and FUN01 CalendarBug booking verification

27 December 2026, Australia/Sydney.

## 1. WEB09 — Public Brevo checklist rollout PR (not deployed)

- Removed the `lead.email === env.BREVO_CHECKLIST_TEST_EMAIL` allowlist gate in `src/index.js` so `POST /api/optin` delivers validated `/checklist` requests via `deliverBrevoChecklist` for any valid visitor email once deployed.
- Preserved consent validation (`consent === true`, `consent_version === "2026-10-15"`, `page === "/checklist"`), honeypot handling, deterministic SHA-256 `idempotencyKey` on Brevo `/smtp/email`, single retry on transport error or HTTP 5xx, and HTTP 503 fallback when neither Brevo nor `LEAD_WEBHOOK_URL` is configured.
- Production Worker was **not** deployed in this PR.

### Local handler verification (mocked Brevo API)

Verified against `src/index.js` using a local mock `fetch` intercepting `https://api.brevo.com/v3`:
- Missing consent (`consent: false`) → HTTP 400 (`consent is required`), zero Brevo calls.
- Public visitor email (`visitor@example.invalid`) with mocked Brevo 200 → HTTP 200; called `/events` (`portfolio_checklist_consent`) then `/smtp/email` with deterministic `idempotencyKey`.
- Transient HTTP 502 on first `/smtp/email` attempt followed by HTTP 200 → HTTP 200 after one retry using the identical `idempotencyKey`.
- Persistent HTTP 502 on `/smtp/email` → HTTP 502 (`could not save your details`).
- Unset `BREVO_API_KEY` and `LEAD_WEBHOOK_URL` → HTTP 503 (`signup is not available right now`).

## 2. Brevo sender-domain DNS authentication check (`hossainconsulting.com`)

Checked public DNS records on 27 December 2026:
- **MX**: `smtp.google.com` (priority 1).
- **SPF (`hossainconsulting.com` TXT)**: `v=spf1 include:_spf.google.com ~all` — Google Workspace only; no `include:spf.brevo.com`.
- **DMARC (`_dmarc.hossainconsulting.com` TXT)**: `v=DMARC1; p=none; rua=mailto:hemayet@hossainconsulting.com`.
- **Brevo domain auth / DKIM**: No `brevo-code` TXT record and no `brevo1._domainkey`, `brevo2._domainkey`, `mail._domainkey`, or `sib._domainkey` TXT/CNAME records found.

**Finding:** `hossainconsulting.com` is **not** domain-authenticated for Brevo yet. Add Brevo's domain authentication DNS records (Brevo DKIM CNAMEs + `brevo-code` TXT, and SPF if required by Brevo) before or alongside production deployment to avoid spam-folder delivery for public visitors.

## 3. FUN01 — Controlled CalendarBug booking verification

- **Live URL**: `https://portfolio.hossainconsulting.com/book` (HTTP 200) → `https://www.calendarbug.com/book/hemayet-hossain/free-introductory-call`.
- **Timezone & availability verified**: Displayed `Sydney (GMT+11)`; offered Mondays and Tuesdays only (15-minute slots from 9:00 AM to 4:30 PM for a 20-minute "Free introductory call").
- **Booking submission verified**: Submitted one controlled test booking using the approved agency inbox and an approved user-controlled test phone number (number intentionally omitted from this public record).
  - `POST /api/public/bookings` returned HTTP 200 (`status: confirmed`) for **Monday, 4 January 2027, 10:00 AM–10:20 AM AEDT** (`2027-01-03T23:00:00.000Z`–`2027-01-03T23:20:00.000Z`, confirming accurate UTC+11 DST conversion).
  - Confirmation screen displayed `"Booking Confirmed!"`, the booked date/time, and Location `"Discovery Call"`.
- **Confirmation email verified (22:13 AEDT):**
  - Delivered immediately from `bookings@mail.calendarbug.com` to the approved agency inbox (`Subject: Meeting Confirmed: Free introductory call`).
  - Displayed attendee name (`FUN01 Test Booking`), Date (`Monday, January 4, 2027`), Time (`10:00 AM - 10:20 AM`), Zoom location link (omitted from public evidence), `"Add to Google Calendar"` button, and footer `Booking ID`.
- **Dashboard cancellation & calendar sync verified (27 Dec 2026):**
  - Before cancellation, the test booking appeared on **Monday, 4 January 2027 at 10:00 AM AEDT** in CalendarBug, Google Calendar, and Outlook.
  - Cancelled from the CalendarBug dashboard: removed from CalendarBug Upcoming, removed from Google Calendar, and removed from Outlook.
  - Host cancellation email (`"Booking Canceled"`) arrived immediately. CalendarBug did not send a separate client cancellation email — only Google's `"Canceled:"` calendar notice was sent, and both Google's invite and cancellation notice landed in Spam in the test inbox (operational note: email clients directly if cancelling a real booking).
- **Event settings verified (*"Free introductory call"*):**
  - **Reschedule/cancel links:** Not supported in CalendarBug's confirmation template (no template variable or toggle available). Added explicit reschedule/cancel contact guidance (`hemayet@hossainconsulting.com`) to `public/book.html` in this PR and updated the CalendarBug confirmation email template with the matching line (27 Dec 2026).
  - **Reminders:** Enabled at **24 hours and 1 hour before**, with email notifications turned on (live receipt of an automated reminder email remains to be observed on an upcoming booking).
  - **"Require confirmation":** Turned on in settings, though CalendarBug documentation notes bookings confirm immediately.
  - **Reschedule flow:** Under *Booked Meetings*, Reschedule only opens a booking link or email draft; CalendarBug's guide describes an *Edit / Reschedule* action from the Calendar view (not yet exercised on a live booking).
- **Remaining minor findings:**
  - **No timezone label:** Neither the confirmation page nor confirmation email displays `AEDT` / `Australia/Sydney` next to `10:00 AM - 10:20 AM`.
  - **Third-party console error:** CalendarBug's phone input pattern attribute (`^[0-9+().\-\s]{7,}$`) logged a regex syntax error under Chrome's `/v` mode; it did not block submission.

## 4. Production deployment & Brevo DNS verification (27 December 2026, ~22:59–23:15 AEDT)

### Cloudflare Workers deployment (`portfolio`)
- Merged PR #65 to `main` (`b536fe6`) and deployed with `wrangler deploy --keep-vars` (using `--use-system-ca`).
- Active production version: **`2ea8f8c7-5dff-44c1-ac51-7b376fc89a0a`** serving **100%** traffic (`2026-12-27T11:59:09Z`).
- Updated static asset `/book.html` uploaded; `BREVO_API_KEY` (`secret_text`) and `CONTACT_EMAIL` (`hemayet@hossainconsulting.com`) verified intact.
- Live post-deploy checks:
  - `GET https://portfolio.hossainconsulting.com/book` → **HTTP 200**, containing the reschedule/cancel guidance (`Need to change or cancel? Email hemayet@hossainconsulting.com and we'll sort out a new time.`).
  - `GET https://portfolio.hossainconsulting.com/checklist` → **HTTP 200**.
  - `POST https://portfolio.hossainconsulting.com/api/optin` with `consent: false` → **HTTP 400 Bad Request**. (No fake external address was sent with `consent: true` to avoid a Brevo hard bounce.)

### Brevo domain authentication DNS propagation (`hossainconsulting.com`, queried via `1.1.1.1`)
- **`hossainconsulting.com` (`TXT`)**: `brevo-code:...` verification record live (alongside existing Google SPF `v=spf1 include:_spf.google.com ~all`).
- **`brevo1._domainkey.hossainconsulting.com` (`CNAME`)**: live → `b1.hossainconsulting-com.dkim.brevo.com` (resolving to valid 2048-bit RSA DKIM key).
- **`brevo2._domainkey.hossainconsulting.com` (`CNAME`)**: live → `b2.hossainconsulting-com.dkim.brevo.com` (resolving to valid 2048-bit RSA DKIM key).
- **`_dmarc.hossainconsulting.com` (`TXT`)**: live → `v=DMARC1; p=none; rua=mailto:hemayet@hossainconsulting.com` (DMARC aligns via Brevo DKIM).

### Remaining checks
- **WEB09:** One live public-inbox submission from an alternate controlled inbox to verify non-pilot inbox delivery under DKIM; consent-event deduplication decision; separate chat-model / lead webhook path.
- **FUN01:** Observe live delivery of an automated 24h/1h CalendarBug reminder email on an upcoming booking, and exercise Calendar-view Edit/Reschedule if needed.
