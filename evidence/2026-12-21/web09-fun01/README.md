# WEB09 and FUN01 funnel verification

21 December 2026, Australia/Sydney. Portfolio base commit 47f85e5dfc7f47bc50dc4a65a3057232338184c7.

## Live read and negative validation

- The public checklist exposed consent version 2026-10-15. A synthetic request with consent=false returned HTTP 400 and "consent is required". The request used a reserved example.invalid address.
- The portfolio booking page linked to the agency CalendarBug free introductory call. The CalendarBug event URL returned HTTP 200. No appointment was booked.

## Patch and controlled retest

The Worker now requires the current checklist consent version and canonical page, and records the verified values in the forwarded consent object. The browser advances to the thank-you page only on an HTTP success with an explicit JSON acknowledgement.

Using the real local Worker handler with a mocked webhook receiver, four invalid consent cases returned HTTP 400 without forwarding. A missing webhook returned 503. A valid submission forwarded the normalized synthetic address and versioned, timestamped consent. A mock 503 produced a user-facing 502 response, and a manual retry succeeded when the receiver recovered. A repeated identical submission forwarded again. No downstream deduplication claim is made.

Browser script syntax, repository syntax and git diff checks passed. Prompt sync skipped because the private source specification was unavailable in the checkout. The Worker patch was not deployed.

## Outstanding

Verify a controlled mailbox receives the checklist and a persisted consent record exists at the connected provider. Reconcile duplicate and retry behavior in that receiver before adding automatic retries. Exercise booking confirmation, reminder timing, reschedule and cancellation against an authorized test event or slot. WEB09 and FUN01 remain open.

## Live follow-up with the approved inbox

At 10:46:47 AEDT on 21 December, one synthetic consented request to the live portfolio opt-in endpoint returned HTTP 503 with "signup is not available right now". On the reviewed Worker source, this exact response is the guard for an unavailable LEAD_WEBHOOK_URL binding. No matching checklist email was found in the approved mailbox after the request. The production binding and receiver must be verified before the successful delivery, persisted consent, live retry and duplicate cases can run.

The public agency CalendarBug event displayed Sydney (GMT+11) and offered 4:00 pm on Tuesday 22 December 2026 for a 20-minute call. No isolated event was verified and the live slot was left unbooked pending approval. Confirmation and reminder tests remain open.

## Approved booking and receiver follow-up

The approved CalendarBug event and time were selected and verified in the booking form: Tuesday 22 December 2026, 4:00–4:20 pm Sydney time (AEDT). CalendarBug requires an attendee phone number. The form was left unsubmitted pending a user-controlled test number, so confirmation and reminder delivery are unverified.

The existing repository configuration documents LEAD_WEBHOOK_URL as a Worker secret and lists provider options. No approved, connected checklist receiver or authenticated Worker configuration route was verified in this session. No placeholder destination was installed and no production binding was changed. Repeat the live consent and email checks once the receiver is connected, then exercise retry and deduplication against its persisted records.

## Brevo onboarding and Cloudflare verification

The signed-in Cloudflare dashboard for the portfolio production Worker listed CONTACT_EMAIL and did not list LEAD_WEBHOOK_URL. The signed-in Brevo session presented onboarding rather than the workspace's forms and automations. The exit action required an onboarding goal and prior-platform selection. No checklist-compatible intake could be verified, and no binding change or live retest was made in this follow-up.

## Brevo workspace verification after onboarding

In the signed-in Hossain Consulting workspace, the Brevo Forms > Sign-up view showed the empty-state prompt to create a sign-up form. Automations showed the first-automation onboarding screen and said automations would be ready once the user profile was complete. These views exposed no existing checklist intake. The production binding requires a compatible receiver, so it was left unchanged. No new signup was sent during this check. The prior HTTP 503 and missing-binding findings still block live consent persistence, checklist email, retries and duplicate verification.

## Native Brevo inbound webhook availability

In the signed-in Hossain Consulting workspace, Plugins & Integrations > Webhooks > Inbound webhook displayed "Inbound webhooks is only available on enterprise plan." The creation dialog showed an upgrade action instead of a creation action. This blocks the native intake compatible with the current production Worker's HTTP POST contract.

No subscription upgrade, receiver activation, secret change, or further live submission was performed. The prior HTTP 503 remains the last live result. A server-side Brevo API integration is an alternative to evaluate separately. It needs secure credential provisioning, an approved sender and an explicit consent and idempotency design before production activation.

## Direct Brevo API pilot

The Worker now supports a pilot scoped to the address configured in BREVO_CHECKLIST_TEST_EMAIL when the BREVO_API_KEY secret and CONTACT_EMAIL sender are configured. The existing webhook behavior remains available. The pilot posts a versioned, timestamped consent event to Brevo before requesting the checklist email. It does not start a nurture sequence.

