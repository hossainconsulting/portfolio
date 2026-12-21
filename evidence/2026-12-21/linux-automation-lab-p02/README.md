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
- `npm run check`: passed (`src/index.js` and `public/widget.js` syntax checks exited 0; `prompt-sync` skipped because the private `acquisition-system` spec is not present in this checkout).
- `git diff --check`: passed (exit 0).
- `wrangler deploy --dry-run --keep-vars` (`wrangler 4.176.0` with `NODE_OPTIONS=--use-system-ca`): passed (`109` static assets, `203.95 KiB` / `45.33 KiB` gzip).
- Merged [PR #55](https://github.com/hossainconsulting/portfolio/pull/55) into `main` (`2956e432d7b83daae14611a6fe0e89c9ddadd2ff`).

## Live production deployment verification (2026-12-21T12:51:49Z)
- Deployed from clean `main` commit `2956e432d7b83daae14611a6fe0e89c9ddadd2ff` via `wrangler deploy --keep-vars` (uploaded 1 modified asset: `/index.html`, Worker startup `3 ms`).
- `wrangler deployments list --name portfolio`: confirmed 100% traffic on version `4827e78c-cdab-4d7a-a69a-e436a6340142` (replacing `7e02ff72-6947-4401-8f92-1d2473ed4007`).
- `wrangler secret list --name portfolio`: confirmed `BREVO_API_KEY` (`secret_text`) remained configured; no secret values were read or printed.
- Live HTTP checks against `https://portfolio.hossainconsulting.com/`:
  - `GET /`: HTTP `200` (`63,253` bytes); confirmed presence of `Linux Automation Lab`, `P01, completed December 2026`, `P02, completed December 2026`, `2 of 12 ticket-style projects`, and `RHCE (EX294) not yet passed`, and absence of stale `1 of 12 ticket-style projects` and `Ansible with Linux`.
  - `GET /funnel.js`: HTTP `200`.

## Limitations / checks not run
- `scripts/check-prompt-sync.mjs` skips when the private acquisition-system spec is not present in the checkout.
- No Worker JavaScript logic or Cloudflare secret values were modified.
