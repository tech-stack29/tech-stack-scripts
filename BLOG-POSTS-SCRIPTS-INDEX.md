# Tech Stack blog posts — scripts and commands index

Blog: https://techstack-it.blogspot.com/ | YouTube: https://www.youtube.com/@Stack_Tech | GitHub: https://github.com/tech-stack29/tech-stack-scripts

Every published post (27) is listed below with its scripts/commands, corrections to check, and the GitHub download location linked from that post footer. Conceptual posts with no runnable script say so; do not run destructive commands without a lab, backup and change approval.

## Corrections and safety notes (apply everywhere)
- Use `Get-CimInstance` instead of deprecated `Get-WmiObject`.
- Quote distinguished names and paths, e.g. `-TargetPath "OU=Sales,DC=example,DC=com"`; replace example.com/contoso placeholders before running.
- `Search-ADAccount -AccountInactive -TimeSpan 90.00:00:00` — TimeSpan format is days.hours:minutes:seconds.
- Unlock/reset: `Unlock-ADAccount -Identity user`; `Set-ADAccountPassword -Identity user -Reset -NewPassword (Read-Host -AsSecureString)`; never hard-code passwords.
- GPResult: `gpresult /r` (summary), `gpresult /h report.html /f` (HTML); `gpupdate /force` may require sign-out/reboot for some settings.
- DNS checks: `nslookup`, `Resolve-DnsName`, `ipconfig /flushdns`, `dcdiag /test:dns /v`.
- Replication: `repadmin /replsummary`, `repadmin /showrepl`, `dcdiag /test:replications`.
- FSMO: `netdom query fsmo` or `Get-ADForest` / `Get-ADDomain`; seize roles only when the old holder will never return.
- Backup: `wbadmin start systemstatebackup -backupTarget:E: -quiet` is a sample target — verify drive, schedule and restore test.
- Exchange/Teams/Intune/Entra cmdlets change frequently; install current modules (`ExchangeOnlineManagement`, `MicrosoftTeams`, `Microsoft.Graph`) and check `Get-Command` before use.
- Remove copied ChatGPT/pre junk, smart quotes and non-breaking spaces from scripts before saving as .ps1; save PowerShell files as UTF-8.

## Posts

