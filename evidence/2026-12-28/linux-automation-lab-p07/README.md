# Linux Automation Lab P07 portfolio update

Date/time and timezone: 2026-12-28 12:50 UTC / 2026-12-28 23:50 AEDT
Requirement or issue: Update the Linux Automation Lab section in `hossainconsulting/portfolio` to match completed P01–P07 on `hossainconsulting/linux-automation-lab` `main` (`f653885`), including P07 / TKT-262. Do not merge the portfolio PR and do not deploy.
Environment/target: `hossainconsulting/portfolio`, branch `cursor/linux-automation-lab-p07-4b5c`, based on `origin/main` at `98641cb`. Local static preview at `http://127.0.0.1:8765/`. Headless Chrome 157.0.8103.50. Not a deployment to https://portfolio.hossainconsulting.com.

## Starting state
- Homepage FAQ, Linux and Ansible evidence row, `rhce-dev` card, Infrastructure tally, `#linux-automation-lab` card, `README.md`, and `learning/ansible-linux/README.md` still described P01 through P06 of 12 (`TKT-101`–`TKT-104`, `TKT-204` and `TKT-231`).
- Public lab `main` is `f653885b07280c21509b1c7c71e430b4faac70ef` (`Merge P07 SELinux and firewalld outage fix (TKT-262)`), committed 2026-12-28T12:43:45Z. Parent feature commit is `508fe8b1d64b5b70211c2d952d1e0db997c62957`. Simulated ticket `docs/tickets/TKT-262.md` is dated 2026-12-28.
- Lab README on `main` lists P01–P07 as complete. This portfolio change did not re-run the lab.

## Changes made
- Updated `public/index.html` (home-lab FAQ, skills evidence table, `rhce-dev` card, Infrastructure tally, and `#linux-automation-lab` card) to report **P01 through P07 of 12 ticket-style projects**. The card now includes P07 / TKT-262: Apache `httpd` port `8081` startup failure (`exit code: 1`) under SELinux `Enforcing` on `node2` with custom document root `/srv/app/www`; AVC denial (`name_bind` denied for `httpd_t` on `8081` labelled `transproxy_port_t`); wrong file context (`var_t` on `/srv/app/www`); closed `8081/tcp` in `firewalld`; persistent manual fixes on `node2` (`semanage port` to `http_port_t`, `semanage fcontext` to `httpd_sys_content_t`, `restorecon -Rv /srv/app/www`, `firewall-cmd --permanent --add-port=8081/tcp --reload`) while keeping SELinux `Enforcing`; declarative `playbooks/p07-selinux-firewall.yml` on `node3` using `ansible.posix.selinux`, `community.general.seport`, `community.general.sefcontext`, and `ansible.posix.firewalld`; rerun `ok=11 changed=0`; both `node2` and `node3` serving HTTP 200 on port `8081`. Docs named: `docs/runbooks/p07-selinux-triage.md` and `docs/tickets/TKT-262.md`.
- Updated `README.md` and `learning/ansible-linux/README.md` to the same 7-of-12 status and lab `main` `f653885`.
- Retained self-directed lab labelling, fictional Northside Logistics tickets, In progress status, and RHCE (EX294) not passed.
- Left dated historical evidence, including `evidence/2026-12-23/linux-automation-lab-p06/`, unchanged.

## Validation procedure and results
1. Read existing portfolio Linux Automation Lab copy, then GitHub `README.md`, `docs/tickets/TKT-262.md`, `docs/runbooks/p07-selinux-triage.md`, `playbooks/p07-selinux-firewall.yml`, and commits `f653885` and `508fe8b` on `hossainconsulting/linux-automation-lab`. Confirmed lab `main` head is `f653885`.
2. `npm install` then `npm run check` from the repository root.
3. `npm run build` from the repository root.
4. `git diff --check`.
5. README relative-link existence check.
6. HTMLParser tag-balance check of `public/index.html` and `public/links.html`.
7. `curl` of the three public lab artifact URLs named in the task.
8. `python3 -m http.server 8765 --bind 127.0.0.1 --directory public`, then headless Chrome at 1280×900 and 390×844, light colour scheme. Opened the home-lab FAQ, followed `#linux-automation-lab`, and inspected the evidence row, `rhce-dev` card, and P07 card text.
9. Separate local browser walkthrough of the same FAQ, card, evidence row, and `rhce-dev` card at desktop and mobile widths.

