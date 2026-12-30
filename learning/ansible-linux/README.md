# Linux Automation Lab

This folder used to hold a planned Ansible-with-Linux curriculum: a four-VM
lab with Ubuntu web hosts and a Rocky Linux database host, and twelve modules
each marked Not started. That curriculum was not started. It is not the
current lab, and the starter inventory and playbooks have been removed from
the working tree. They remain in Git history.

The current lab is the public repository
[hossainconsulting/linux-automation-lab](https://github.com/hossainconsulting/linux-automation-lab).

It is a self-directed lab project, not paid work. The stack is RHEL 9,
ansible-core 2.14, and VirtualBox linked clones on 192.168.56.0/24. The
control node is rhce-dev (.10); node1 is the proxy (.11); node2 and node3
are web servers (.12 and .13). The work is toward Red Hat RHCE (EX294).
The exam is not passed, and no certification is claimed.

P01 ("Stand up the managed-node estate", TKT-101), P02 ("Baseline host
hardening and time sync", TKT-102), P03 ("Load-balanced web tier behind
HAProxy", TKT-103), P04 ("Users, groups, least-privilege sudo, and Ansible
Vault", TKT-104), P05 ("Service desk user lifecycle (onboarding and
leaver)", TKT-204), P06 ("Persistent LVM exports volume and live online
grow", TKT-231), P07 ("SELinux and firewalld service outage on port
8081", TKT-262), P08 ("Nightly cleanup timer, self-healing httpd,
and persistent logs", TKT-288), P09 ("Monthly security patch
window, nightly /etc backups, and fleet health report", CHG-0009),
P10 ("On-call incident drills with blameless postmortems",
INC-0001 to INC-0003), and P11 ("CI lint checks and a rootless
container service", TKT-402) were completed in December 2026 as
simulated tickets, a simulated change record, and simulated
incidents for Northside Logistics, a fictional company. The
runbooks, tickets, change records, postmortems, incident updates,
CI workflow and container files are in that repository. P01
through P11 are 11 of 12 planned ticket-style projects. Lab
`main` is `c7afbb5`.

The portfolio entry is the Infrastructure card on
[portfolio.hossainconsulting.com](https://portfolio.hossainconsulting.com/#linux-automation-lab).
This folder is not a site asset. Cloudflare serves `public/` only.