Local mock tests passed for consent mapping, rejected consent events, an email API response lost after acceptance, reuse of the same delivery key on retry, and Brevo's documented duplicate-email response. Repeated submissions can record multiple consent events. Email deduplication is limited to Brevo's documented 30-minute window. Worker consent tests and npm syntax checks passed. Prompt sync remained skipped because the private source was unavailable.

Production acceptance remains pending secure API credential provisioning, verification of the Brevo sender and deployment. No production email, consent event, retry or duplicate result is claimed for this patch.

## Production deployment preflight

The user reported saving BREVO_API_KEY in Cloudflare. The tracked checkout matched reviewed PR head 0c36f142338cadcc8706f189957af69d5f946ff8. Wrangler 4.129.0 successfully compiled the Worker and 109 assets with the approved inbox allowlist and keep-vars in a dry run. Wrangler whoami reported expired authentication and could not refresh in the non-interactive environment. No production upload was attempted. Brevo sender, live consent, inbox delivery, retry and duplicate behavior remain unverified.

## Production deployment and live consent checks

Wrangler authenticated to the portfolio account using the Windows trusted CA store. Production was deployed from PR #54 commit 8378edbe27fdab25b8f582de4fd0e3b6de91294a. The previous Worker version was d76c184c-c20f-4343-91ae-2fb1d773a748. Deployment status reported 100 percent on version 2c345404-f842-45c4-901f-1842e660d667. The deploy preserved existing variables and set the test-inbox allowlist.

The public funnel script returned HTTP 200 and contained the new explicit acknowledgement guard. Live missing-consent and unknown-version cases returned HTTP 400. A valid synthetic checklist request to the approved inbox returned HTTP 503. Wrangler listed zero Worker secrets before and after deployment, so the direct Brevo pilot could not activate. Brevo sender verification, persisted provider consent, actual inbox delivery and live retry/duplicate checks remain outstanding. No secret value was read or recorded.

## Brevo sender verification and production retest

Brevo initially listed only its existing Gmail sender. The intended agency mailbox was registered as Hossain Consulting and Brevo displayed Verified after mailbox verification. Brevo separately reported that the sender domain was not authenticated during setup. No DNS changes were made.

Wrangler still reported zero secrets on the production portfolio Worker and 100 percent traffic on version 2c345404-f842-45c4-901f-1842e660d667. The version list showed no newer upload. At 11:19:50 AEDT a valid synthetic request to the approved inbox again received HTTP 503, "signup is not available right now". The pilot did not activate. Live consent persistence, checklist delivery, retries and duplicate handling could not be exercised. No secret or verification code was recorded.

## Live test on the secret-bearing version

Cloudflare reported that version a9526a92-5d3b-4858-a05f-59627c1c13f9 served 100 percent of production traffic and listed BREVO_API_KEY as secret_text. At 11:30:07 AEDT a no-consent request returned HTTP 400 and a valid synthetic request returned HTTP 502 ("could not save your details"). This is the Brevo-path failure response, but it does not identify whether consent recording or message sending failed. No matching checklist message was found in the approved inbox. No duplicate replay was sent after the failed initial attempt. Live consent persistence, delivery, retry and deduplication remain unverified. No key value was accessed.

## Brevo 502 diagnosis, production fix and verification

Sanitized Cloudflare logs isolated the 502 to a redirect during the Brevo consent event. The Worker now handles one redirect on the same HTTPS origin and blocks credential forwarding to other origins. Request timeouts use an AbortController, and diagnostics emit only fixed classifications or HTTP status. Production version 7e02ff72-6947-4401-8f92-1d2473ed4007 includes this fix.

The first successful post-fix request returned HTTP 200 and the approved inbox received the checklist at 11:35:38 AEDT from the verified agency sender. The Worker requires a successful Brevo consent-event response before sending. This verifies API acceptance, with independent inspection of Brevo's stored event still outstanding. The PDF URL returned HTTP 200 application/pdf.

An identical replay at 11:36:05 AEDT returned HTTP 200 and the inbox search still showed one checklist message. The observed deduplication is within Brevo's 30-minute window. Consent may be recorded more than once. The local mock verifies that an accepted email request with a lost response is retried using the same key. A forced provider outage was not run in production, and no provider record or secret value was exported.

## Brevo contact timeline verification

Brevo's contact history showed two stored portfolio_checklist_consent events for the approved test contact, each displaying given as 1, page as /checklist and version as 2026-10-15. The history also showed one transactional checklist email delivered at 11:35 AEDT. This independently confirms consent persistence and one delivery across the initial request and replay. The replay logged another consent event.

The pilot remains restricted to the approved inbox. A real transient provider failure was not injected in production. Public rollout, consent-event deduplication if required, and CalendarBug confirmation/reminder lifecycle tests remain open.
