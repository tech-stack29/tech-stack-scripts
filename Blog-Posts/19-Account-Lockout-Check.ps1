<#
.SYNOPSIS
  Find locked-out AD accounts (report-only, does not unlock).
.DESCRIPTION
  Companion for: "Account Lockout Troubleshooting"
  https://techstack-it.blogspot.com/2026/02/account-lockout-troubleshooting.html
  Safety: unlocking without finding the source lets the lockout repeat.
  Check event 4740 on the PDC emulator for the caller computer first.
#>
[CmdletBinding()]
param()
if (Get-Module -ListAvailable -Name ActiveDirectory) {
  Import-Module ActiveDirectory
  Search-ADAccount -LockedOut | Select-Object Name, SamAccountName, LockedOut
} else {
  Write-Output ('ActiveDirectory module not found. Install RSAT on an admin/lab PC.')
}
