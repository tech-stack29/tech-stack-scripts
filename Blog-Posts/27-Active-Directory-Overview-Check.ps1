<#
.SYNOPSIS
  Active Directory overview check (report-only).
.DESCRIPTION
  Companion for: "Active Directory (AD)"
  https://techstack-it.blogspot.com/2026/02/active-directory-ad.html
  Safety: no AD objects are created, changed or deleted.
#>
[CmdletBinding()]
param()
if (Get-Module -ListAvailable -Name ActiveDirectory) {
  Import-Module ActiveDirectory
  Get-ADForest | Select-Object Name, ForestMode, Domains
  Get-ADDomain | Select-Object DNSRoot, DomainMode, PDCEmulator
  Get-ADDomainController -Filter * | Select-Object HostName, Site, IsGlobalCatalog
} else {
  Write-Output ('ActiveDirectory module not found. Install RSAT or run in a lab domain.')
}
