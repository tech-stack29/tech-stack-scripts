<#
.SYNOPSIS
    Create AD users from Excel (saved as CSV) - SAFE sample, preview by default.
.DESCRIPTION
    1. Prepare users in Excel with the columns in sample-users.csv
       (FirstName, LastName, SamAccountName, Department, Title).
    2. In Excel use File > Save As > CSV UTF-8. Never put passwords in Excel/CSV.
    3. Run this script WITHOUT -CreateUsers first: it only previews.
    4. Test in a lab, check the target OU, then run with -CreateUsers.
       You will be prompted securely for one temporary password, and every
       new user must change it at first logon.

    Requirements: RSAT ActiveDirectory module and permission to create
    users in the target OU. Replace contoso.com and the OU with your values.
.EXAMPLE
    .\Import-ADUsersFromCsv-Sample.ps1 -CsvPath .\sample-users.csv
    Preview only - creates nothing.
.EXAMPLE
    .\Import-ADUsersFromCsv-Sample.ps1 -CsvPath .\users.csv -CreateUsers -WhatIf
    Shows exactly what would be created, still creates nothing.
.NOTES
    Tech Stack - Simplifying IT
    Blog: https://techstack-it.blogspot.com/
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
param(
    [Parameter(Mandatory)]
    [string]$CsvPath,
    [string]$Domain = 'contoso.com',
    [string]$TargetOU = 'OU=Users,DC=contoso,DC=com',
    [switch]$CreateUsers
)

Import-Module ActiveDirectory -ErrorAction Stop

$users = Import-Csv -Path $CsvPath
$required = 'FirstName', 'LastName', 'SamAccountName', 'Department', 'Title'
foreach ($column in $required) {
    if ($column -notin $users[0].PSObject.Properties.Name) {
        throw "CSV is missing the '$column' column. See sample-users.csv."
    }
}

$tempPassword = $null
if ($CreateUsers -and -not $WhatIfPreference) {
    $tempPassword = Read-Host 'Temporary password for new users (must meet domain policy)' -AsSecureString
}

foreach ($row in $users) {
    if ($row.SamAccountName -notmatch '^[A-Za-z0-9._-]+$') {
        Write-Warning "Skipping invalid SamAccountName: $($row.SamAccountName)"
        continue
    }
    $existing = Get-ADUser -Filter "SamAccountName -eq '$($row.SamAccountName)'" -ErrorAction SilentlyContinue
    if ($existing) {
        Write-Warning "Skipping $($row.SamAccountName) - already exists."
        continue
    }

    $newUser = @{
        Name                  = "$($row.FirstName) $($row.LastName)"
        GivenName             = $row.FirstName
        Surname               = $row.LastName
        SamAccountName        = $row.SamAccountName
        UserPrincipalName     = "$($row.SamAccountName)@$Domain"
        Department            = $row.Department
        Title                 = $row.Title
        Path                  = $TargetOU
        Enabled               = $true
        ChangePasswordAtLogon = $true
    }

    if (-not $CreateUsers) {
        Write-Host "[PREVIEW] Would create $($newUser.Name) ($($newUser.UserPrincipalName)) in $TargetOU"
        continue
    }
    if ($PSCmdlet.ShouldProcess($newUser.UserPrincipalName, 'Create AD user')) {
        New-ADUser @newUser -AccountPassword $tempPassword
        Write-Host "Created $($newUser.UserPrincipalName)" -ForegroundColor Green
    }
}

if (-not $CreateUsers) {
    Write-Host 'Preview only - nothing was created. Re-run with -CreateUsers after lab testing.' -ForegroundColor Yellow
}
