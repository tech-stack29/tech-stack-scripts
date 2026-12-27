<#
.SYNOPSIS
  Common port numbers reference (prints only).
.DESCRIPTION
  Companion for: "Port Numbers"
  https://techstack-it.blogspot.com/2026/02/port-numbers.html
  Safety: no ports are opened and no firewall rules are changed.
  Only open ports that are needed, and never expose RDP/SMB/LDAP
  directly to the internet.
#>
[CmdletBinding()]
param()
@(
  '53 DNS | 67/68 DHCP | 80 HTTP | 443 HTTPS'
  '88 Kerberos | 389 LDAP | 636 LDAPS | 3268 Global Catalog'
  '445 SMB | 3389 RDP | 25 SMTP | 587 SMTP submission'
  '135 RPC | 137-139 NetBIOS | 161 SNMP | 123 NTP'
) | ForEach-Object { Write-Output $_ }
