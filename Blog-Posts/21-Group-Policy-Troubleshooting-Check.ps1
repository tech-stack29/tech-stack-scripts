<#
.SYNOPSIS
  Group Policy troubleshooting checks (report-only).
.DESCRIPTION
  Companion for: "Troubleshooting Steps for Group Policy"
  https://techstack-it.blogspot.com/2026/02/troubleshooting-steps-for-group-policy.html
  Safety: gpupdate is not run automatically, so nothing changes.
  Check DNS, time sync, OU placement, security filtering and WMI filters.
#>
[CmdletBinding()]
param()
gpresult.exe /R
gpresult.exe /Scope Computer /v | Select-String -Pattern 'Last time Group Policy was applied|Group Policy was applied from'
Write-Output ('After fixing the cause, run gpupdate /force manually and re-check with gpresult /R.')
