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
- Pre-merge checks (`npm run check`, `git diff --check`, `wrangler deploy --dry-run --keep-vars`) and post-deploy verification (`wrangler deploy --keep-vars`, `wrangler deployments list`, `wrangler secret list`, live HTTP checks) recorded in follow-up update after deployment.

## Limitations / checks not run
- `scripts/check-prompt-sync.mjs` skips when the private acquisition-system spec is not present in the checkout.
- No Worker JavaScript logic or Cloudflare secret values were modified.
