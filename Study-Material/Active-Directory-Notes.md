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


## Concepts in detail
- **Forest** is the security boundary; a domain is an administrative boundary inside it. Trusts let users access resources across domains/forests.
- **OU vs Group:** OU organises objects for Group Policy and delegation; security group controls access to resources. A user is in one OU path but many groups. AGDLP: Accounts -> Global groups -> Domain Local groups -> Permissions.
- **Authentication:** Kerberos is default in domain; NTLM is fallback/legacy. Time skew >5 minutes breaks Kerberos - check NTP/PDC Emulator.
- **GPO order:** Local -> Site -> Domain -> OU (LSDOU), closest OU wins unless Enforced/Block Inheritance. Security Filtering needs Read + Apply Group Policy.
- **FSMO:** Schema + Domain Naming are forest-wide; PDC Emulator (time, password changes, lockouts), RID Master (new SIDs), Infrastructure Master are domain-wide.

## Commands (read-only first)
```powershell
Get-ADDomainController -Filter *
Get-ADUser -Filter * -Properties Department,Enabled,LastLogonDate
Get-ADGroupMember "Domain Admins"
Search-ADAccount -LockedOut
repadmin /showrepl
dcdiag /test:dns
gpresult /scope user /r
gpresult /scope computer /r
nltest /dsgetdc:techstack.local
```

## Troubleshooting flow
1. One user or all users? One PC or all PCs? That halves the search.
2. Check IP, DNS points to DC (never public DNS on domain clients), ping DC by name.
3. Check time on PC vs DC, then Event Viewer, then `dcdiag`/`repadmin`.
4. GPO not applying: OU placement, link enabled, security filtering, WMI filter, loopback, `gpupdate /force` then gpresult.
5. Lockout: find caller computer in Event 4740 on PDC Emulator; check mapped drives, old passwords, mobile mail, scheduled tasks.

## Interview points
- Why DNS is critical in AD; what SRV records do.
- Difference OU vs group; AGDLP example with a file share.
- FSMO seizure vs transfer: transfer when DC is online, seize only when it will never return, then metadata cleanup.
- Authoritative vs non-authoritative restore; tombstone lifetime and USN rollback warning - never restore a DC from an old snapshot copy.

## Lab practise
Build DC01 + PC01 isolated lab, create OUs (Users/Computers/Servers), fake users, one GPO (password policy in Default Domain Policy), lock an account on purpose and find Event 4740, run repadmin/dcdiag and save output.

## Common mistakes
- Client DNS set to 8.8.8.8; editing Default Domain Controllers Policy for users; copying a user's groups for a joiner; bulk reset to one shared password; deleting objects without checking membership; snapshot treated as backup.
