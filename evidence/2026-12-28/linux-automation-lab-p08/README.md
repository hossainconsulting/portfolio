# Linux Automation Lab P08 portfolio update

Date/time and timezone: 2026-12-28 21:35 UTC / 2026-12-29 08:35 AEDT
Requirement or issue: Update the Linux Automation Lab section in `hossainconsulting/portfolio` to match completed P01–P08 on `hossainconsulting/linux-automation-lab` `main` (`f93f3a1`), including P08 / TKT-288. Do not merge the portfolio PR and do not deploy.
Environment/target: `hossainconsulting/portfolio`, branch `cursor/linux-automation-lab-p08-3bea`, based on `origin/main` at `b406aef`. Local static preview at `http://127.0.0.1:8765/`. Headless Chrome 157.0.8103.50. Not a deployment to https://portfolio.hossainconsulting.com.

## Starting state
- Homepage FAQ, Linux and Ansible evidence row, `rhce-dev` card, Infrastructure tally, `#linux-automation-lab` card, `README.md`, and `learning/ansible-linux/README.md` still described P01 through P07 of 12 (`TKT-101`–`TKT-104`, `TKT-204`, `TKT-231` and `TKT-262`).
- Public lab `main` is `f93f3a16c9481dd4f6592b95c03323788e4c8241` (`Merge P08 systemd timers, self-healing httpd, and persistent logs (TKT-288)`), committed 2026-12-28T21:29:46Z. Parent feature commit is `06b58ac7d3db06b93447f304f66f0658c6364f72`. Simulated ticket `docs/tickets/TKT-288.md` is dated 2026-12-29.
- Lab README on `main` lists P01–P08 as complete. This portfolio change did not re-run the lab.

## Changes made
- Updated `public/index.html` (home-lab FAQ, skills evidence table, `rhce-dev` card, Infrastructure tally, and `#linux-automation-lab` card) to report **P01 through P08 of 12 ticket-style projects**. The card now includes P08 / TKT-288: automation across `webservers` (`node2` and `node3`) via `playbooks/p08-systemd.yml` (`ok=10 changed=0` on rerun); `export-cleanup.service` (`find /var/tmp/exports -type f -mtime +7 -delete`) and `export-cleanup.timer` (`OnCalendar=*-*-* 02:00:00`, `Persistent=true`); live cleanup of a 10-day-old file while preserving a new file; systemd drop-in `/etc/systemd/system/httpd.service.d/restart.conf` (`Restart=on-failure`, `RestartSec=5`) with handler-gated `daemon_reload`; `pkill -9 httpd` restart within 5 seconds on both nodes; persistent `/var/log/journal` (`root:systemd-journal`, mode `2755`) and `journalctl --list-boots` after reboot; daily `06:00` `disk-report` cron job; documented `journalctl` triage, `Restart=on-failure` vs `Restart=always`, and systemd timer vs cron tradeoffs. Docs named: `docs/runbooks/p08-systemd-timers-and-logs.md` and `docs/tickets/TKT-288.md`.
- Inserted `<wbr>` break opportunities in the long drop-in path so the P08 write-up does not overflow the card at 390px.
- Updated `README.md` and `learning/ansible-linux/README.md` to the same 8-of-12 status and lab `main` `f93f3a1`.
- Retained self-directed lab labelling, fictional Northside Logistics tickets, In progress status, and RHCE (EX294) not passed.
- Left dated historical evidence, including `evidence/2026-12-28/linux-automation-lab-p07/`, unchanged.

## Validation procedure and results
1. Read existing portfolio Linux Automation Lab copy, then GitHub `README.md`, `docs/tickets/TKT-288.md`, `docs/runbooks/p08-systemd-timers-and-logs.md`, `playbooks/p08-systemd.yml`, and commits `f93f3a1` and `06b58ac` on `hossainconsulting/linux-automation-lab`. Confirmed lab `main` head is `f93f3a1`.
2. `npm install` then `npm run check` from the repository root.
3. `npm run build` from the repository root.
4. `git diff --check`.
5. README relative-link existence check.
6. HTMLParser tag-balance check of `public/index.html` and `public/links.html`.
7. `curl` of the three public lab artifact URLs named in the task.
8. `python3 -m http.server 8765 --bind 127.0.0.1 --directory public`, then headless Chrome at 1280×900 and 390×844, light colour scheme. Opened the home-lab FAQ, followed `#linux-automation-lab`, and inspected the evidence row, `rhce-dev` card, and P08 card text.
9. Separate local browser walkthrough of the same FAQ, card, evidence row, and `rhce-dev` card at desktop and mobile widths.

