<#
.SYNOPSIS
  Windows Server lab readiness check (report-only).
.DESCRIPTION
  Companion for: "Windows Server Lab Manual"
  https://techstack-it.blogspot.com/2026/03/windows-server-lab-manual.html
  Safety: lab use only, makes no changes. Use isolated lab networking,
  snapshots and lab-only passwords - never production credentials.
  Full download: ../Labs/Windows-Server-Lab-Manual.md
#>
[CmdletBinding()]
param()
Get-CimInstance Win32_ComputerSystem | Select-Object Name, Domain, PartOfDomain
Get-NetIPConfiguration | Select-Object InterfaceAlias, IPv4Address, DNSServer
Get-Service -Name DNS, DHCPServer, NTDS -ErrorAction SilentlyContinue | Select-Object Name, Status