Observed result and exit status:
- Lab source read confirmed P01–P07 complete on `main`. TKT-262 records `httpd` `exit code: 1` on `node2`; AVC `name_bind` denial for `httpd_t` on port `8081` labelled `transproxy_port_t`; `var_t` on `/srv/app/www`; closed `8081/tcp`; manual persistent fixes on `node2`; playbook rerun `ok=11 changed=0 failed=0`; `getenforce` `Enforcing`; `curl` of `http://192.168.56.12:8081` and `http://192.168.56.13:8081` returning the P07 app pages. The runbook expects HTTP 200. This was a source read, not a lab re-run.
- `npm run check` exited 0. JavaScript syntax checks ran. Output included `prompt-sync: skipped — no spec at /agent/repos/acquisition-system/agents/Agent_Inbound_CONCIERGE.md`.
- `npm run build` exited 1 with `Missing script: "build"`. `package.json` has no frontend build script. The site is static HTML/CSS.
- `git diff --check` exited 0.
- README relative links resolved.
- HTMLParser reported no unclosed or mismatched tags in `public/index.html` or `public/links.html`.
- The three lab artifact URLs returned HTTP 200.
- Rendered card title "Linux Automation Lab", status "In progress", cert line "Self-directed lab project · RHEL 9 · ansible-core 2.14 · RHCE (EX294) not yet passed", P07 write-up, footer "7 of 12 ticket-style projects". Page text contained `P07, completed December 2026`, `TKT-262`, and `RHCE (EX294) not yet passed`, and did not contain stale `6 of 12 ticket-style projects` or `P01 through P06 of 12`. FAQ, evidence row, and `rhce-dev` card showed P01 through P07. FAQ link click set hash `#linux-automation-lab` and brought the card into view at both widths. Card `scrollWidth` was not greater than `clientWidth` (desktop 558 of 558; mobile 336 of 336). Document overflow was false at both widths (`1265`/`1265` desktop, `390`/`390` mobile). Evidence table region had no horizontal overflow (`560`/`560` desktop, `338`/`338` mobile).
- The separate browser walkthrough reported the same P07 / 7-of-12 copy, a working FAQ hash link, and no overflow at either width.

Supporting files: `desktop-card-top.png`, `desktop-p07.png`, `desktop-faq.png`, `desktop-evidence.png`, `desktop-rhce.png`, `mobile-card-top.png`, `mobile-p07.png`, `mobile-faq.png`, `mobile-evidence.png`, `mobile-rhce.png`, `layout-check.json`.

## Limitations / checks not run
- No Wrangler deploy and no merge. Live https://portfolio.hossainconsulting.com is unchanged until a separate authorised review and deploy.
- Python's static server does not apply `public/_headers` or Worker routing.
- `prompt-sync` was skipped because the private acquisition-system spec is not on this machine.
- P07 playbooks were not executed here. Diagnosis, persistent fixes, idempotency, and HTTP 200 results are the published lab record.
- Dark mode was not screenshotted. No CSS changed.
- The GitHub repository link was present in the rendered card; the browser did not complete a click-through onto GitHub.
- The repository has no GitHub Actions workflows. No CI checks were reported for this branch.
- `npm audit` reported 6 vulnerabilities in installed packages (1 moderate, 5 high). Those packages were not changed for this task.

Related issue/PR: https://github.com/hossainconsulting/portfolio/pull/67 — not merged. Commit `88111aec02167895a65eefa04ccb71571eedf393` on `cursor/linux-automation-lab-p07-4b5c`.
