# Linux Automation Lab P03 portfolio update

Date/time and timezone: 2026-12-22 AEDT (Australia/Sydney)
Requirement or issue: Update `portfolio.hossainconsulting.com` after merging `hossainconsulting/linux-automation-lab` PR #3 (P03 / TKT-103) and deploy live to Cloudflare Workers with `--keep-vars`.
Environment/target: `hossainconsulting/portfolio` (`main` base commit `bd8b8f6`), Cloudflare Worker `portfolio` (`https://portfolio.hossainconsulting.com`).

## Starting state
- `hossainconsulting/linux-automation-lab` PR #3 (P03 / TKT-103) was merged into `main` (`959ab46`) after live verification on `node1`, `node2`, and `node3` (`changed=0` on rerun, `playbooks/p03-verify.yml` `failed=0`, 6 control-node probes balanced across `node2` and `node3`, `curl` alternating `node2 -> node3 -> node2 -> node3`, SELinux `enforcing`).
- Live Cloudflare Worker `portfolio` was serving version `4827e78c-cdab-4d7a-a69a-e436a6340142` with secret `BREVO_API_KEY`.

## Changes made
- Updated `public/index.html` (home-lab FAQ, skills evidence table, `rhce-dev` card, Infrastructure tally, and `#linux-automation-lab` card) to report **P01 through P03 of 12 ticket-style projects** (`TKT-101`–`TKT-103`), including P03's verified HAProxy + Apache details and the port-80 / `pidfile` / `inventory/group_vars/` troubleshooting note.
- Updated `README.md` and `learning/ansible-linux/README.md` to match `public/index.html`.
- Retained explicit non-certification (RHCE EX294 not yet passed) and fictional-company (Northside Logistics) disclosures throughout.

## Validation procedure and results
- Pre-merge checks (`npm run check`, `git diff --check`, `wrangler deploy --dry-run --keep-vars`) and post-deploy verification (`wrangler deploy --keep-vars`, `wrangler deployments list`, `wrangler secret list`, live HTTP checks) recorded below after execution.

## Limitations / checks not run
- `scripts/check-prompt-sync.mjs` skips when the private acquisition-system spec is not present in the checkout.
- No Worker JavaScript logic or Cloudflare secret values were modified.
