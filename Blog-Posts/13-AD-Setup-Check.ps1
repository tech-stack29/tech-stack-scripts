<#
.SYNOPSIS
  Active Directory setup verification (report-only).
.DESCRIPTION
  Companion for: "Complete Step-by-Step Guide for Active Directory"
  https://techstack-it.blogspot.com/2026/02/complete-step-by-step-guide-for-active.html
  Safety: makes no changes; it does not promote a domain controller.
#>
[CmdletBinding()]
param()
if (Get-Module -ListAvailable -Name ActiveDirectory) {
  Import-Module ActiveDirectory
  Get-ADForest | Select-Object Name, ForestMode, SchemaMaster
  Get-ADDomain | Select-Object DNSRoot, DomainMode, PDCEmulator
} else {
  Write-Output ('ActiveDirectory module not found. Install RSAT or run on a lab DC.')
}
dcdiag.exe /q
