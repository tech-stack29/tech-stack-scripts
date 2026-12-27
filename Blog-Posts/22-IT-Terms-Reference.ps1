<#
.SYNOPSIS
  Important IT terms reference (prints only).
.DESCRIPTION
  Companion for: "Important IT and Computer Related Words"
  https://techstack-it.blogspot.com/2026/02/important-it-computer-related-words.html
  Safety: report-only, makes no changes.
#>
[CmdletBinding()]
param()
@(
  'AD DS - Active Directory Domain Services'
  'DNS - Domain Name System (name to IP)'
  'DHCP - Dynamic Host Configuration Protocol (IP leases)'
  'GPO - Group Policy Object'
  'OU - Organisational Unit'
  'MFA - Multi-Factor Authentication'
  'VPN - Virtual Private Network'
  'RDP - Remote Desktop Protocol (port 3389)'
) | ForEach-Object { Write-Output $_ }
