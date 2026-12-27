<#
.SYNOPSIS
  Read-only check: is this device domain-joined, Entra joined, or both?
.DESCRIPTION
  Companion script for the Tech Stack blog post:
  "Group Policy vs Intune: Which One Should Manage Your Windows Devices?"
  https://techstack-it.blogspot.com/2026/12/group-policy-vs-intune-which-one-should.html
  Safety: report-only. It makes no changes, needs no password and stores
  no credentials. Review the code first and test in a lab.
.EXAMPLE
  .\01-Group-Policy-vs-Intune-Check.ps1
#>
[CmdletBinding()]
param()

$computer = Get-CimInstance -ClassName Win32_ComputerSystem
[PSCustomObject]@{
    ComputerName = $env:COMPUTERNAME
    DomainJoined = $computer.PartOfDomain
    Domain       = $computer.Domain
}

# dsregcmd shows Entra join / Intune enrolment state (read-only).
if (Get-Command dsregcmd.exe -ErrorAction SilentlyContinue) {
    dsregcmd.exe /status | Select-String -Pattern 'AzureAdJoined|DomainJoined|WorkplaceJoined|DeviceAuthStatus'
}

Write-Host 'Group Policy manages domain-joined devices; Intune manages Entra-joined devices. Hybrid devices can receive both - check for policy conflicts.'
