# Platform demo case studies

Date/time and timezone: 15 December 2026, about 08:50 UTC (19:50 AEDT).
Requirement: add five labelled fictional demo case studies, one per platform, with inspectable artifacts, an index, and an open pull request. Do not merge and do not deploy.
Environment/target: portfolio repository working tree on branch `cursor/platform-demo-case-studies-ee10`. Local preview via Python’s static server. Not a Cloudflare deploy.

## Changes

Added `public/demos/` with an index and five case-study pages:

- Coppergum Plumbing — Salesforce (Marrickville plumber, fictional)
- Grevillea Movement Clinic — HubSpot (Leichhardt physiotherapy, fictional)
- Spinifex Practice Coaching — ScalePlus / PipeLeads (Sydney coach, fictional)
- Stringybark Cooling — GoHighLevel (Blacktown air conditioning, fictional)
- Sheoak Ledger — ClickFunnels (Parramatta bookkeeping, fictional)

Each page and each homepage card carries the sentence “Demo project / fictional client: built for portfolio demonstration”. Sample Salesforce metadata, HubSpot JSON, a PipeLeads workflow spec, a GoHighLevel snapshot spec and ClickFunnels copy live under `public/demos/artifacts/`. The homepage Projects area, the links hub, the sitemap and the README simulation disclosure point at them.

Private `hossainconsulting/agency-dev` (branch `codex/delivery-readiness-2026-12-06`) and `hossainconsulting/brain` were read for the shape of an internal-task reminder and a PipeLeads follow-up that was left off. Org ids, usernames, workspace URLs, local paths and workflow ids from those repos were not copied. The public Apex sample was not the class that reported 11 passing tests on 8 December 2026. This page does not claim a new test run.

## Validation

1. `npm run check` — exit 0. JavaScript syntax checks passed. `prompt-sync` skipped because `/agent/repos/acquisition-system/agents/Agent_Inbound_CONCIERGE.md` is not on this machine.
2. `git diff --check` — no whitespace errors.
3. Python parse of new and edited HTML, JSON under `public/demos/artifacts`, Salesforce XML, and `public/sitemap.xml` — 0 errors. Relative links on the demo pages resolved to files.
4. `python3 -m http.server 8765 --bind 127.0.0.1 --directory public`. `GET /demos/` returned 200. Playwright (system Chrome, headless) opened the index, five case studies and `/#platform-demos` at 1280×900 and 390×844. Each returned 200, contained the demo label, and had no horizontal page overflow (`scrollWidth` equal to `clientWidth`). Clicking the first “Read the case study” link landed on `/demos/coppergum-plumbing/`. `GET` of `CG_ReminderService.cls` returned 200. `GET /links.html` returned 200 and contained the Coppergum link. `GET /links` returned 404 on this Python server, which does not apply Wrangler’s clean URL for `links.html`.
5. Screenshots from that run are attached to the pull request. They are not committed as binary files in this folder.

## Limitations / checks not run

- `CG_ReminderServiceTest` was not run. No Salesforce org, scratch org or `sf` deploy was used. The class is source only.
- HubSpot, PipeLeads, GoHighLevel and ClickFunnels specimens were not imported or activated. No messages were sent.
- `npx wrangler deploy` was not run. Merging this branch does not publish the live site. The documented release remains a manual `npx wrangler deploy` from an authenticated Cloudflare session, followed by the README’s live checks.
- Cloudflare `_headers`, the Worker, and `/links` clean-URL redirects were not exercised. Python static preview does not apply them.
- `prompt-sync` was skipped, as above.
- A favicon request is not part of this change. One early console 404 did not repeat on a second load of `/demos/`.

## Related

Pull request: https://github.com/hossainconsulting/portfolio/pull/50
Case-study commit: https://github.com/hossainconsulting/portfolio/commit/96ffe811deaa2c971730f73a8a656827204ae71f
Not merged. Not deployed. Screenshot files are linked from the pull request for people who can open this agent’s files. They are not committed into the repository.
