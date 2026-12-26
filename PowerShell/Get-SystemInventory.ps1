<#
.SYNOPSIS
    Read-only system inventory for a Windows computer.
.DESCRIPTION
    Shows computer name, OS, RAM, serial number, IP addresses and free disk space.
    This script changes nothing. Test in a lab first.
.EXAMPLE
    .\Get-SystemInventory.ps1
.EXAMPLE
    .\Get-SystemInventory.ps1 -OutputCsv .\inventory.csv
.NOTES
    Tech Stack - Simplifying IT
    Blog: https://techstack-it.blogspot.com/
#>
[CmdletBinding()]
param(
    [string]$OutputCsv
)

$os   = Get-CimInstance -ClassName Win32_OperatingSystem
$cs   = Get-CimInstance -ClassName Win32_ComputerSystem
$bios = Get-CimInstance -ClassName Win32_BIOS
$ip   = (Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue |
         Where-Object { $_.IPAddress -notlike '169.254*' } |
         Select-Object -ExpandProperty IPAddress) -join ', '

$summary = [pscustomobject]@{
    ComputerName = $env:COMPUTERNAME
    User         = $env:USERNAME
    Domain       = $cs.Domain
    OS           = $os.Caption
    OSVersion    = $os.Version
    Manufacturer = $cs.Manufacturer
    Model        = $cs.Model
    SerialNumber = $bios.SerialNumber
    'RAM (GB)'   = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)
    IPv4         = $ip
    LastBoot     = $os.LastBootUpTime
}

$summary | Format-List

Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{ Name = 'Size (GB)'; Expression = { [math]::Round($_.Size / 1GB, 2) } },
        @{ Name = 'Free (GB)'; Expression = { [math]::Round($_.FreeSpace / 1GB, 2) } } |
    Format-Table -AutoSize

if ($OutputCsv) {
    $summary | Export-Csv -Path $OutputCsv -NoTypeInformation -Encoding UTF8
    Write-Host "Saved to $OutputCsv" -ForegroundColor Green
}
