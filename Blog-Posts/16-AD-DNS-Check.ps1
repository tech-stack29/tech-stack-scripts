<#
.SYNOPSIS
  DNS checks for Active Directory (report-only).
.DESCRIPTION
  Companion for: "DNS in Active Directory"
  https://techstack-it.blogspot.com/2026/02/dns-in-active-directory.html
  Safety: lookup only, no DNS records are created or changed.
  AD clients must use internal DNS servers, not public DNS.
#>
[CmdletBinding()]
param([string]$DomainName = $env:USERDNSDOMAIN)
Get-DnsClientServerAddress -AddressFamily IPv4 | Select-Object InterfaceAlias, ServerAddresses
if ($DomainName) {
  Resolve-DnsName -Name "_ldap._tcp.dc._msdcs.$DomainName" -Type SRV -ErrorAction SilentlyContinue
}
