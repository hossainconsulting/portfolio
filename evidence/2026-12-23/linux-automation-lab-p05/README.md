# Linux Automation Lab P05 portfolio update

Date/time and timezone: 2026-12-23 22:24 UTC / 2026-12-24 09:24 AEDT
Requirement or issue: Update the Linux Automation Lab section in `hossainconsulting/portfolio` to match completed P01–P05 on `hossainconsulting/linux-automation-lab` `main` (`fa66d07`), including P05 / TKT-204. Do not merge the portfolio PR and do not deploy.
Environment/target: `hossainconsulting/portfolio`, branch `cursor/linux-automation-lab-p05-a3a3`, based on `origin/main` at `57820ac`. Local static preview at `http://127.0.0.1:8765/`. Headless Chrome 157.0.8103.50. Not a deployment to https://portfolio.hossainconsulting.com.

## Starting state
- Homepage FAQ, Linux and Ansible evidence row, `rhce-dev` card, Infrastructure tally, `#linux-automation-lab` card, `README.md`, and `learning/ansible-linux/README.md` still described P01 through P04 of 12 (`TKT-101`–`TKT-104`).
- Public lab `main` is `fa66d0749691446a8e4edfc9b3aea1ddf36141d0` (`Merge P05: service desk user lifecycle (TKT-204)`), committed 2026-12-23T22:20:56Z. Parent feature commit is `9396cff91e5f72019c698a73039f903bc8e54f74`. Simulated ticket `docs/tickets/TKT-204.md` is dated 2026-12-24.
- Lab README on `main` lists P01–P05 as complete. This portfolio change did not re-run the lab.

## Changes made
- Updated `public/index.html` (home-lab FAQ, skills evidence table, `rhce-dev` card, Infrastructure tally, and `#linux-automation-lab` card) to report **P01 through P05 of 12 ticket-style projects**. The card now includes P05 / TKT-204: onboarding `alice`, `bob`, and `chen` on `webservers` (`node2`, `node3`) in group `servicedesk`; playbooks `playbooks/p05-onboarding.yml` and `playbooks/p05-leaver.yml`; demo public keys in `playbooks/files/keys/` with no private keys in git; 90-day maximum password age; `visudo -cf`-validated `httpd`-only sudo; idempotent reruns (`changed=0`); and an audit-safe leaver play (`password_lock`, account expiry `Jan 02, 1970`, SSH key removed with `0` lines in `authorized_keys`, `/home/chen` kept). Docs named: `docs/runbooks/p05-user-lifecycle.md` and `docs/tickets/TKT-204.md`.
- Updated `README.md` and `learning/ansible-linux/README.md` to the same 5-of-12 status.
- Retained self-directed lab labelling, fictional Northside Logistics tickets, In progress status, and RHCE (EX294) not passed.

## Validation procedure and results
1. Read existing portfolio Linux Automation Lab copy, then GitHub `README.md`, `docs/tickets/TKT-204.md`, `docs/runbooks/p05-user-lifecycle.md`, `playbooks/` listing, and commits `fa66d07` and `9396cff` on `hossainconsulting/linux-automation-lab`.
2. `npm install` then `npm run check` from the repository root.
3. `git diff --check`.
4. README relative-link existence check.
5. `python3 -m http.server 8765 --bind 127.0.0.1 --directory public`, then headless Chrome at 1280×900 and 390×844, light colour scheme. Opened the home-lab FAQ, followed `#linux-automation-lab`, and inspected the evidence row, `rhce-dev` card, and P05 card text.

Observed result and exit status:
- Lab source read confirmed P01–P05 complete on `main`. TKT-204 records first-run onboarding `ok=5 changed=4`, rerun `ok=5 changed=0` on `node2` and `node3`; `chage -l alice` maximum 90; `sudo -l -U alice` limited to `systemctl restart httpd` and `systemctl status httpd`; leaver play first run `ok=3 changed=2`, rerun `ok=3 changed=0`; `passwd -S chen` `LK`; account expiry `Jan 02, 1970`; `authorized_keys` `0` lines. This was a source read, not a lab re-run.
- `npm run check` exited 0. JavaScript syntax checks ran. Output included `prompt-sync: skipped — no spec at /agent/repos/acquisition-system/agents/Agent_Inbound_CONCIERGE.md`.
- No frontend build step exists for this static site.
- `git diff --check` exited 0.
- README relative links resolved.
- Rendered card title "Linux Automation Lab", status "In progress", cert line "Self-directed lab project · RHEL 9 · ansible-core 2.14 · RHCE (EX294) not yet passed", P05 write-up, footer "5 of 12 ticket-style projects". Page text contained `P05, completed December 2026`, `TKT-204`, and `RHCE (EX294) not yet passed`, and did not contain stale `4 of 12 ticket-style projects` or `P01 through P04 of 12`. FAQ, evidence row, and `rhce-dev` card showed P01 through P05. FAQ link click set hash `#linux-automation-lab` and brought the card into view at both widths. Card `scrollWidth` was not greater than `clientWidth` (desktop 558 of 558; mobile 336 of 336). Document overflow was false at both widths (`1265`/`1265` desktop, `390`/`390` mobile). Evidence table region had no horizontal overflow.

Supporting files: `desktop-card-top.png`, `desktop-p05.png`, `desktop-faq.png`, `desktop-evidence.png`, `desktop-rhce.png`, `mobile-card-top.png`, `mobile-p05.png`, `mobile-faq.png`, `mobile-evidence.png`, `mobile-rhce.png`.

## Limitations / checks not run
- No Wrangler deploy and no merge. Live https://portfolio.hossainconsulting.com is unchanged until a separate authorised review and deploy.
- Python's static server does not apply `public/_headers` or Worker routing.
- `prompt-sync` was skipped because the private acquisition-system spec is not on this machine.
- P05 playbooks were not executed here. Idempotency, `chage`, sudo, and leaver results are the published lab record.
- Dark mode was not screenshotted. No CSS changed.
- The GitHub repository link was present in the rendered card; the browser did not complete a click-through onto GitHub.

Related issue/PR: https://github.com/hossainconsulting/portfolio/pull/62 — not merged. Commit `5af97e8eb78a50df3dd03b3c3c2d63d3d576f097` on `cursor/linux-automation-lab-p05-a3a3`.
