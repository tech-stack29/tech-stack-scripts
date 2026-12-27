<#
.SYNOPSIS
  List FSMO role holders (report-only).
.DESCRIPTION
  Companion for: "FSMO Roles in Active Directory"
  https://techstack-it.blogspot.com/2026/02/fsmo-roles-in-active-directory.html
  Safety: no role transfer or seizure is performed. Seizing a role is
  a last-resort recovery action - never do it while the holder may return.
#>
[CmdletBinding()]
param()
netdom.exe query fsmo
