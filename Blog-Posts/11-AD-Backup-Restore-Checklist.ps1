<#
.SYNOPSIS
  AD backup/restore readiness checklist (prints only).
.DESCRIPTION
  Companion for: "How to Backup and Restore Active Directory"
  https://techstack-it.blogspot.com/2026/03/how-to-backup-and-restore-active.html
  Safety: this script performs no backup and no restore. Never test
  a restore on production; practise in an isolated lab.
#>
[CmdletBinding()]
param()
@(
  '1. System-state backup of at least one DC per domain'
  '2. Backup stored securely, separate from the DC'
  '3. DSRM password documented in a password vault (not in scripts)'
  '4. Restore type decided: non-authoritative vs authoritative'
  '5. Lab restore tested and timed'
) | ForEach-Object { Write-Output $_ }
