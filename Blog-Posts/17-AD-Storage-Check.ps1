<#
.SYNOPSIS
  Check disk space where AD data (NTDS/SYSVOL) usually lives.
.DESCRIPTION
  Companion for: "Storage in Active Directory"
  https://techstack-it.blogspot.com/2026/02/storage-in-active-directory.html
  Safety: report-only. Never move or delete NTDS.dit or SYSVOL files
  manually; use supported AD procedures and a verified backup.
#>
[CmdletBinding()]
param()
Get-PSDrive -PSProvider FileSystem | Select-Object Name, Used, Free
Get-Service -Name NTDS, DFSR, Netlogon -ErrorAction SilentlyContinue | Select-Object Name, Status
