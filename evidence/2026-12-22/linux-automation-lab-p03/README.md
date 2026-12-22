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
- `npm run check`: passed (`src/index.js` and `public/widget.js` syntax checks exited 0; `prompt-sync` skipped without private `acquisition-system` spec).
- `git diff --check`: passed (exit 0).
- `wrangler deploy --dry-run --keep-vars` (`wrangler 4.176.0`, `NODE_OPTIONS=--use-system-ca`): passed (`109` static assets, `203.95 KiB` / `45.33 KiB` gzip).
- Merged [PR #57](https://github.com/hossainconsulting/portfolio/pull/57) into `main` (`b3d6e9601940ea7a9b1003bb3200444d4e26f5b4`).

## Live production deployment verification (2026-12-21T23:18:52Z / 2026-12-22 10:18 AEDT)
- Deployed from clean `main` commit `b3d6e9601940ea7a9b1003bb3200444d4e26f5b4` via `wrangler deploy --keep-vars` (uploaded 1 modified asset: `/index.html`, Worker startup `8 ms`).
- `wrangler deployments list --name portfolio`: confirmed 100% traffic on version `11bf625b-ad0f-4cc5-8ed9-c77e469b623e` (replacing `4827e78c-cdab-4d7a-a69a-e436a6340142`).
- `wrangler secret list --name portfolio`: confirmed `BREVO_API_KEY` (`secret_text`) remained configured; no secret values were read or printed.
- Live HTTP checks against `https://portfolio.hossainconsulting.com/`:
  - `GET /`: HTTP `200` (`64,862` bytes); confirmed presence of `Linux Automation Lab`, `P01, completed December 2026`, `P02, completed December 2026`, `P03, completed December 2026`, `3 of 12 ticket-style projects`, and `RHCE (EX294) not yet passed`, and absence of stale `2 of 12 ticket-style projects`.
  - `GET /funnel.js`: HTTP `200`.

## Limitations / checks not run
- `scripts/check-prompt-sync.mjs` skips when the private acquisition-system spec is not present in the checkout.
- No Worker JavaScript logic or Cloudflare secret values were modified.
