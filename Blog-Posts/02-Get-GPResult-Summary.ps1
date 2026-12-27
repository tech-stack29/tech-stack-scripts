<#
.SYNOPSIS
  Read-only gpresult summary: which GPOs actually applied?
.DESCRIPTION
  Companion script for: "gpresult /R - Which GPO Actually Applied?"
  https://techstack-it.blogspot.com/2026/12/gpresult-r-which-gpo-actually-applied.html
  Safety: report-only, no changes, no credentials stored. For an HTML
  report see ../Windows/Get-GPResultReport.ps1
#>
[CmdletBinding()]
param()

gpresult.exe /R
Write-Host 'Applied GPOs are listed above; denied/filtered GPOs show the reason they did not apply.'
