# Active Directory — Revision Notes

## Core idea
AD is the on-premises identity database: users, computers, groups, OUs and policy in one domain. A domain controller (DC) authenticates sign-ins; DNS must point clients to DCs or domain join and logon fail.

## Lab shape
DC01 static IP, PC01 client, one domain name used everywhere, isolated/internal network, OUs and fake test users, then domain join.
Read: https://techstack-it.blogspot.com/2026/12/tech-stack-lab-part-1-build-your-first.html
Read: https://techstack-it.blogspot.com/2026/02/complete-step-by-step-guide-for-active.html

## Must-know topics
- FSMO roles: Schema, Domain Naming, PDC Emulator, RID, Infrastructure — each on a specific DC. https://techstack-it.blogspot.com/2026/02/fsmo-roles-in-active-directory-explained.html
- DNS in AD: SRV records locate DCs; wrong DNS is the first check. https://techstack-it.blogspot.com/2026/02/dns-in-active-directory.html
- Replication: DCs copy changes; check with repadmin, watch ports/firewall. https://techstack-it.blogspot.com/2026/02/active-directory-ad-replication-ports.html
- Account lockout: find source device, check PDC emulator, Event 4740. https://techstack-it.blogspot.com/2026/02/account-lockout-troubleshooting.html
- Backup/restore: system state backup, test restore, authoritative restore only with a plan. https://techstack-it.blogspot.com/2026/03/how-to-backup-and-restore-active.html
- Prerequisites before promotion: static IP, DNS, time sync, hostname. https://techstack-it.blogspot.com/2026/03/mandatory-prerequisites-and-checks.html

## Quick checks
```powershell
Get-ADDomain
Get-ADForest
repadmin /replsummary
dcdiag
```
Report first, change second. Never bulk-delete or bulk-reset without preview, exclusions and approval.
