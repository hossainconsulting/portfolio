# Linux Automation Lab P11 portfolio update

Date/time and timezone: 2026-12-30 11:35 UTC / 2026-12-30 22:35 AEDT
Requirement or issue: Update the Linux Automation Lab section in `hossainconsulting/portfolio` to match completed P01–P11 on `hossainconsulting/linux-automation-lab` `main` (`c7afbb5`), including P11 / TKT-402. Do not merge the portfolio PR and do not deploy.
Environment/target: `hossainconsulting/portfolio`, branch `cursor/linux-automation-lab-p11-0a98`, based on `origin/main` at `e0ba225`. Local static preview at `http://127.0.0.1:8765/`. Headless Chrome 157.0.8103.50. Not a deployment to https://portfolio.hossainconsulting.com.

## Starting state
- Homepage FAQ, Linux and Ansible evidence row, `rhce-dev` card, Infrastructure tally, `#linux-automation-lab` card, `README.md`, and `learning/ansible-linux/README.md` still described P01 through P10 of 12 (`TKT-101`–`TKT-104`, `TKT-204`, `TKT-231`, `TKT-262` and `TKT-288`, `CHG-0009`, and `INC-0001` to `INC-0003`).
- Public lab `main` is `c7afbb583e3bc5789608de96999f225baaef1359` (`Merge pull request #5 from hossainconsulting/p11-ci-and-containers`), committed 2026-12-30T11:33:12Z. Content commit is `093ba589e8818b52e7cc44ff7c3ed205ea337c6c`. Parent of the merge is `ab1e095a3222f3503a929265d81e713ca98044a5`.
- Lab README on `main` lists P01–P11 as complete. This portfolio change did not re-run the lab.

## Changes made
- Updated `public/index.html` (home-lab FAQ, skills evidence table, `rhce-dev` card, Infrastructure tally, and `#linux-automation-lab` card) to report **P01 through P11 of 12 ticket-style projects**. The card now includes P11 / TKT-402: GitHub Actions workflow `.github/workflows/lint.yml` runs `yamllint` and `ansible-lint --offline` on every pull request and on pushes to `main`; local and CI share pinned versions in `requirements-lint.txt` (`ansible-core` 2.21.7, `ansible-lint` 26.11.1, `yamllint` 1.38.0); when Ansible Galaxy returned HTTP 503, CI was switched to install pinned collections from GitHub. A clean pull request passed in about 31 seconds; passing runs took roughly 30 to 50 seconds. A deliberately broken pull request with an unclosed YAML bracket failed with a syntax error. That failing test PR was merged into the feature branch anyway, which showed that a check only warns unless branch protection requires it. The merge was reverted and the check passed again. Branch protection was not configured. A rootless Podman 5.8.5 Apache container (`registry.access.redhat.com/ubi9/httpd-24:1`) runs under user systemd through Quadlet file `containers/web.container` and serves port 8080, with linger enabled. After a reboot it started on its own about 40 seconds after boot and returned HTTP 200. Support runbook `docs/runbooks/p11-containers.md` covers health checks, logs, updating and rolling back the image, and common problems. Ticket named: `docs/tickets/TKT-402.md`.
- Updated `README.md` and `learning/ansible-linux/README.md` to the same 11-of-12 status and lab `main` `c7afbb5`.
- Retained self-directed lab labelling, fictional Northside Logistics tickets, change record and incidents, In progress status, and RHCE (EX294) not passed.
- Left dated historical evidence, including `evidence/2026-12-29/linux-automation-lab-p10/`, unchanged.

## Validation procedure and results
1. Read existing portfolio Linux Automation Lab copy, then GitHub `README.md`, `docs/tickets/TKT-402.md`, `.github/workflows/lint.yml`, `containers/web.container`, `docs/runbooks/p11-containers.md`, `requirements-lint.txt`, pull request #5, and commit `c7afbb5` on `hossainconsulting/linux-automation-lab`. Confirmed lab `main` head is `c7afbb5`.
2. `npm install` then `npm run check` from the repository root.
3. `npm run build` from the repository root.
4. `git diff --check`.
5. README relative-link existence check.
6. HTMLParser tag-balance check of `public/index.html` and `public/links.html`.
7. `curl` of the public lab artifact URLs named in the task.
8. `python3 -m http.server 8765 --bind 127.0.0.1 --directory public`, then Playwright Chromium / headless Chrome at 1280×900 and 390×844, light colour scheme. Opened the home-lab FAQ, followed `#linux-automation-lab`, and inspected the evidence row, `rhce-dev` card, and P11 card text.
9. Separate local browser walkthrough of the same FAQ, card, evidence row, and `rhce-dev` card at desktop and mobile widths.

