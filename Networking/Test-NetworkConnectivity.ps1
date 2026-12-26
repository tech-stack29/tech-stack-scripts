<#
.SYNOPSIS
    Read-only network checks: ping, DNS lookup and TCP port test.
.DESCRIPTION
    Helps answer "is it DNS, the network, or the service?" in one run.
    This script changes no settings. Test in a lab first.
    Replace contoso.com with the host you want to test.
.EXAMPLE
    .\Test-NetworkConnectivity.ps1 -ComputerName contoso.com -Port 443
.EXAMPLE
    .\Test-NetworkConnectivity.ps1 -ComputerName dc01.contoso.com -Port 389
    389 = LDAP, 636 = LDAPS, 53 = DNS, 3389 = RDP, 445 = SMB.
.NOTES
    Tech Stack - Simplifying IT
    Blog: https://techstack-it.blogspot.com/
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$ComputerName,
    [int]$Port = 443
)

Write-Host "1) DNS lookup for $ComputerName" -ForegroundColor Cyan
Resolve-DnsName -Name $ComputerName -ErrorAction SilentlyContinue |
    Select-Object Name, Type, IPAddress |
    Format-Table -AutoSize

Write-Host "2) Ping $ComputerName" -ForegroundColor Cyan
# No Select-Object here: ping output properties differ between
# Windows PowerShell 5.1 and PowerShell 7, so show the default table.
Test-Connection -ComputerName $ComputerName -Count 4 -ErrorAction SilentlyContinue |
    Format-Table -AutoSize

Write-Host "3) TCP port $Port on $ComputerName" -ForegroundColor Cyan
$result = Test-NetConnection -ComputerName $ComputerName -Port $Port -WarningAction SilentlyContinue
$result | Select-Object ComputerName, RemoteAddress, RemotePort, TcpTestSucceeded |
    Format-List

if ($result.TcpTestSucceeded) {
    Write-Host "Port $Port is reachable." -ForegroundColor Green
} else {
    Write-Warning "Port $Port did not answer. Check the service, firewall and DNS."
}
