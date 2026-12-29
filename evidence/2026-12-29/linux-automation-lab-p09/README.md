# Linux Automation Lab P09 portfolio update

Date/time and timezone: 2026-12-29 08:22 UTC / 2026-12-29 19:22 AEDT
Requirement or issue: Update the Linux Automation Lab section in `hossainconsulting/portfolio` to match completed P01–P09 on `hossainconsulting/linux-automation-lab` `main` (`7bffb43`), including P09 / CHG-0009. Do not merge the portfolio PR and do not deploy.
Environment/target: `hossainconsulting/portfolio`, branch `cursor/linux-automation-lab-p09-4e6c`, based on `origin/main` at `0aac828`. Local static preview at `http://127.0.0.1:8765/`. Headless Chrome 157.0.8103.50. Not a deployment to https://portfolio.hossainconsulting.com.

## Starting state
- Homepage FAQ, Linux and Ansible evidence row, `rhce-dev` card, Infrastructure tally, `#linux-automation-lab` card, `README.md`, and `learning/ansible-linux/README.md` still described P01 through P08 of 12 (`TKT-101`–`TKT-104`, `TKT-204`, `TKT-231`, `TKT-262` and `TKT-288`).
- Public lab `main` is `7bffb4306e7af3912239dbfc5883269bfdd6c44c` (`Add P09 patch window, /etc backups, and health report (CHG-0009)`), committed 2026-12-29T08:17:42Z. Parent commit is `f93f3a16c9481dd4f6592b95c03323788e4c8241`. Simulated change record `docs/changes/CHG-0009.md` is dated 2026-12-29.
- Lab README on `main` lists P01–P09 as complete. This portfolio change did not re-run the lab.

## Changes made
- Updated `public/index.html` (home-lab FAQ, skills evidence table, `rhce-dev` card, Infrastructure tally, and `#linux-automation-lab` card) to report **P01 through P09 of 12 ticket-style projects**. The card now includes P09 / CHG-0009: a scheduled change written up as a change record rather than an incident ticket; pre-change report `playbooks/p09-patch-report.yml` listing 654 / 644 / 654 pending security advisory lines on `node1` / `node2` / `node3`; offline VirtualBox snapshots `pre-chg-0009` on all three nodes after a hung `--live` snapshot attempt was cancelled; serial security-only patching with `playbooks/p09-patch-apply.yml` (`serial: 1`, `max_fail_percentage: 0`), `needs-restarting -r` reboot-when-required, and `sshd` / `firewalld` post-checks; recap `ok=7 changed=3 failed=0` on all three nodes, each node rebooted, 0 pending advisories afterwards; kernel `5.14.0-741.38.1.el9_9` (previously `5.14.0-687.53.1.el9_8`); HAProxy kept serving from `node2` and `node3`; rollback rehearsed on `node2` (`post-chg-0009` saved, `pre-chg-0009` restored with old kernel, 644 advisories, no backup, web tier still serving, then rolled forward to `post-chg-0009`); `playbooks/p09-ops.yml` deployed `etc-backup.sh` (nightly `01:30` cron, 14-day retention, 5.6M archive per node) and `health.sh` (disk, memory, failed units, load), with health output fetched to the control node and `failed_units=0` on all nodes. Change record named: `docs/changes/CHG-0009.md`.
- Updated `README.md` and `learning/ansible-linux/README.md` to the same 9-of-12 status and lab `main` `7bffb43`.
- Retained self-directed lab labelling, fictional Northside Logistics tickets and change record, In progress status, and RHCE (EX294) not passed.
- Left dated historical evidence, including `evidence/2026-12-28/linux-automation-lab-p08/`, unchanged.

## Validation procedure and results
1. Read existing portfolio Linux Automation Lab copy, then GitHub `README.md`, `docs/changes/CHG-0009.md`, `playbooks/p09-patch-report.yml`, `playbooks/p09-patch-apply.yml`, `playbooks/p09-ops.yml`, `playbooks/files/etc-backup.sh`, `playbooks/files/health.sh`, and commit `7bffb43` on `hossainconsulting/linux-automation-lab`. Confirmed lab `main` head is `7bffb43`.
2. `npm install` then `npm run check` from the repository root.
3. `npm run build` from the repository root.
4. `git diff --check`.
5. README relative-link existence check.
6. HTMLParser tag-balance check of `public/index.html` and `public/links.html`.
7. `curl` of the public lab artifact URLs named in the task, plus `playbooks/p09-patch-report.yml`.
8. `python3 -m http.server 8765 --bind 127.0.0.1 --directory public`, then headless Chrome at 1280×900 and 390×844, light colour scheme. Opened the home-lab FAQ, followed `#linux-automation-lab`, and inspected the evidence row, `rhce-dev` card, and P09 card text.
9. Separate local browser walkthrough of the same FAQ, card, evidence row, and `rhce-dev` card at desktop and mobile widths.

