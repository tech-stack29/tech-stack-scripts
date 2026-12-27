<#
.SYNOPSIS
  Safe Windows health checks (report-only versions).
.DESCRIPTION
  Companion for: "Hidden CMD Commands That Can Fix Your PC"
  https://techstack-it.blogspot.com/2026/03/hidden-cmd-commands-that-can-fix-your.html
  Safety: this file only reports. Repair commands such as sfc /scannow
  and DISM /RestoreHealth change system files - run them manually,
  as administrator, after a backup/restore point. They are not run here.
#>
[CmdletBinding()]
param()
Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, OsBuildNumber
Get-PSDrive -Name C | Select-Object Used, Free
Write-Output ('Manual repair options (not run by this script): sfc /scannow ; DISM /Online /Cleanup-Image /RestoreHealth ; chkdsk C: /scan')
