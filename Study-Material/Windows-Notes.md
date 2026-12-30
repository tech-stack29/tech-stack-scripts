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


## Concepts in detail
- **Boot flow:** power -> UEFI/BIOS -> POST -> boot device -> Windows Boot Manager -> kernel -> services -> sign-in. Fault map: no display = hardware/firmware, logo hang = driver/service, sign-in loop = profile/policy.
- **GPT vs MBR:** GPT for UEFI, disks >2 TB, many partitions, resilient headers; MBR is legacy BIOS.
- **Services vs processes:** a service runs in background under SYSTEM/service account; check start type (Automatic/Manual/Disabled) and dependencies before changing.
- **Event Viewer:** System, Application, Security logs; note Event ID + time, correlate, do not clear logs to 'fix'.
- **Registry:** last resort, export key first; most fixes belong in Settings/Policy.

## Commands
```powershell
hostname
whoami /groups
ipconfig /all
Get-Service | Where-Object Status -eq Running
Get-EventLog -LogName System -Newest 20
sfc /scannow
DISM /Online /Cleanup-Image /RestoreHealth
chkdsk C: /scan
Get-CimInstance Win32_OperatingSystem
```
Note: `wmic` is deprecated/removed in newer Windows - use Get-CimInstance. Sysinternals tools (PsExec, ProcExp, Autoruns) are downloads, not built-in.

## Troubleshooting flow
1. What changed last? Update, driver, policy, new software.
2. Safe Mode / clean boot to separate driver vs service.
3. Temporary profile: check profile registry/ProfileList, disk space, permissions - never delete profile blindly.
4. Slow PC: Task Manager CPU/RAM/disk, startup apps, Windows Update, disk health.
5. Repair commands format/diskpart clean/vssadmin delete are destructive - lab only, backup first, approval in production.

## Interview points
- MSI vs EXE: MSI is Windows Installer package, standard install/uninstall/repair and silent switches for deployment.
- Difference Safe Mode vs clean boot; SFC vs DISM order (DISM repairs component store, SFC repairs system files).
- How you troubleshoot 'PC not booting' step by step.

## Lab practise
In a VM: create restore point, break a service start type and fix it, read Event Viewer after a failed sign-in, run sfc/DISM, practise gpresult and shortcuts (Win+R: services.msc, eventvwr, compmgmt.msc, mrt).

## Common mistakes
- Running repair/destructive CMD commands on production; disabling services by guess; deleting temp profile data; ignoring disk-full as root cause; using wmic in new scripts.