Observed result and exit status:
- Lab source read confirmed P01–P09 complete on `main`. CHG-0009 records pre-change advisory lines 654 / 644 / 654; offline `pre-chg-0009` snapshots after a cancelled `--live` attempt; serial patch recap `ok=7 changed=3 failed=0` on all three nodes; 0 pending advisories afterwards; kernel `5.14.0-741.38.1.el9_9`; HAProxy still serving; rehearsed `node2` rollback and roll-forward; nightly `01:30` `/etc` backup with 14-day retention and a 5.6M archive; and `failed_units=0`. This was a source read, not a lab re-run.
- `npm run check` exited 0. JavaScript syntax checks ran. Output included `prompt-sync: skipped — no spec at /agent/repos/acquisition-system/agents/Agent_Inbound_CONCIERGE.md`.
- `npm run build` exited 1 with `Missing script: "build"`. `package.json` has no frontend build script. The site is static HTML/CSS.
- `git diff --check` exited 0.
- README relative links resolved.
- HTMLParser reported no unclosed or mismatched tags in `public/index.html` or `public/links.html`.
- The lab artifact URLs returned HTTP 200.
- Rendered card title "Linux Automation Lab", status "In progress", cert line "Self-directed lab project · RHEL 9 · ansible-core 2.14 · RHCE (EX294) not yet passed", P09 write-up, footer "9 of 12 ticket-style projects". Page text contained `P09, completed December 2026`, `CHG-0009`, and `RHCE (EX294) not yet passed`, and did not contain stale `8 of 12 ticket-style projects` or `P01 through P08 of 12`. FAQ, evidence row, and `rhce-dev` card showed P01 through P09. FAQ link click set hash `#linux-automation-lab` and brought the card into view at both widths. Card `scrollWidth` was not greater than `clientWidth` (desktop 558 of 558; mobile 336 of 336). Document overflow was false at both widths (`1280`/`1280` desktop, `390`/`390` mobile). Evidence table region had no horizontal overflow (`560`/`560` desktop, `338`/`338` mobile). No card `code` element extended past the card edge.

Supporting files: `desktop-card-top.png`, `desktop-p09.png`, `desktop-faq.png`, `desktop-evidence.png`, `desktop-rhce.png`, `mobile-card-top.png`, `mobile-p09.png`, `mobile-faq.png`, `mobile-evidence.png`, `mobile-rhce.png`, `layout-check.json`.

## Limitations / checks not run
- No Wrangler deploy and no merge. Live https://portfolio.hossainconsulting.com is unchanged until a separate authorised review and deploy.
- Python's static server does not apply `public/_headers` or Worker routing. `/links` returned 404 on that preview; `/links.html` loaded. That routing difference is unrelated to the P09 copy.
- `prompt-sync` was skipped because the private acquisition-system spec is not on this machine.
- P09 playbooks were not executed here. Patch, snapshot, rollback, backup, and health results are the published lab record.
- Dark mode was not screenshotted. Homepage CSS was not changed.
- The GitHub repository link was present in the rendered card; the browser did not complete a click-through onto GitHub.
- The repository has no GitHub Actions workflows. No CI checks were reported for this branch.
- `npm audit` reported 6 vulnerabilities in installed packages (1 moderate, 5 high). Those packages were not changed for this task.
- A pre-existing mobile "Planned FDE learning map" table can scroll inside its wrapper. The page, lab card, and Linux evidence table did not overflow. That table was not changed for this task.

Related issue/PR: https://github.com/hossainconsulting/portfolio/pull/69 — not merged. Commit `9ae54d2dd39ad0ccfd3669b5da772d697bddac2b` on `cursor/linux-automation-lab-p09-4e6c`.
