<#
.SYNOPSIS
  Desktop support L1 practice checks (report-only).
.DESCRIPTION
  Companion for: "Desktop Support Engineer L1 Interview Questions"
  https://techstack-it.blogspot.com/2026/02/desktop-support-engineer-l1-interview.html
  Safety: makes no changes. Practise explaining each result.
#>
[CmdletBinding()]
param()
ipconfig.exe /all
Get-Printer -ErrorAction SilentlyContinue | Select-Object Name, PrinterStatus
Get-Service -Name Spooler, Dhcp, Dnscache | Select-Object Name, Status
Write-Output ('Topics: ping, ipconfig, printer spooler, Outlook profile, safe mode, Event Viewer.')
