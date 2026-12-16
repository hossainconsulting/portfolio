# Replace the unstarted Ansible card with Linux Automation Lab

Date/time and timezone: 2026-12-16 12:15 UTC
Requirement or issue: The homepage Infrastructure card and the Linux and Ansible evidence row described a planned Ubuntu/Rocky curriculum with every module marked Not started. Replace that with the public Linux Automation Lab. Do not merge and do not deploy.
Environment/target: `hossainconsulting/portfolio`, branch `cursor/linux-automation-lab-2666`, based on `origin/main` at `47f85e5`. Local static preview at `http://127.0.0.1:8765/`. Headless Chrome 157.0.8103.50. Not a deployment to https://portfolio.hossainconsulting.com.
Starting state: Infrastructure card titled "Ansible with Linux", status Planned, linking to `learning/ansible-linux`. That folder's README listed twelve modules, each Not started, on Ubuntu 24.04 web hosts and a Rocky Linux 9 database host. The evidence table repeated that status.
Changes made:
- Homepage Infrastructure card is now Linux Automation Lab, status In progress, progress "1 of 12 ticket-style projects", linking to https://github.com/hossainconsulting/linux-automation-lab.
- The card states self-directed lab work, not paid work; fictional Northside Logistics; RHCE (EX294) not passed.
- The Linux and Ansible evidence row points at the same repository.
- The home-lab FAQ and the rhce-dev card no longer say the Ansible work is unpublished or only planned. They point at the new card.
- README simulation disclosure and the learning-track section match that status.
- `learning/ansible-linux` starter inventory, playbooks, notes and requirements were removed. The README now points at the public lab and records that the old curriculum was not started. Those files remain in Git history.
- Card facts were taken from the task brief and checked against the public repository README and `docs/` tree on 2026-12-16. This change did not re-run the lab.

Validation procedure/command:
1. `npm run check` from the repository root.
2. `git diff --check` on the unstaged diff.
3. `python3 -m http.server 8765 --bind 127.0.0.1 --directory public`, then headless Chrome at 1280x900 and 390x844, light color scheme, reading `#linux-automation-lab` from the DOM.
4. `curl -sSI --max-time 20 https://github.com/hossainconsulting/linux-automation-lab` and a read of the public README plus the `docs/` tree.

Observed result and exit status:
- `npm run check` exited 0. Output included `prompt-sync: skipped — no spec at /agent/repos/acquisition-system/agents/Agent_Inbound_CONCIERGE.md`. JavaScript syntax checks ran.
- `git diff --check` exited 0 with no whitespace errors.
- Rendered card title "Linux Automation Lab", status "In progress", cert line "Self-directed lab project · RHEL 9 · ansible-core 2.14 · RHCE (EX294) not yet passed", footer "1 of 12 ticket-style projects" and href `https://github.com/hossainconsulting/linux-automation-lab`. Page text contained none of: Rocky, Not started, Ansible with Linux, learning/ansible-linux, Ubuntu web. Card `scrollWidth` was not greater than `clientWidth` at either viewport (desktop card width 560 of viewport 1280; mobile card width 338 of viewport 390). Screenshots: `desktop.png` (full card) and `mobile.png` (top of the card; the 844px viewport does not include the footer).
- GitHub URL response began `HTTP/2 200`. Public README names the same hosts, IPs, stack, fictional company, and P01 idempotent bootstrap. `docs/runbooks/p01-lab-build.md` and `docs/tickets/TKT-101.md` are present. This was a source read, not a lab re-run.

Supporting files: `desktop.png`, `mobile.png`.

Limitations / checks not run:
- No Wrangler deploy. `wrangler.jsonc` sets `workers_dev` and `preview_urls` to false. There is no GitHub Actions workflow, so this pull request has no preview URL. The live site is unchanged until a separate authorised deploy.
- Python's static server does not apply `public/_headers` or Worker routing. Those were not part of this change.
- `prompt-sync` was skipped because the private acquisition-system spec is not on this machine.
- The Ansible bootstrap was not executed here. `changed=0`, the snapshot, and the port-forward lesson are published as the lab record, not as a new test run.
- Dark mode was not screenshotted. No CSS changed.
- The repository link was read from the rendered DOM and the URL returned HTTP 200. The browser did not complete a click-through onto GitHub.

Related issue/PR: https://github.com/hossainconsulting/portfolio/pull/53 — not merged. Commit `4839629b793332efa596d33c15c801dd0699d7a6` on `cursor/linux-automation-lab-2666`.
