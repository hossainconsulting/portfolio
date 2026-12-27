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
- **Observed gaps / follow-ups**:
  - **No timezone label:** Neither the confirmation page nor the confirmation email states `AEDT` / `Australia/Sydney` next to `10:00 AM - 10:20 AM`.
  - **No attendee self-service Reschedule or Cancel links:** Verified end-to-end (both confirmation page and full scrolled confirmation email footer contain no Reschedule or Cancel links). Reschedule/cancel capability and reminder configuration must be verified inside the CalendarBug dashboard, and the Monday 4 Jan 2027 10:00–10:20 AM AEDT test booking must be cancelled from the CalendarBug dashboard (and/or connected calendar) to free the slot.
  - **Reminder copy / delivery:** Neither the confirmation page nor confirmation email states reminder timing; live reminder delivery remains unverified.
  - **Minor third-party console error:** CalendarBug's phone input pattern attribute (`^[0-9+().\-\s]{7,}$`) logged a regex syntax error under Chrome's `/v` mode; it did not block submission.
