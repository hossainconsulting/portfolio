# Linux Automation Lab P10 portfolio update

Date/time and timezone: 2026-12-29 11:35 UTC / 2026-12-29 22:35 AEDT
Requirement or issue: Update the Linux Automation Lab section in `hossainconsulting/portfolio` to match completed P01–P10 on `hossainconsulting/linux-automation-lab` `main` (`ab1e095`), including P10 / INC-0001 to INC-0003. Do not merge the portfolio PR and do not deploy.
Environment/target: `hossainconsulting/portfolio`, branch `cursor/linux-automation-lab-p10-3c37`, based on `origin/main` at `f3ee36f`. Local static preview at `http://127.0.0.1:8765/`. Headless Chrome / Playwright Chromium 161.0.8219.4. Not a deployment to https://portfolio.hossainconsulting.com.

## Starting state
- Homepage FAQ, Linux and Ansible evidence row, `rhce-dev` card, Infrastructure tally, `#linux-automation-lab` card, `README.md`, and `learning/ansible-linux/README.md` still described P01 through P09 of 12 (`TKT-101`–`TKT-104`, `TKT-204`, `TKT-231`, `TKT-262` and `TKT-288`, and `CHG-0009`).
- Public lab `main` is `ab1e095a3222f3503a929265d81e713ca98044a5` (`Merge P10 on-call incident drills and postmortems`), committed 2026-12-29T11:27:10Z. Content commit is `73260e4a8cccb0f7484683dea24dbf9b2ec4db3f`. Parent of the merge is `7bffb4306e7af3912239dbfc5883269bfdd6c44c`.
- Lab README on `main` lists P01–P10 as complete. This portfolio change did not re-run the lab.

## Changes made
- Updated `public/index.html` (home-lab FAQ, skills evidence table, `rhce-dev` card, Infrastructure tally, and `#linux-automation-lab` card) to report **P01 through P10 of 12 ticket-style projects**. The card now includes P10 / INC-0001 to INC-0003: a hidden chaos playbook kept outside the repository introduced a random unannounced fault to both web servers (`node2` and `node3`) behind HAProxy on `node1`; each incident followed a fixed first-five-minutes triage order (impact, service, logs, firewall, SELinux, `httpd -t`, HAProxy view); timed stakeholder updates were logged; RESOLVED was declared only after HTTP 200 through the load balancer for 30 seconds; VirtualBox `pre-incident` snapshots reset the web servers between drills. INC-0001: invalid Apache config `zz-broken.conf` (`AH00526 Invalid command`) on both web servers, HAProxy had no backends, file moved aside, `httpd -t` `Syntax OK`, restored in about 1h 38m, with an early RESOLVED while the LB still returned 503 and a later correction plus the 30-second LB check rule. INC-0002: the same config fault restored in about 12 minutes; postmortem treats the repeat as evidence that INC-0001 prevention actions were still open; quoting bug in the runbook closing-check loop found and fixed. INC-0003: `httpd` cleanly stopped and disabled on both web servers (LB 503, backends refused connections); logs showed a clean stop, so the P08 `Restart=on-failure` drop-in correctly did not restart it; restored with `systemctl enable --now httpd` in about 9 minutes. Prevention actions named: `httpd -t` before restart, `serial: 1` plus health check, RESOLVED only after the user-facing LB check, scheduled `--check --diff` drift check, and change records for maintenance on `webservers`. Docs named: `docs/runbooks/triage-first-five-minutes.md`, `docs/postmortems/INC-0001.md`, `docs/postmortems/INC-0002.md`, `docs/postmortems/INC-0003.md`, and `docs/incidents/`.
- Updated `README.md` and `learning/ansible-linux/README.md` to the same 10-of-12 status and lab `main` `ab1e095`.
- Retained self-directed lab labelling, fictional Northside Logistics tickets, change record and incidents, In progress status, and RHCE (EX294) not passed.
- Left dated historical evidence, including `evidence/2026-12-29/linux-automation-lab-p09/`, unchanged.

