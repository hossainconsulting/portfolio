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
