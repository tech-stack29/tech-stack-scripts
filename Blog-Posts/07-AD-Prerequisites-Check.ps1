<#
.SYNOPSIS
  Mandatory prerequisites check before AD work (report-only).
.DESCRIPTION
  Companion for: "Mandatory Prerequisites and Checks"
  https://techstack-it.blogspot.com/2026/03/mandatory-prerequisites-and-checks.html
  Safety: makes no changes. Confirm backup, time sync, DNS and FSMO
  health before promotion, demotion or schema changes.
#>
[CmdletBinding()]
param()
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version
Get-NetIPConfiguration | Select-Object InterfaceAlias, IPv4Address, DNSServer
w32tm.exe /query /status
Write-Output ('Check: verified backup, correct DNS, healthy replication (repadmin /replsummary) and a lab test plan.')
