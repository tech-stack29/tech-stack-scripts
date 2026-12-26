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
