# Tech Stack Scripts 🖥️

**Simplifying IT** — practical scripts, commands and quick references for Windows, Linux, Microsoft 365, Entra ID and Cybersecurity.

Daily IT tips from **Tech Stack** — follow everywhere:

- 🌐 Blog: https://techstack-it.blogspot.com/
- 📸 Instagram: https://www.instagram.com/tech_stack29/
- 🧵 Threads: https://www.threads.com/@tech_stack29
- 👍 Facebook: https://www.facebook.com/tech.stack29
- ▶️ YouTube: https://youtube.com/@Stack_Tech
- 🐙 GitHub: https://github.com/tech-stack29

## ⚠️ Safety first — read before running anything

- **Test in a lab first.** Never run a new script straight in production.
- Scripts here are **read-only or report-only by default**. Anything that creates or changes objects is guarded with preview / `-WhatIf` / confirmation and must be enabled deliberately.
- **No credentials are stored in this repository.** Never commit passwords, tokens or secrets. Use placeholders such as `contoso.com` and replace them with your own values.
- Review every script, check the target (computer, OU, tenant) and take a backup / export before making changes.
- Run PowerShell as Administrator only where a script says it is required.

## 📁 Folders

| Folder | What is inside |
| --- | --- |
| [PowerShell](PowerShell/) | General PowerShell utilities, e.g. system inventory |
| [Windows](Windows/) | Group Policy results, shortcuts and everyday commands |
| [AD](AD/) | Active Directory reporting, inactive-account cleanup reports, bulk user creation sample |
| [Entra](Entra/) | Microsoft Entra ID (Azure AD) notes and read-only Microsoft Graph examples |
| [Intune](Intune/) | Microsoft Intune notes and read-only checks |
| [Linux](Linux/) | Linux permissions explained, with a safe checking script |
| [Networking](Networking/) | Connectivity checks: ping, DNS and TCP port tests |
|  [Blog-Posts](Blog-Posts/)  |  One  separate,  safe  script  for  each  blog  post  |
|  [Labs](Labs/)  |  Lab  downloads  and  hands-on  practice  files  |
|  [Study-Material](Study-Material/)  |  Study  notes,  revision  material  and  learning  resources  |


## Blog post scripts and lab downloads index

One separate, safe script file for every published blog post (27) is in
[`Blog-Posts/`](Blog-Posts/README.md). All are report-only: no changes, no
passwords stored, review first and test in a lab. Lab downloads are in
[`Labs/`](Labs/README.md). Full index: [Blog-Posts/README.md](Blog-Posts/README.md)
and [BLOG-POSTS-SCRIPTS-INDEX.md](BLOG-POSTS-SCRIPTS-INDEX.md).