| # | Post (title / URL) | Scripts / commands extracted | GitHub download |
|---|---|---|---|
| 1 | Group Policy vs Intune — https://techstack-it.blogspot.com/2026/12/group-policy-vs-intune-which-one-should.html | Comparison; gpresult/gpupdate, Intune sync concepts | https://github.com/tech-stack29 |
| 2 | gpresult /r — https://techstack-it.blogspot.com/2026/12/gpresult-r-which-gpo-actually-applied.html | gpresult /r, /h, gpupdate /force | https://github.com/tech-stack29 |
| 3 | Ultimate Guide to Windows Shortcuts — https://techstack-it.blogspot.com/2026/04/ultimate-guide-to-windows-shortcuts.html | Shortcuts and Run commands | Windows/Windows-Shortcuts-and-Commands.md |
| 4 | Top Windows Server Admin Interview Q&A — https://techstack-it.blogspot.com/2026/03/top-windows-server-admin-interview-q.html | AD/DNS/DHCP/GPO commands in Q&A | Windows/ |
| 5 | Build a GUI Active Directory Tool Using PowerShell — https://techstack-it.blogspot.com/2026/03/build-gui-active-directory-tool-using.html | WinForms AD user search/unlock/reset script | AD/ |
| 6 | Active Directory Automation Scripts — https://techstack-it.blogspot.com/2026/03/active-directory-automation-scripts.html | 35 AD scripts: inactive, locked, expired, bulk create/move, reports | AD/ |
| 7 | Mandatory Prerequisites and Checks — https://techstack-it.blogspot.com/2026/03/mandatory-prerequisites-and-checks.html | Pre-check script: admin, module, DC, replication, time | AD/ |
| 8 | Hidden CMD Commands — https://techstack-it.blogspot.com/2026/03/hidden-cmd-commands-that-can-fix-your.html | sfc, DISM, ipconfig, netsh, chkdsk, systeminfo | Windows/ |
| 9 | Windows Server Lab Manual — https://techstack-it.blogspot.com/2026/03/windows-server-lab-manual.html | Lab build steps and checks | Windows/ |
| 10 | AD Backup and Restore Steps Flowchart — https://techstack-it.blogspot.com/2026/03/ad-backup-restore-steps-flowchart.html | wbadmin/system state concepts | AD/ |
| 11 | How to Backup and Restore Active Directory — https://techstack-it.blogspot.com/2026/03/how-to-backup-and-restore-active.html | wbadmin, ntdsutil authoritative restore | AD/ |
| 12 | Step-by-Step Azure AD Lab Setup — https://techstack-it.blogspot.com/2026/03/step-by-step-azure-ad-lab-setup-for.html | Entra ID lab; Graph concepts | Entra/ |
| 13 | Complete Step-by-Step Guide for Active Directory — https://techstack-it.blogspot.com/2026/02/complete-step-by-step-guide-for-active.html | AD DS install/promotion steps | AD/ |
| 14 | OSI Model and Its 7 Layers — https://techstack-it.blogspot.com/2026/02/osi-model-and-its-7-layers-explained.html | Conceptual; ping/tracert examples | Networking/ |
| 15 | FSMO Roles in Active Directory — https://techstack-it.blogspot.com/2026/02/fsmo-roles-in-active-directory-explained.html | netdom query fsmo, ntdsutil roles | AD/ |
| 16 | DNS in Active Directory — https://techstack-it.blogspot.com/2026/02/dns-in-active-directory.html | nslookup, Resolve-DnsName, dcdiag DNS | Networking/ |
| 17 | Storage in Active Directory — https://techstack-it.blogspot.com/2026/02/storage-in-active-directory.html | NTDS/SYSVOL paths, ntdsutil files | AD/ |
| 18 | Microsoft Exchange Server Overview — https://techstack-it.blogspot.com/2026/02/microsoft-exchange-server-overview.html | Conceptual; Exchange shell examples | repository root |
| 19 | Account Lockout Troubleshooting — https://techstack-it.blogspot.com/2026/02/account-lockout-troubleshooting.html | Search-ADAccount -LockedOut, Unlock-ADAccount, event 4740 | AD/ |
| 20 | Active Directory Replication Ports — https://techstack-it.blogspot.com/2026/02/active-directory-ad-replication-ports.html | repadmin, Test-NetConnection ports | Networking/ |
| 21 | Troubleshooting Steps for Group Policy — https://techstack-it.blogspot.com/2026/02/troubleshooting-steps-for-group-policy.html | gpupdate, gpresult, rsop.msc | Windows/Get-GPResultReport.ps1 |
| 22 | Important IT Computer Related Words — https://techstack-it.blogspot.com/2026/02/important-it-computer-related-words.html | Glossary, no runnable script | repository root |
| 23 | Microsoft Teams Detailed Overview — https://techstack-it.blogspot.com/2026/02/microsoft-teams-detailed-overview.html | Conceptual; Teams admin concepts | repository root |
| 24 | Microsoft Intune — https://techstack-it.blogspot.com/2026/02/microsoft-intune.html | Conceptual; device sync/compliance | Intune/ |
| 25 | Desktop Support Engineer L1 Interview — https://techstack-it.blogspot.com/2026/02/desktop-support-engineer-l1-interview.html | ipconfig, ping, Outlook/Windows troubleshooting | Windows/ |
| 26 | Port Numbers — https://techstack-it.blogspot.com/2026/02/port-numbers.html | Reference list; Test-NetConnection | Networking/ |
| 27 | Active Directory Overview — https://techstack-it.blogspot.com/2026/02/active-directory-ad.html | Conceptual; AD structure | AD/ |

## Follow Tech Stack
Facebook https://www.facebook.com/tech.stack29/ | Instagram https://www.instagram.com/tech_stack29/ | Threads https://www.threads.com/@tech_stack29 | YouTube https://www.youtube.com/@Stack_Tech | GitHub https://github.com/tech-stack29 | Blog https://techstack-it.blogspot.com/


## Update: separate script file for every post and lab downloads

Each of the 27 posts now has its own safe, report-only script file in
[`Blog-Posts/`](Blog-Posts/README.md) (01-27). Lab downloads are in
[`Labs/`](Labs/README.md): [Windows Server Lab Manual](Labs/Windows-Server-Lab-Manual.md)
and [Entra ID Lab Setup](Labs/Entra-ID-Lab-Setup.md). Scripts make no changes,
store no passwords, and should be reviewed and tested in a lab first.