## Validation procedure and results
1. Read existing portfolio Linux Automation Lab copy, then GitHub `README.md`, `docs/runbooks/triage-first-five-minutes.md`, `docs/postmortems/INC-0001.md`, `docs/postmortems/INC-0002.md`, `docs/postmortems/INC-0003.md`, `docs/incidents/INC-0001-updates.md`, `docs/incidents/INC-0002-updates.md`, `docs/incidents/INC-0003-updates.md`, and commits `ab1e095` and `73260e4` on `hossainconsulting/linux-automation-lab`. Confirmed lab `main` head is `ab1e095`.
2. `npm install` then `npm run check` from the repository root.
3. `npm run build` from the repository root.
4. `git diff --check`.
5. README relative-link existence check.
6. HTMLParser tag-balance check of `public/index.html` and `public/links.html`.
7. `curl` of the public lab artifact URLs named in the task.
8. `python3 -m http.server 8765 --bind 127.0.0.1 --directory public`, then Playwright Chromium at 1280×900 and 390×844, light colour scheme. Opened the home-lab FAQ, followed `#linux-automation-lab`, and inspected the evidence row, `rhce-dev` card, and P10 card text.
9. Separate local browser walkthrough of the same FAQ, card, evidence row, and `rhce-dev` card at desktop and mobile widths.

Observed result and exit status:
- Lab source read confirmed P01–P10 complete on `main`. INC-0001 records invalid Apache config, about 1h 38m to restore, and an early RESOLVED while the LB still returned 503. INC-0002 records the same config fault restored in about 12 minutes and a quoting fix in the closing-check loop. INC-0003 records `httpd` stopped and disabled, a clean stop rather than a crash, `systemctl enable --now httpd`, and about 9 minutes to restore. This was a source read, not a lab re-run.
- The public lab tree on `main` does not contain a chaos playbook file or a `pre-incident` snapshot record. The lab README describes a hidden chaos playbook. The `pre-incident` snapshot reset is recorded from the task facts supplied for this update, not from a file in the public lab tree.
- `npm run check` exited 0. JavaScript syntax checks ran. Output included `prompt-sync: skipped — no spec at /agent/repos/acquisition-system/agents/Agent_Inbound_CONCIERGE.md`.
- `npm run build` exited 1 with `Missing script: "build"`. `package.json` has no frontend build script. The site is static HTML/CSS.
- `git diff --check` exited 0.
- README relative links resolved.
- HTMLParser reported no unclosed or mismatched tags in `public/index.html` or `public/links.html`.
- The lab artifact URLs returned HTTP 200.
- Rendered card title "Linux Automation Lab", status "In progress", cert line "Self-directed lab project · RHEL 9 · ansible-core 2.14 · RHCE (EX294) not yet passed", P10 write-up, footer "10 of 12 ticket-style projects". Page text contained `P10, completed December 2026`, `INC-0001`, `INC-0003`, and `RHCE (EX294) not yet passed`, and did not contain stale `9 of 12 ticket-style projects` or `P01 through P09 of 12`. FAQ, evidence row, and `rhce-dev` card showed P01 through P10. FAQ link click set hash `#linux-automation-lab` and brought the card into view at both widths. Card `scrollWidth` was not greater than `clientWidth` (desktop 558 of 558; mobile 336 of 336). Document overflow was false at both widths (`1280`/`1280` desktop, `390`/`390` mobile). Evidence table region had no horizontal overflow (`560`/`560` desktop, `338`/`338` mobile). No card `code` element extended past the card edge.

Supporting files: `desktop-card-top.png`, `desktop-p10.png`, `desktop-faq.png`, `desktop-evidence.png`, `desktop-rhce.png`, `mobile-card-top.png`, `mobile-p10.png`, `mobile-faq.png`, `mobile-evidence.png`, `mobile-rhce.png`, `layout-check.json`.

## Limitations / checks not run
- No Wrangler deploy and no merge. Live https://portfolio.hossainconsulting.com is unchanged until a separate authorised review and deploy.
- Python's static server does not apply `public/_headers` or Worker routing. `/links` was not rechecked on that preview. That routing difference is unrelated to the P10 copy.
- `prompt-sync` was skipped because the private acquisition-system spec is not on this machine.
- P10 incident drills were not executed here. Restore times, triage results, and postmortem lessons are the published lab record.
- Dark mode was not screenshotted. Homepage CSS was not changed.
- The GitHub repository link was present in the rendered card; the browser did not complete a click-through onto GitHub.
- The repository has no GitHub Actions workflows. No CI checks were reported for this branch at the time of this note.
- `npm audit` reported 6 vulnerabilities in installed packages (1 moderate, 5 high). Those packages were not changed for this task.
- A pre-existing mobile "Planned FDE learning map" table can scroll inside its wrapper. The page, lab card, and Linux evidence table did not overflow. That table was not changed for this task.

Related issue/PR: https://github.com/hossainconsulting/portfolio/pull/70 — not merged. Commit `0df20d8d1a96b91ca03045acd038a906eb456031` on `cursor/linux-automation-lab-p10-3c37`.
