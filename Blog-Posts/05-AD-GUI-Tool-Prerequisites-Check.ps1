<#
.SYNOPSIS
  Check prerequisites before building/using an AD GUI tool.
.DESCRIPTION
  Companion for: "Build a GUI Active Directory Tool Using PowerShell"
  https://techstack-it.blogspot.com/2026/03/build-gui-active-directory-tool-using.html
  Safety: report-only. It does not create, modify or delete AD objects.
  Never hard-code passwords in a GUI tool; use the signed-in account.
#>
[CmdletBinding()]
param()
[PSCustomObject]@{
  PowerShellVersion = $PSVersionTable.PSVersion.ToString()
  ActiveDirectoryModule = [bool](Get-Module -ListAvailable -Name ActiveDirectory)
  DomainJoined = (Get-CimInstance Win32_ComputerSystem).PartOfDomain
}
Write-Output 'Install RSAT Active Directory tools if the module is missing, and test in a lab domain first.'
