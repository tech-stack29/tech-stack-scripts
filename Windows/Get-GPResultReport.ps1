<#
.SYNOPSIS
    Generate a Group Policy HTML report with gpresult (read-only).
.DESCRIPTION
    Runs:  gpresult /h <file> /f
    and also shows a quick summary with:  gpresult /r
    This script does not change any policy. Test in a lab first.
    Note: for full computer policy results, run PowerShell as Administrator.
.EXAMPLE
    .\Get-GPResultReport.ps1
.EXAMPLE
    .\Get-GPResultReport.ps1 -OutputPath C:\Temp\gpresult.html
.NOTES
    Tech Stack - Simplifying IT
    Blog: https://techstack-it.blogspot.com/
#>
[CmdletBinding()]
param(
    [string]$OutputPath = (Join-Path $env:USERPROFILE 'Desktop\gpresult.html')
)

$folder = Split-Path -Path $OutputPath -Parent
if ($folder -and -not (Test-Path -LiteralPath $folder)) {
    New-Item -ItemType Directory -Path $folder -Force | Out-Null
}

Write-Host 'Quick summary (gpresult /r):' -ForegroundColor Cyan
gpresult /r

Write-Host "`nCreating HTML report: $OutputPath" -ForegroundColor Cyan
gpresult /h $OutputPath /f

if ($LASTEXITCODE -eq 0 -and (Test-Path -LiteralPath $OutputPath)) {
    Write-Host 'Report created. Opening it now...' -ForegroundColor Green
    Start-Process $OutputPath
} else {
    Write-Warning 'gpresult did not create the report. Try running PowerShell as Administrator.'
}

<# Useful gpresult commands to try manually:
   gpresult /r                 Summary for the current user and computer
   gpresult /h report.html     Full HTML report
   gpresult /scope:user /r     User policy only
   gpresult /scope:computer /r Computer policy only (Administrator)
   gpupdate /force             Refresh policy (changes policy - use with care)
#>
