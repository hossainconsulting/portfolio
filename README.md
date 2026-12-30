# Hossain Consulting Portfolio

Hemayet Hossain’s Salesforce + AI Solutions Engineering portfolio,
building toward Forward Deployed Engineering.

The portfolio presents self-directed projects across Salesforce,
automation, AI and integrations. Project pages distinguish work in
progress from queued work.

**Live portfolio:** https://portfolio.hossainconsulting.com
**GitHub:** https://github.com/hossainconsulting
**Lab:** working copy maintained on `paperclip-dev` (Fedora Server 44, VirtualBox VM on my own hardware). `paperclip-dev` is my lab name for the Fedora Server VM.

## Websites and profiles

[Personal website](https://hemayethossain.com) ·
[Hossain Consulting](https://hossainconsulting.com) ·
[Evidence by skill](https://portfolio.hossainconsulting.com/#evidence) ·
[All links](https://portfolio.hossainconsulting.com/links)

**Hemayet Hossain — personal profiles**

[Facebook](https://www.facebook.com/profile.php?id=61553978682903) ·
[Instagram](https://www.instagram.com/sirhemayethossain/) ·
[X](https://x.com/hemayetAI) ·
[Reddit](https://www.reddit.com/user/hemayetAI/) ·
[TikTok](https://www.tiktok.com/@sirhemayethossain) ·
[YouTube](https://www.youtube.com/@sirhemayethossain) ·
[Pinterest](https://au.pinterest.com/hemayethossain/) ·
[LinkedIn](https://www.linkedin.com/in/hemayethossain/) ·
[Trailblazer](https://www.salesforce.com/trailblazer/hemayethossain)

**Hossain Consulting — agency profiles**

[Facebook](https://www.facebook.com/profile.php?id=61554142802965) ·
[Instagram](https://www.instagram.com/hossainconsulting/) ·
[X](https://x.com/HossainConsult) ·
[Reddit](https://www.reddit.com/user/hossainconsulting/) ·
[LinkedIn](https://www.linkedin.com/company/hossain-consulting) ·
[YouTube](https://www.youtube.com/@hossain-consulting) ·
[TikTok](https://www.tiktok.com/@hossainconsulting) ·
[Pinterest](https://au.pinterest.com/hossainconsulting/) ·
[Founder’s Trailblazer](https://www.salesforce.com/trailblazer/hemayethossain)

## Technology and structure

Static HTML and CSS served through Cloudflare Workers static assets, with
a Worker endpoint for the proposed CONCIERGE widget. There is no frontend
build step; the Worker uses the Anthropic SDK.

- `public/index.html` — portfolio homepage.
- [public/demos](public/demos) — five fictional platform case studies and the files behind them. A Git commit does not publish them; deployment stays the manual Wrangler step below.
- [public/links.html](public/links.html) — `/links` website, evidence and social-profile hub; Wrangler also redirects `/links/` and `/links.html` to `/links`.
- [public/writing](public/writing) — standalone articles and local images; each article carries its own inline styles.
- [public/service-agent-patterns.html](public/service-agent-patterns.html) — service-agent pattern library, linked from the Meridian Appliance Care card at `/service-agent-patterns`; live routing awaits release verification.
- `public/404.html` — custom page for unknown paths.
- `public/_headers` — static asset response headers.
- `wrangler.jsonc` — Worker and static asset configuration.

The Worker is named `portfolio`. Its asset directory is `public/`,
with `not_found_handling` set to `404-page`. The configuration disables
workers.dev and preview URLs.

## CONCIERGE widget (draft)

This branch adds `public/widget.js`, widget markup in `public/index.html`, and a Worker in `src/index.js` serving static assets and `POST /api/chat`. The system prompt is in `src/system-prompt.js`. This describes proposed source functionality, not a verified live release.

The browser sends conversation history to the Worker. The Worker checks message roles, content types, message and conversation size, and turn count before calling Anthropic. The API key is supplied as a Worker secret, rather than embedded in browser code. The `capture_lead` tool sends the structured lead and transcript to `LEAD_WEBHOOK_URL`; delivery failures are reported to the assistant for an email fallback. Lead details are also logged by the Worker.

### Configuration and launch requirements

- `ANTHROPIC_API_KEY`: Worker secret required for model calls.
- `LEAD_WEBHOOK_URL`: Worker secret for lead delivery; configure and verify delivery before promising a reply.
- `CONTACT_EMAIL`: public configuration in `wrangler.jsonc`.
- `CONTACT_PHONE`: optional Worker secret; supplying it allows the assistant to share that number publicly.
- Rate-limit `/api/chat` before public traffic. Request-size limits do not limit request frequency.
- Publish and link a privacy statement describing lead and transcript handling before launch.

These requirements were not verified during the 7 October 2026 conflict resolution. The PR remains draft. No secrets were configured and no deployment ran.

### Local widget checks

```bash
npm install
npm run check
npm run dev
```

Use a gitignored `.dev.vars` for local secrets. Never commit real keys or webhook credentials. Python's static preview below cannot exercise `/api/chat`.

`npm run check` checks JavaScript syntax and compares the runtime prompt with the private `acquisition-system/agents/Agent_Inbound_CONCIERGE.md` source when that sibling repository is available; otherwise that comparison is skipped. It does not prove live model compatibility, browser behaviour or webhook delivery. The initial PR describes historical mock checks; those were not independently replayed for this documentation resolution. A live conversation and lead-delivery check remain launch prerequisites.

## Local preview

From the repository root:

```bash
python3 -m http.server 8000 --bind 127.0.0.1 --directory public
```

Open http://localhost:8000. Stop the server with Ctrl+C.

This previews page content. Python’s server does not apply Cloudflare’s
`_headers` file or reproduce its routing configuration.

## Deployment

The established release process is manual using Wrangler.
A Git push is not a deployment step in this workflow.

Prerequisites: Node.js, npm and access to the Cloudflare account
hosting the `portfolio` Worker.

From the repository root:

```bash
npx wrangler login
npx wrangler whoami
npx wrangler deploy
```

Login is needed when the machine is not already authenticated.
Check the account before deploying.

The positioning update from PR #14 was manually deployed on
15 September 2026 and verified in a browser on the public domain.

## Domain observations

Checked on 16 September 2026:

| Address | Observed response |
| --- | --- |
| http://portfolio.hossainconsulting.com/ | 301 redirect to the HTTPS portfolio address |
| https://hossainconsulting.com/ | 200 response with a Vercel server header; no redirect in that response |

These observations replace the outdated 19 August notes about HTTP
being served without a redirect and the apex domain returning 403.

The portfolio address is https://portfolio.hossainconsulting.com.
The apex domain currently responds separately. Its hosting and
configuration are outside this repository.

Response checks do not establish which dashboard setting implements
a redirect. Recheck behaviour before changing domain configuration.

## Release verification

Open the public portfolio and confirm the expected content after a
hard refresh.

From the repository root, compare the deployed homepage with the
local file:

```bash
curl -fsS --max-time 20 https://portfolio.hossainconsulting.com/ -o /tmp/hossain-portfolio-live.html &&
diff - /tmp/hossain-portfolio-live.html < public/index.html
```

No diff output means the files match.

Check the links hub after deployment. `/links` should return 200 and match
`public/links.html`; `/links/` and `/links.html` should redirect to `/links`.
Use Wrangler (`npm run dev -- --local`) for the same checks locally. A Python
static preview does not reproduce these redirects.

```bash
curl -fsSL --max-time 20 https://portfolio.hossainconsulting.com/links -o /tmp/hossain-portfolio-links.html &&
diff public/links.html /tmp/hossain-portfolio-links.html
curl -sSI --max-time 20 https://portfolio.hossainconsulting.com/links/
curl -sSI --max-time 20 https://portfolio.hossainconsulting.com/links.html
```

Check the custom 404 response; expect status 404 and a nonempty body:

```bash
curl -sS --max-time 20 -o /dev/null \
  -w '%{http_code} %{size_download} bytes\n' \
  https://portfolio.hossainconsulting.com/no-such-page
```

Inspect deployed response headers against `public/_headers`:

```bash
curl -sSI --max-time 20 https://portfolio.hossainconsulting.com/
```

Check domain responses:

```bash
curl -sSI --max-time 20 http://portfolio.hossainconsulting.com/
curl -sSI --max-time 20 https://hossainconsulting.com/
```

## AI-assisted project method

The [AI-assisted project workflow](docs/ai-assisted-project-workflow.md) maps learning, research, writing and evaluation prompts to existing repositories. Its examples are planning aids; project completion requires linked evidence.
The [AI resource triage (5 October 2026)](docs/ai-resource-triage-2026-10-05.md) records which saved social-media prompts were kept for current projects and why the rest were dropped.

## Simulation disclosure

The Salesforce projects presented here are simulations, not client work.
SunRise Solar Solutions, Meridian Field Services, TradeLink Group,
Meridian Appliance Care, Coastline Retail Group, Ironbark Industrial
Supply and Kurrajong Energy are fictional companies.

The platform demos at [public/demos](public/demos) are a separate set of
fictional businesses, one per offered platform: Coppergum Plumbing
(Salesforce), Grevillea Movement Clinic (HubSpot), Spinifex Practice
Coaching (ScalePlus / PipeLeads), Stringybark Cooling (GoHighLevel) and
Sheoak Ledger (ClickFunnels). Each page is labelled “Demo project /
fictional client: built for portfolio demonstration”. Sample metadata,
workflow specs and funnel copy live under `public/demos/artifacts/`.
Figures on those pages are design targets or simulated illustrations.
The Coppergum Apex sample was not deployed or test-run for the page.
A private Developer Edition rehearsal of a similar internal-task pattern
reported 11 passing tests on 8 December 2026; that rehearsal is not the
public Coppergum package and is not republished here.

Home Services AI is a self-directed AI engineering project.
In-progress and queued work must not be presented as completed delivery.

Linux Automation Lab is a self-directed lab project, not paid work.
Northside Logistics, named on simulated tickets TKT-101 through TKT-104, TKT-204, TKT-231, TKT-262, TKT-288 and TKT-402, on simulated change CHG-0009, and on simulated incidents INC-0001 to INC-0003, is a fictional company.
P01 through P11 of 12 planned ticket-style projects were completed in December 2026.
The RHCE (EX294) exam is not passed. The public repository is
[hossainconsulting/linux-automation-lab](https://github.com/hossainconsulting/linux-automation-lab).

Penetration Testing Lab Practice is a self-directed lab on `oscp-dev`
(Kali Linux), not paid work. Projects 1–7 were completed through
26 December 2026 against localhost targets only. Full multi-VM Windows AD
and OSCP exam preparation remain ongoing. The OSCP exam is not passed.
The lab repository (`vm-lab`) is private; the sanitised report and
evidence are available on request.

No real customer data is used in these portfolio simulations.

## Verified Salesforce credentials

Hemayet Hossain holds four credentials verified through Salesforce's public credential record: Salesforce Certified Agentforce Specialist, Salesforce Certified Platform Administrator II, Salesforce Certified Platform App Builder, and Salesforce Certified Platform Administrator.

[View the public Salesforce credential record](https://trailhead.salesforce.com/en/credentials/certification-detail-print/?searchString=/EMytG9drkgo/H4/0tgVITa/sw2U8vhbkvkc3jqlaJgauY5cCr+PvNo4YAw1Ki9f) · [Review the Salesforce User Lifecycle SOP](https://github.com/hossainconsulting/salesforce-user-lifecycle-sop)


## AI contributor credit

**OpenAI Codex** is credited as an AI-assisted contributor (Chief of Engineer) for authorised
repository work under Hemayet Hossain's direction. This includes assistance
with documentation and repository maintenance; implementation or validation
contributions are recorded in the relevant commits and task evidence.

**Anthropic Claude Code** is also credited as an AI-assisted contributor (Chief of Staff) for
authorised repository work under Hemayet Hossain's direction, including coding,
writing and documentation. Commits it co-authored carry a
`Co-Authored-By: Claude` trailer.

**Grok Bot** is also credited as an AI-assisted contributor (Chief of Operations) for authorised
repository work under Hemayet Hossain's direction, including day-to-day operations,
schedules, outreach, site checks and reporting.

**Google Antigravity** is also credited as an AI-assisted contributor (Chief of Platform & Integration)
for authorised repository work under Hemayet Hossain's direction, including cross-VM and MCP
integrations, cloud platform orchestration, browser verification, and project-based Architect
skills development.

Hemayet Hossain remains the project owner and decision-maker. These credits do
not represent separate GitHub accounts or collaborator invitations, and do
not change existing authorship, licensing or project completion claims.

## Presence and SEO source

[presence](presence) contains profile records, branding and content playbooks, launch and measurement guides, and supporting assets. Profile verification labels describe their recorded dates; they were not refreshed during this conflict resolution. [.claude/skills](.claude/skills) holds the proposed presence workflows.

The source includes [public/links.html](public/links.html), a social preview image, robots.txt, sitemap.xml and an IndexNow verification file. Homepage canonical, social preview and structured-data markup are source configuration, not evidence of deployment, indexing, account ownership or search-engine verification. Account registrations and publication require separate authorised work.

## Linux Automation Lab

The current lab is the public repository
[hossainconsulting/linux-automation-lab](https://github.com/hossainconsulting/linux-automation-lab):
RHEL 9, ansible-core 2.14, and VirtualBox linked clones on 192.168.56.0/24,
working toward RHCE (EX294). The exam is not passed. P01 ("Stand up the
managed-node estate", TKT-101), P02 ("Baseline host hardening and time sync",
TKT-102), P03 ("Load-balanced web tier behind HAProxy", TKT-103), P04
("Users, groups, least-privilege sudo, and Ansible Vault", TKT-104), P05
("Service desk user lifecycle (onboarding and leaver)", TKT-204), P06
("Persistent LVM exports volume and live online grow", TKT-231), P07
("SELinux and firewalld service outage on port 8081", TKT-262), P08
("Nightly cleanup timer, self-healing httpd, and persistent logs", TKT-288),
P09 ("Monthly security patch window, nightly /etc backups, and fleet
health report", CHG-0009), P10 ("On-call incident drills with
blameless postmortems", INC-0001 to INC-0003), and P11 ("CI lint
checks and a rootless container service", TKT-402) of 12 were completed
in December 2026 as simulated tickets, a simulated change record, and
simulated incidents for fictional Northside Logistics. Lab `main` is
`c7afbb5` (P11 merge, content commit `093ba58`, 2026-12-30). The homepage
Infrastructure card is the portfolio entry.

[learning/ansible-linux](learning/ansible-linux) used to hold a separate
planned curriculum (Ubuntu and Rocky hosts, twelve modules, all recorded as
Not started). That curriculum was not started. The folder now points at the
public lab. Those files are not site assets: the static asset directory is
`public/`.

## Penetration Testing Lab Practice

The current lab is maintained in the private `vm-lab` repository on
`oscp-dev` (Kali Linux). Projects 1–7 of the hands-on lab roadmap were
completed through 26 December 2026, including Home Lab Setup, Web
Application Testing, Linux Privilege Escalation, Active Directory Toolkit
with offline NTLM cracking and SMB credential pivot, the Professional
Penetration Test Report, and the Timed End-to-End Mock Engagement.
Targets were localhost only. Full multi-VM Windows AD and OSCP exam
preparation remain ongoing. The OSCP exam is not passed. The homepage
Offensive security card is the portfolio entry. Sanitised report and
evidence are available on request.

## Recruiter evidence navigation

The homepage includes role and engagement guidance, an evidence navigation table, and a Writing card for the service-agent pattern library. These are pointers to dated source records, not a claim that all projects are complete or live. Current credential and simulation disclosures remain authoritative.

## Independent applications

- [platform/README.md](platform/README.md) — subscription platform source, with its own Worker configuration and application dependencies. Deployment and service provisioning are separate from the portfolio Worker.
- [trading/README.md](trading/README.md) — Python trading research and analysis lab, with supporting research in [trading/docs](trading/docs). Product and live trading status require separate evidence.
- [finance/README.md](finance/README.md) — standalone finance dashboard with sample data and CSV import. It is outside the portfolio static asset directory.

Adding these directories does not publish or configure their services. Historical test results in their documentation are not a current validation run.

## Study Prompt Builder

[public/study/index.html](public/study/index.html) provides the /study/ prompt builder. [learning-course-templates.md](learning-course-templates.md) is the source for seventeen templates; regenerate [public/study/templates.js](public/study/templates.js) with `python scripts/build-study-templates.py`. Behaviour lives in [public/study/app.js](public/study/app.js).

The current site-wide CSP already allows same-origin scripts for the widget, so the builder uses that same policy without a path override. After an authorised deployment, inspect both `/` and `/study/` response headers and verify the builder loads. Local source checks do not establish Cloudflare routing or live behaviour.

---

## Connect

Built by **Hemayet Hossain**, Sydney, Australia. The portfolio links self-directed projects, dated evidence and credential records. Project status is documented separately from planned scope.

[Portfolio](https://portfolio.hossainconsulting.com/?utm_source=github&utm_medium=readme&utm_campaign=portfolio) ·
[All links](https://portfolio.hossainconsulting.com/links) ·
[GitHub](https://github.com/hossainconsulting) ·
[LinkedIn](https://www.linkedin.com/company/hossain-consulting) ·
[Instagram](https://www.instagram.com/hossainconsulting/) ·
[Reddit (agency)](https://www.reddit.com/user/hossainconsulting/) ·
[Reddit (personal)](https://www.reddit.com/user/hemayetAI/)
