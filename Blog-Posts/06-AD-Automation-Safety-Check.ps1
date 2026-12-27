<#
.SYNOPSIS
  Safe AD automation starter check (report-only).
.DESCRIPTION
  Companion for: "Active Directory Automation Scripts"
  https://techstack-it.blogspot.com/2026/03/active-directory-automation-scripts.html
  Safety: no AD objects are created, changed or deleted. Before any bulk
  change: test in a lab, use -WhatIf, log results, never store passwords
  in scripts or CSV files.
#>
[CmdletBinding()]
param()
if (Get-Module -ListAvailable -Name ActiveDirectory) {
  Import-Module ActiveDirectory
  Get-ADDomain | Select-Object DNSRoot, DomainMode, PDCEmulator
} else {
  Write-Output ('ActiveDirectory module not found. Install RSAT on a lab/admin PC first.')
}
