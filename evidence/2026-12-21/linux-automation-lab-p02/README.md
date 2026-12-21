# Linux Automation Lab P02 portfolio update

Date/time and timezone: 2026-12-21 AEDT (Australia/Sydney)
Requirement or issue: Update `portfolio.hossainconsulting.com` after merging `hossainconsulting/linux-automation-lab` PR #2 (P02 / TKT-102) and `hossainconsulting/portfolio` PR #53 (P01 card), then deploy live with `--keep-vars`.
Environment/target: `hossainconsulting/portfolio` (`main` base commit `50fbc97`), Cloudflare Worker `portfolio` (`https://portfolio.hossainconsulting.com`).

## Starting state
- `hossainconsulting/linux-automation-lab` PR #2 (P02 / TKT-102) was merged into `main` (`69015cb`) after live verification on `node1`, `node2`, and `node3` (`changed=5` first apply, `changed=0` idempotency rerun, `playbooks/p02-verify.yml` `ok=6 failed=0`, post-hardening `ansible prod -m ping` `pong`).
- `hossainconsulting/portfolio` PR #53 was merged into `main` (`50fbc97`), replacing the old planned Ansible card with Linux Automation Lab (P01 of 12).
- Live Cloudflare Worker `portfolio` was serving version `7e02ff72-6947-4401-8f92-1d2473ed4007` with secret `BREVO_API_KEY`.

## Changes made
- Updated `public/index.html` (home-lab FAQ, skills evidence table, `rhce-dev` card, Infrastructure tally, and `#linux-automation-lab` card) to report **P01 and P02 of 12 ticket-style projects** (`TKT-101` and `TKT-102`), including P02's verified run details and the linked-clone RHSM HTTP 403 troubleshooting note.
- Updated `README.md` and `learning/ansible-linux/README.md` so repository disclosures match `public/index.html`.
- Retained explicit non-certification (RHCE EX294 not yet passed) and fictional-company (Northside Logistics) disclosures throughout.

## Validation procedure and results
- `npm run check` and `git diff --check`: run before opening PR (recorded in PR #55 and post-deploy update).
- `npx wrangler deploy --dry-run --keep-vars`: verified bundle compilation before live deployment.
- Live deployment verification (`wrangler deploy --keep-vars`, `wrangler deployments list`, `wrangler secret list`, and live HTTP check against `https://portfolio.hossainconsulting.com`) will be recorded immediately after authorized merge and deploy.

## Limitations / checks not run
- `scripts/check-prompt-sync.mjs` skips when the private acquisition-system spec is not present in the checkout.
- No Worker JavaScript logic or Cloudflare secret values were modified.
