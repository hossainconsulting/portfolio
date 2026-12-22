# Linux Automation Lab P04 portfolio update

Date/time and timezone: 2026-12-22 AEDT (Australia/Sydney)
Requirement or issue: Update `portfolio.hossainconsulting.com` after merging `hossainconsulting/linux-automation-lab` PR #4 (P04 / TKT-104) and deploy live to Cloudflare Workers with `--keep-vars`.
Environment/target: `hossainconsulting/portfolio` (`main` base commit `5b487a6`), Cloudflare Worker `portfolio` (`https://portfolio.hossainconsulting.com`).

## Starting state
- `hossainconsulting/linux-automation-lab` PR #4 (P04 / TKT-104) was merged into `main` (`a6b44b9`) after live verification on `node1`, `node2`, and `node3` (`ok=7 changed=5` dry-run & first apply, `ok=7 changed=0` idempotency rerun, `playbooks/p04-verify.yml` `ok=12 changed=0 failed=0` on all three nodes without Vault password, plus post-reboot P03 HAProxy check).
- Live Cloudflare Worker `portfolio` was serving version `11bf625b-ad0f-4cc5-8ed9-c77e469b623e` with secret `BREVO_API_KEY`.

## Changes made
- Updated `public/index.html` (home-lab FAQ, skills evidence table, `rhce-dev` card, Infrastructure tally, and `#linux-automation-lab` card) to report **P01 through P04 of 12 ticket-style projects** (`TKT-101`–`TKT-104`), including P04's verified users/groups/sudo/Vault work and the VirtualBox `--live` snapshot contention note.
- Updated `README.md` and `learning/ansible-linux/README.md` to match `public/index.html`.
- Retained explicit non-certification (RHCE EX294 not yet passed) and fictional-company (Northside Logistics) disclosures throughout.

## Validation procedure and results
- `npm run check`: passed (`src/index.js` and `public/widget.js` syntax checks exited 0; `prompt-sync` skipped without private `acquisition-system` spec).
- `git diff --check`: passed (exit 0).
- `wrangler deploy --dry-run --keep-vars` (`wrangler 4.176.0`, `NODE_OPTIONS=--use-system-ca`): passed (`109` static assets, `203.95 KiB` / `45.33 KiB` gzip).
- Merged [PR #59](https://github.com/hossainconsulting/portfolio/pull/59) into `main` (`f622e5b0ea6bfcf47e5154f03b44fb1a09b144a1`).

## Live production deployment verification (2026-12-22T01:57:05Z / 2026-12-22 12:57 AEDT)
- Deployed from clean `main` commit `f622e5b0ea6bfcf47e5154f03b44fb1a09b144a1` via `wrangler deploy --keep-vars` (uploaded 1 modified asset: `/index.html`, Worker startup `8 ms`).
- `wrangler deployments list --name portfolio`: confirmed 100% traffic on version `38e6482c-807d-47eb-bc7a-0edf88dc48de` (replacing `11bf625b-ad0f-4cc5-8ed9-c77e469b623e`).
- `wrangler secret list --name portfolio`: confirmed `BREVO_API_KEY` (`secret_text`) remained configured; no secret values were read or printed.
- Live HTTP checks against `https://portfolio.hossainconsulting.com/`:
  - `GET /`: HTTP `200` (`66,363` bytes); confirmed presence of `Linux Automation Lab`, `P01` through `P04, completed December 2026`, `4 of 12 ticket-style projects`, and `RHCE (EX294) not yet passed`, and absence of stale `3 of 12 ticket-style projects`.
  - `GET /funnel.js`: HTTP `200`.

## Limitations / checks not run
- `scripts/check-prompt-sync.mjs` skips when the private acquisition-system spec is not present in the checkout.
- No Worker JavaScript logic or Cloudflare secret values were modified.