| # | Blog post | Script |
|---|---|---|
| 01 | [Group Policy vs Intune](https://techstack-it.blogspot.com/2026/12/group-policy-vs-intune-which-one-should.html) | [01](Blog-Posts/01-Group-Policy-vs-Intune-Check.ps1) |
| 02 | [gpresult /R](https://techstack-it.blogspot.com/2026/12/gpresult-r-which-gpo-actually-applied.html) | [02](Blog-Posts/02-Get-GPResult-Summary.ps1) |
| 03 | [Windows Shortcuts](https://techstack-it.blogspot.com/2026/04/ultimate-guide-to-windows-shortcuts.html) | [03](Blog-Posts/03-Windows-Shortcuts-Reference.ps1) |
| 04 | [Windows Server Admin Interview](https://techstack-it.blogspot.com/2026/03/top-windows-server-admin-interview-q.html) | [04](Blog-Posts/04-Windows-Server-Admin-Interview-Check.ps1) |
| 05 | [Build a GUI AD Tool](https://techstack-it.blogspot.com/2026/03/build-gui-active-directory-tool-using.html) | [05](Blog-Posts/05-AD-GUI-Tool-Prerequisites-Check.ps1) |
| 06 | [AD Automation Scripts](https://techstack-it.blogspot.com/2026/03/active-directory-automation-scripts.html) | [06](Blog-Posts/06-AD-Automation-Safety-Check.ps1) |
| 07 | [Mandatory Prerequisites](https://techstack-it.blogspot.com/2026/03/mandatory-prerequisites-and-checks.html) | [07](Blog-Posts/07-AD-Prerequisites-Check.ps1) |
| 08 | [Hidden CMD Commands](https://techstack-it.blogspot.com/2026/03/hidden-cmd-commands-that-can-fix-your.html) | [08](Blog-Posts/08-Windows-Repair-Checks.ps1) |
| 09 | [Windows Server Lab Manual](https://techstack-it.blogspot.com/2026/03/windows-server-lab-manual.html) | [09](Blog-Posts/09-Windows-Server-Lab-Check.ps1) |
| 10 | [AD Backup Restore Flowchart](https://techstack-it.blogspot.com/2026/03/ad-backup-restore-steps-flowchart.html) | [10](Blog-Posts/10-AD-Backup-Status-Check.ps1) |
| 11 | [Backup and Restore AD](https://techstack-it.blogspot.com/2026/03/how-to-backup-and-restore-active.html) | [11](Blog-Posts/11-AD-Backup-Restore-Checklist.ps1) |
| 12 | [Azure AD Lab Setup](https://techstack-it.blogspot.com/2026/03/step-by-step-azure-ad-lab-setup-for.html) | [12](Blog-Posts/12-Entra-ID-Lab-Check.ps1) |
| 13 | [Complete Guide for AD](https://techstack-it.blogspot.com/2026/02/complete-step-by-step-guide-for-active.html) | [13](Blog-Posts/13-AD-Setup-Check.ps1) |
| 14 | [FSMO Roles](https://techstack-it.blogspot.com/2026/02/fsmo-roles-in-active-directory.html) | [14](Blog-Posts/14-Get-FSMORoles.ps1) |
| 15 | [OSI Model](https://techstack-it.blogspot.com/2026/02/osi-model-and-its-7-layers-explained.html) | [15](Blog-Posts/15-OSI-Model-Reference.ps1) |
| 16 | [DNS in AD](https://techstack-it.blogspot.com/2026/02/dns-in-active-directory.html) | [16](Blog-Posts/16-AD-DNS-Check.ps1) |
| 17 | [Storage in AD](https://techstack-it.blogspot.com/2026/02/storage-in-active-directory.html) | [17](Blog-Posts/17-AD-Storage-Check.ps1) |
| 18 | [Exchange Overview](https://techstack-it.blogspot.com/2026/02/microsoft-exchange-server-overview.html) | [18](Blog-Posts/18-Exchange-Service-Check.ps1) |
| 19 | [Account Lockout](https://techstack-it.blogspot.com/2026/02/account-lockout-troubleshooting.html) | [19](Blog-Posts/19-Account-Lockout-Check.ps1) |
| 20 | [AD Replication Ports](https://techstack-it.blogspot.com/2026/02/active-directory-ad-replication-ports.html) | [20](Blog-Posts/20-AD-Replication-Ports-Check.ps1) |
| 21 | [Group Policy Troubleshooting](https://techstack-it.blogspot.com/2026/02/troubleshooting-steps-for-group-policy.html) | [21](Blog-Posts/21-Group-Policy-Troubleshooting-Check.ps1) |
| 22 | [Important IT Words](https://techstack-it.blogspot.com/2026/02/important-it-computer-related-words.html) | [22](Blog-Posts/22-IT-Terms-Reference.ps1) |
| 23 | [Microsoft Teams](https://techstack-it.blogspot.com/2026/02/microsoft-teams-detailed-overview.html) | [23](Blog-Posts/23-Microsoft-Teams-Check.ps1) |
| 24 | [Microsoft Intune](https://techstack-it.blogspot.com/2026/02/microsoft-intune.html) | [24](Blog-Posts/24-Microsoft-Intune-Check.ps1) |
| 25 | [Desktop Support L1 Interview](https://techstack-it.blogspot.com/2026/02/desktop-support-engineer-l1-interview.html) | [25](Blog-Posts/25-Desktop-Support-Interview-Check.ps1) |
| 26 | [Port Numbers](https://techstack-it.blogspot.com/2026/02/port-numbers.html) | [26](Blog-Posts/26-Port-Numbers-Reference.ps1) |
| 27 | [Active Directory](https://techstack-it.blogspot.com/2026/02/active-directory-ad.html) | [27](Blog-Posts/27-Active-Directory-Overview-Check.ps1) |

### Lab downloads

- [Windows Server Lab Manual](Labs/Windows-Server-Lab-Manual.md)
- [Entra ID (Azure AD) Lab Setup](Labs/Entra-ID-Lab-Setup.md)
- [All labs](Labs/README.md)

## 🚀 Highlights

- `Windows/Get-GPResultReport.ps1` — generate an HTML Group Policy report (`gpresult`) safely.
- `AD/Find-InactiveADUsers.ps1` — report-only list of inactive AD users. It does **not** disable or delete anyone.
- `AD/Import-ADUsersFromCsv-Sample.ps1` — create AD users from Excel (saved as CSV). Preview-only by default; `-CreateUsers` and `-WhatIf` are supported, and passwords are prompted securely, never stored in the file.
- `Windows/Windows-Shortcuts-and-Commands.md` — Windows keyboard shortcuts and Run commands cheat sheet.
- `Linux/linux-permissions.md` — `chmod`, `chown` and permission numbers explained with examples.
- `Networking/Test-NetworkConnectivity.ps1` — ping, DNS lookup and TCP port test in one script.

## ▶️ How to use a script

```powershell
# 1. Read the script first
Get-Content .\Windows\Get-GPResultReport.ps1

# 2. If Windows blocks local scripts, allow them for this session only:
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

# 3. Run it (most scripts only report by default)
.\Windows\Get-GPResultReport.ps1
```

## 📝 Notes

- Examples use sample names (`contoso.com`, `jdoe`) — replace them before use.
- Commands were checked for syntax and safety; if you spot an error, please open an issue so it can be corrected.

## 🔗 Connect with Tech Stack

- 🌐 Blog: https://techstack-it.blogspot.com/
- 📸 Instagram: https://www.instagram.com/tech_stack29/
- 🧵 Threads: https://www.threads.com/@tech_stack29
- 👍 Facebook: https://www.facebook.com/tech.stack29
- ▶️ YouTube: https://youtube.com/@Stack_Tech
- 🐙 GitHub: https://github.com/tech-stack29

---

*Powered by Tech Stack AI 🤖 — Simplifying IT, one script at a time.*
## 🔗 Official software links

Need a download for a lab or a fresh build? See **[Official Software Links](OFFICIAL-SOFTWARE-LINKS.md)** — official vendor and project sources only, with guidance on checking licence and lab-evaluation terms, verifying checksums before installing, and a no-affiliation disclaimer.

