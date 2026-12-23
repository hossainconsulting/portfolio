# Linux Automation Lab P06 portfolio update

Date/time and timezone: 2026-12-23 23:04 UTC / 2026-12-24 10:04 AEDT
Requirement or issue: Update the Linux Automation Lab section in `hossainconsulting/portfolio` to match completed P01–P06 on `hossainconsulting/linux-automation-lab` `main` (`7a3d632`), including P06 / TKT-231. Do not merge the portfolio PR and do not deploy.
Environment/target: `hossainconsulting/portfolio`, branch `cursor/linux-automation-lab-p06-f5b4`, based on `origin/main` at `84802b6`. Local static preview at `http://127.0.0.1:8765/`. Headless Chrome 157.0.8103.50. Not a deployment to https://portfolio.hossainconsulting.com.

## Starting state
- Homepage FAQ, Linux and Ansible evidence row, `rhce-dev` card, Infrastructure tally, `#linux-automation-lab` card, `README.md`, and `learning/ansible-linux/README.md` still described P01 through P05 of 12 (`TKT-101`–`TKT-104` and `TKT-204`).
- Public lab `main` is `7a3d632f4de9cf99255bb1ee6bac29a87118e4ab` (`Merge P06: LVM exports volume and live extend (TKT-231)`), committed 2026-12-23T23:01:14Z (2026-12-24 AEDT). Parent feature commit is `c7fab3212e6b1efba7ff1dfb750ae6fd7d2d75ec`. Simulated ticket `docs/tickets/TKT-231.md` is dated 2026-12-24.
- Lab README on `main` lists P01–P06 as complete. This portfolio change did not re-run the lab.

## Changes made
- Updated `public/index.html` (home-lab FAQ, skills evidence table, `rhce-dev` card, Infrastructure tally, and `#linux-automation-lab` card) to report **P01 through P06 of 12 ticket-style projects**. The card now includes P06 / TKT-231: 5 GB virtual disk (`/dev/sdb`) on `webservers` (`node2`, `node3`); `vg_data/lv_exports` (XFS, `/data/exports`, persistent in `/etc/fstab`); manual provision and `lvextend -r -L +1G` on `node2`; declarative `playbooks/p06-storage.yml` on `node3` using `collections/requirements.yml` (`community.general >=8.0.0,<9.0.0`), `community.general` `lvg` / `lvol` with `resizefs: true` / `filesystem`, `ansible.posix.mount`, and a missing-disk `assert` guard on `sdb`; live grow from `2.0G` to `3.0G` with zero downtime; `node3` rerun `ok=7 changed=0` at both `2g` and `3g`; both nodes rebooted with `ansible webservers -b -m reboot` and remounted `/data/exports` at `3.0G`. Docs named: `docs/runbooks/p06-extend-volume.md` and `docs/tickets/TKT-231.md`.
- Updated `README.md` and `learning/ansible-linux/README.md` to the same 6-of-12 status and lab `main` `7a3d632`.
- Retained self-directed lab labelling, fictional Northside Logistics tickets, In progress status, and RHCE (EX294) not passed.

## Validation procedure and results
1. Read existing portfolio Linux Automation Lab copy, then GitHub `README.md`, `docs/tickets/TKT-231.md`, `docs/runbooks/p06-extend-volume.md`, `playbooks/p06-storage.yml`, `collections/requirements.yml`, and commits `7a3d632` and `c7fab32` on `hossainconsulting/linux-automation-lab`. Confirmed lab `main` head is `7a3d632`.
2. `npm install` then `npm run check` from the repository root.
3. `git diff --check`.
4. README relative-link existence check.
5. `python3 -m http.server 8765 --bind 127.0.0.1 --directory public`, then headless Chrome at 1280×900 and 390×844, light colour scheme. Opened the home-lab FAQ, followed `#linux-automation-lab`, and inspected the evidence row, `rhce-dev` card, and P06 card text.

Observed result and exit status:
- Lab source read confirmed P01–P06 complete on `main`. TKT-231 records a 5 GB `/dev/sdb` on `node2` and `node3`; identical `3.0G` XFS mounts after reboot; `node3` rerun `ok=7 changed=0` at both `2g` and `3g`; `ansible webservers -b -m reboot` completed cleanly; `df -h /data/exports` returned `3.0G` on both nodes. This was a source read, not a lab re-run.
- `npm run check` exited 0. JavaScript syntax checks ran. Output included `prompt-sync: skipped — no spec at /agent/repos/acquisition-system/agents/Agent_Inbound_CONCIERGE.md`.
- No frontend build step exists for this static site.
- `git diff --check` exited 0.
- README relative links resolved.
- Rendered card title "Linux Automation Lab", status "In progress", cert line "Self-directed lab project · RHEL 9 · ansible-core 2.14 · RHCE (EX294) not yet passed", P06 write-up, footer "6 of 12 ticket-style projects". Page text contained `P06, completed December 2026`, `TKT-231`, and `RHCE (EX294) not yet passed`, and did not contain stale `5 of 12 ticket-style projects` or `P01 through P05 of 12`. FAQ, evidence row, and `rhce-dev` card showed P01 through P06. FAQ link click set hash `#linux-automation-lab` and brought the card into view at both widths. Card `scrollWidth` was not greater than `clientWidth` (desktop 558 of 558; mobile 336 of 336). Document overflow was false at both widths (`1265`/`1265` desktop, `390`/`390` mobile). Evidence table region had no horizontal overflow (`560`/`560` desktop, `338`/`338` mobile).

Supporting files: `desktop-card-top.png`, `desktop-p06.png`, `desktop-faq.png`, `desktop-evidence.png`, `desktop-rhce.png`, `mobile-card-top.png`, `mobile-p06.png`, `mobile-faq.png`, `mobile-evidence.png`, `mobile-rhce.png`, `layout-check.json`.

## Limitations / checks not run
- No Wrangler deploy and no merge. Live https://portfolio.hossainconsulting.com is unchanged until a separate authorised review and deploy.
- Python's static server does not apply `public/_headers` or Worker routing.
- `prompt-sync` was skipped because the private acquisition-system spec is not on this machine.
- P06 playbooks were not executed here. Idempotency, live grow, reboot, and remount results are the published lab record.
- Dark mode was not screenshotted. No CSS changed.
- The GitHub repository link was present in the rendered card; the browser did not complete a click-through onto GitHub.
- The repository has no GitHub Actions workflows. No CI checks were reported for this branch.

Related issue/PR: https://github.com/hossainconsulting/portfolio/pull/63 — not merged. Commit `0a9c2dc75da92d1db8b99db9fd7c7aad9c59565c` on `cursor/linux-automation-lab-p06-f5b4`.