Observed result and exit status:
- Lab source read confirmed P01–P08 complete on `main`. TKT-288 records playbook rerun `ok=10 changed=0 failed=0` on `node2` and `node3`; cleanup of a 10-day-old `old.txt` while preserving `new.txt`; `httpd` restart within 5 seconds after `pkill -9`; persistent journal boots after `ansible webservers -b -m reboot`; and the `disk-report` cron job. This was a source read, not a lab re-run.
- `npm run check` exited 0. JavaScript syntax checks ran. Output included `prompt-sync: skipped — no spec at /agent/repos/acquisition-system/agents/Agent_Inbound_CONCIERGE.md`.
- `npm run build` exited 1 with `Missing script: "build"`. `package.json` has no frontend build script. The site is static HTML/CSS.
- `git diff --check` exited 0.
- README relative links resolved.
- HTMLParser reported no unclosed or mismatched tags in `public/index.html` or `public/links.html`.
- The three lab artifact URLs returned HTTP 200.
- First mobile walkthrough found document `scrollWidth` 493 against `clientWidth` 390, caused by the unbreakable drop-in path. After `<wbr>` insertion, rendered card title "Linux Automation Lab", status "In progress", cert line "Self-directed lab project · RHEL 9 · ansible-core 2.14 · RHCE (EX294) not yet passed", P08 write-up, footer "8 of 12 ticket-style projects". Page text contained `P08, completed December 2026`, `TKT-288`, and `RHCE (EX294) not yet passed`, and did not contain stale `7 of 12 ticket-style projects` or `P01 through P07 of 12`. FAQ, evidence row, and `rhce-dev` card showed P01 through P08. FAQ link click set hash `#linux-automation-lab` and brought the card into view at both widths. Card `scrollWidth` was not greater than `clientWidth` (desktop 558 of 558; mobile 336 of 336). Document overflow was false at both widths (`1280`/`1280` desktop, `390`/`390` mobile). Evidence table region had no horizontal overflow (`560`/`560` desktop, `338`/`338` mobile). No card `code` element extended past the card edge.

Supporting files: `desktop-card-top.png`, `desktop-p08.png`, `desktop-faq.png`, `desktop-evidence.png`, `desktop-rhce.png`, `mobile-card-top.png`, `mobile-p08.png`, `mobile-faq.png`, `mobile-evidence.png`, `mobile-rhce.png`, `layout-check.json`.

## Limitations / checks not run
- No Wrangler deploy and no merge. Live https://portfolio.hossainconsulting.com is unchanged until a separate authorised review and deploy.
- Python's static server does not apply `public/_headers` or Worker routing.
- `prompt-sync` was skipped because the private acquisition-system spec is not on this machine.
- P08 playbooks were not executed here. Timer cleanup, `httpd` restart, persistent journal, and idempotency results are the published lab record.
- Dark mode was not screenshotted. Homepage CSS was not changed.
- The GitHub repository link was present in the rendered card; the browser did not complete a click-through onto GitHub.
- The repository has no GitHub Actions workflows. No CI checks were reported for this branch.
- `npm audit` reported 6 vulnerabilities in installed packages (1 moderate, 5 high). Those packages were not changed for this task.
- The first mobile walkthrough recorded a 404 console error; `/favicon.ico` is absent on the Python preview server. That 404 is unrelated to the P08 copy.

Related issue/PR: https://github.com/hossainconsulting/portfolio/pull/68 — not merged. Commit `68b20e95325d26da9a182d2f56f3ceaf4f3dfd66` on `cursor/linux-automation-lab-p08-3bea`.
