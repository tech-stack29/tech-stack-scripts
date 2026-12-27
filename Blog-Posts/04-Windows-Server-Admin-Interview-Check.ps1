<#
.SYNOPSIS
  Read-only server facts to practise Windows Server admin interview topics.
.DESCRIPTION
  Companion for: "Top Windows Server Admin Interview Questions"
  https://techstack-it.blogspot.com/2026/03/top-windows-server-admin-interview-q.html
  Safety: report-only, no changes, no credentials stored.
#>
[CmdletBinding()]
param()
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, BuildNumber, LastBootUpTime
Get-Service -Name DNS, DHCPServer, NTDS, Netlogon -ErrorAction SilentlyContinue | Select-Object Name, Status
Write-Output 'Practise explaining: AD DS, DNS, DHCP, Group Policy, FSMO roles and backup/restore.'
