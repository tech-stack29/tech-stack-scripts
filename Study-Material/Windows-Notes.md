# Windows — Revision Notes

## Boot flow
Power → firmware (UEFI/BIOS) → POST checks → boot device → Windows loader → services → sign-in. Fault map: no display = power/firmware, no boot device = disk/UEFI order, stuck logo = driver/service.
Read: https://techstack-it.blogspot.com/2026/12/how-it-works-part-1-what-really-happens.html

## Group Policy
GPOs link to site/domain/OU and apply to domain-joined PCs. Check what actually applied:
```cmd
gpresult /scope user /r
gpresult /scope computer /r
gpupdate /force
```
Read: https://techstack-it.blogspot.com/2026/12/gpresult-r-which-gpo-actually-applied.html
Troubleshooting order: scope/link, security filtering (Read + Apply), inheritance/block, WMI filter, replication, then client refresh. https://techstack-it.blogspot.com/2026/12/group-policy-not-applying-troubleshoot.html

## Shortcuts and commands
Win+R run box, Win+X admin menu, Win+L lock, Ctrl+Shift+Esc Task Manager.
Read: https://techstack-it.blogspot.com/2026/04/ultimate-guide-to-windows-shortcuts.html
CMD repair commands need warnings: format and diskpart clean destroy data; wmic is deprecated, use Get-CimInstance. https://techstack-it.blogspot.com/2026/03/hidden-cmd-commands-that-can-fix-your.html

## Interview basics
Desktop support and server admin Q&A revision:
https://techstack-it.blogspot.com/2026/02/desktop-support-engineer-l1-interview.html
https://techstack-it.blogspot.com/2026/03/top-windows-server-admin-interview-q.html
