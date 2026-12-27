<#
.SYNOPSIS
  Test key AD replication ports to a domain controller (report-only).
.DESCRIPTION
  Companion for: "Active Directory Replication Ports"
  https://techstack-it.blogspot.com/2026/02/active-directory-ad-replication-ports.html
  Safety: connection tests only, no firewall changes. Only open AD
  ports between trusted DCs, never to the internet.
.EXAMPLE
  .\20-AD-Replication-Ports-Check.ps1 -DomainController dc01.lab.local
#>
[CmdletBinding()]
param([Parameter(Mandatory)][string]$DomainController)
foreach ($port in 53, 88, 135, 389, 445, 636, 3268) {
  Test-NetConnection -ComputerName $DomainController -Port $port -WarningAction SilentlyContinue | Select-Object ComputerName, RemotePort, TcpTestSucceeded
}
repadmin.exe /replsummary
