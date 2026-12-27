<#
.SYNOPSIS
  Microsoft Intune enrolment check (report-only).
.DESCRIPTION
  Companion for: "Microsoft Intune"
  https://techstack-it.blogspot.com/2026/02/microsoft-intune.html
  Safety: device is not enrolled, wiped or retired by this script.
  Remote wipe/retire actions must only be used through the Intune
  portal with approval.
#>
[CmdletBinding()]
param()
dsregcmd.exe /status | Select-String -Pattern 'AzureAdJoined|WorkplaceJoined|DeviceAuthStatus'
Get-Service -Name IntuneManagementExtension -ErrorAction SilentlyContinue | Select-Object Name, Status