Observed result and exit status:
- Lab source read confirmed P01–P11 complete on `main`. TKT-402 records the lint workflow, pinned tool versions, Galaxy HTTP 503 workaround, clean PR #5 pass in about 31 seconds, broken PR #6 syntax failure, merge of that failing PR into the feature branch, revert, later pass in about 47 seconds, and the lesson that a failing check only warns unless branch protection requires it. The ticket also records rootless Podman 5.8.5, linger, HTTP 200, and reboot recovery from 22:16:04 AEDT to 22:16:45 AEDT. This was a source read, not a lab re-run.
- `npm run check` exited 0. JavaScript syntax checks ran. Output included `prompt-sync: skipped — no spec at /agent/repos/acquisition-system/agents/Agent_Inbound_CONCIERGE.md`.
- `npm run build` exited 1 with `Missing script: "build"`. `package.json` has no frontend build script. The site is static HTML/CSS.
- `git diff --check` exited 0.
- README relative links resolved.
- HTMLParser reported no unclosed or mismatched tags in `public/index.html` or `public/links.html`.
- The lab artifact URLs returned HTTP 200.
- Rendered card title "Linux Automation Lab", status "In progress", cert line "Self-directed lab project · RHEL 9 · ansible-core 2.14 · RHCE (EX294) not yet passed", P11 write-up, footer "11 of 12 ticket-style projects". Page text contained `P11, completed December 2026`, `TKT-402`, and `RHCE (EX294) not yet passed`, and did not contain stale `10 of 12 ticket-style projects` or `P01 through P10 of 12`. FAQ, evidence row, and `rhce-dev` card showed P01 through P11. FAQ link click set hash `#linux-automation-lab` and brought the card into view at both widths. Card `scrollWidth` was not greater than `clientWidth` (desktop 558 of 558; mobile 336 of 336). Document overflow was false at both widths (`1280`/`1280` desktop, `390`/`390` mobile). Evidence table region had no horizontal overflow (`560`/`560` desktop, `338`/`338` mobile). No card `code` element extended past the card edge. The layout-check script recorded no HTTP errors.

Supporting files: `desktop-card-top.png`, `desktop-p11.png`, `desktop-faq.png`, `desktop-evidence.png`, `desktop-rhce.png`, `mobile-card-top.png`, `mobile-p11.png`, `mobile-faq.png`, `mobile-evidence.png`, `mobile-rhce.png`, `layout-check.json`.

## Limitations / checks not run
- No Wrangler deploy and no merge. Live https://portfolio.hossainconsulting.com is unchanged until a separate authorised review and deploy.
- Python's static server does not apply `public/_headers` or Worker routing. `/links` was not rechecked on that preview. That routing difference is unrelated to the P11 copy.
- `prompt-sync` was skipped because the private acquisition-system spec is not on this machine.
- P11 CI runs and the container reboot were not executed here. Lint timings, the failed-check merge, and the reboot recovery are the published lab record.
- Dark mode was not screenshotted. Homepage CSS was not changed.
- The GitHub repository link was present in the rendered card; the browser did not complete a click-through onto GitHub.
- The repository has no GitHub Actions workflows. No CI checks were reported for this branch at the time of this note.
- `npm audit` reported 6 vulnerabilities in installed packages (1 moderate, 5 high). Those packages were not changed for this task.
- A separate browser walkthrough reported one console 404 on a resource load and did not identify the URL. A follow-up Playwright load of the same preview recorded no HTTP 4xx responses.
- A pre-existing mobile "Planned FDE learning map" table can scroll inside its wrapper. The page, lab card, and Linux evidence table did not overflow. That table was not changed for this task.

Related issue/PR: https://github.com/hossainconsulting/portfolio/pull/71 — not merged. Commit `99764b7d18fb6901e0b4dbb244ddb6ba94c83ec0` on `cursor/linux-automation-lab-p11-0a98`.
