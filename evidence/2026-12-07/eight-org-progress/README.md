# Eight-org portfolio update

7 December 2026, Australia/Sydney. Hemayet explicitly authorized updating the portfolio with all eight orgs' verified progress and deploying it. Starting portfolio main: c8a8d1f52f57632cc76f66f44bc52dce2e6ac168.

Changes: seven fictional Salesforce project cards now have dated progress and open limitations; six stale Queued badges replaced with Pilot started, Baseline inspected or Provisioned. Added a separate Hossain Consulting internal practice card without exposing private Brain records, user details or org identifiers. Updated completion/Agentforce FAQ wording and preserved simulation disclosures. No org configuration changes or Salesforce deployments.

## Evidence reviewed

- SunRise: private salesforce-sunrise-solar PRs #97 and #98, merged 6 December; deployment/test report is historical, user-level approver access failure remains open. No synthetic person names or IDs republished.
- Meridian Field Services: merged PR #13, 6 December pilot Account evidence; remaining asset/booking/inspection untested.
- TradeLink: merged PR #11, 6 December Setup baseline.
- Meridian Appliance Care: merged PR #13, 7 December baseline.
- Coastline: merged PR #12, 7 December provisioning and inactive-stream recheck.
- Ironbark: merged PR #12, baseline through 7 December.
- Kurrajong: merged PR #11, 7 December baseline.
- Hossain Consulting: private Brain PR #272, merged 7 December baseline; public extract omits private source links and identifiers.

The current chat supplied the baseline evidence for the latter seven orgs; SunRise PR diffs were read from GitHub for the newer result. None of the eight is marked complete. Planned scenario descriptions remain separate from dated observed progress.

## Validation before release

- npm ci: exit 0 using Windows system CA trust; five existing high-severity dependency advisories remain unresolved. No dependency files changed.
- npm run check: exit 0; prompt comparison skipped because the private acquisition-system companion specification is absent. Runtime prompt was not changed.
- Wrangler deploy --dry-run: exit 0, 30 static assets read, bundle produced. Re-run after final content below.
- Local browser: all eight org headings and dated summaries present. Desktop new-card screenshot visually reviewed; mobile 390x844 reviewed, long heading/status/footer wrap within card. DOM measured scrollWidth 375 versus viewport 390, no horizontal page overflow.
- Reviewed changed public text for unsupported completion claims and private data. No raw screenshots or credentials committed.
- git diff --check: passed before commit.

Initial Wrangler whoami failed because saved OAuth had expired. Hemayet reports completing local Wrangler login; authenticated target and deployment still require verification. Release result and live checks will be recorded after execution. Chat, model, webhook and Salesforce functional behavior are outside this content-only release.
