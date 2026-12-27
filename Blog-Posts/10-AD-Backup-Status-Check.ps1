<#
.SYNOPSIS
  Check last AD system-state backup status (report-only).
.DESCRIPTION
  Companion for: "AD Backup and Restore Steps Flowchart"
  https://techstack-it.blogspot.com/2026/03/ad-backup-restore-steps-flowchart.html
  Safety: no backup or restore is started. Restores are high-risk:
  follow Microsoft guidance, use DSRM only in a planned recovery.
#>
[CmdletBinding()]
param()
repadmin.exe /showbackup
Write-Output ('Confirm a recent, tested system-state backup exists before any AD change.')
