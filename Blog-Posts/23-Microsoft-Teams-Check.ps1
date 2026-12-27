<#
.SYNOPSIS
  Microsoft Teams client presence check (report-only).
.DESCRIPTION
  Companion for: "Microsoft Teams Detailed Overview"
  https://techstack-it.blogspot.com/2026/02/microsoft-teams-detailed-overview.html
  Safety: no cache is cleared and no settings are changed. Clearing
  the Teams cache signs the user out - do that manually only if needed.
#>
[CmdletBinding()]
param()
Get-Process -Name ms-teams, Teams -ErrorAction SilentlyContinue | Select-Object ProcessName, Id, StartTime
Get-AppxPackage -Name MicrosoftTeams -ErrorAction SilentlyContinue | Select-Object Name, Version
