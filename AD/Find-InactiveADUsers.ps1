<#
.SYNOPSIS
    Report-only: find enabled AD users who have not logged on recently.
.DESCRIPTION
    AD cleanup step 1 is always a REPORT. This script does NOT disable,
    move or delete any account. Review the CSV, confirm with managers /
    HR, exclude service accounts, then act manually in a change window.

    LastLogonDate is replicated between domain controllers and can lag by
    up to about 14 days, so use a generous threshold (default 90 days).

    Requirements: RSAT ActiveDirectory module, run from a domain-joined
    computer or domain controller with read access to AD.
    Test in a lab first.
.EXAMPLE
    .\Find-InactiveADUsers.ps1 -DaysInactive 90
.EXAMPLE
    .\Find-InactiveADUsers.ps1 -DaysInactive 90 -SearchBase 'OU=Users,DC=contoso,DC=com'
.NOTES
    Tech Stack - Simplifying IT
    Blog: https://techstack-it.blogspot.com/
#>
[CmdletBinding()]
param(
    [int]$DaysInactive = 90,
    [string]$SearchBase,
    [string]$OutputCsv = '.\InactiveADUsers.csv',
    [string[]]$ExcludeSamAccountName = @('krbtgt')
)

Import-Module ActiveDirectory -ErrorAction Stop

$cutoff = (Get-Date).AddDays(-$DaysInactive)
Write-Host "Looking for enabled users with no logon since $cutoff ..." -ForegroundColor Cyan

$params = @{
    Filter     = { Enabled -eq $true }
    Properties = 'LastLogonDate', 'Department', 'Title', 'Manager', 'whenCreated'
}
if ($SearchBase) { $params.SearchBase = $SearchBase }

$inactive = Get-ADUser @params |
    Where-Object {
        $_.SamAccountName -notin $ExcludeSamAccountName -and
        (-not $_.LastLogonDate -or $_.LastLogonDate -lt $cutoff)
    } |
    Select-Object Name, SamAccountName, UserPrincipalName, Department, Title,
                  Enabled, LastLogonDate, whenCreated, DistinguishedName |
    Sort-Object LastLogonDate

$inactive | Format-Table Name, SamAccountName, Department, LastLogonDate -AutoSize
$inactive | Export-Csv -Path $OutputCsv -NoTypeInformation -Encoding UTF8

Write-Host "Found $($inactive.Count) account(s). Report saved to $OutputCsv" -ForegroundColor Green
Write-Warning 'Report only - nothing was disabled or deleted. Verify each account before any cleanup.'
