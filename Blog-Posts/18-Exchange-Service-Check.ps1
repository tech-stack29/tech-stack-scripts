<#
.SYNOPSIS
  Microsoft Exchange service status check (report-only).
.DESCRIPTION
  Companion for: "Microsoft Exchange Server Overview"
  https://techstack-it.blogspot.com/2026/02/microsoft-exchange-server-overview.html
  Safety: no services are started/stopped and no mailbox data is read.
  Keep Exchange patched; never expose admin interfaces to the internet.
#>
[CmdletBinding()]
param()
Get-Service -Name MSExchangeIS, MSExchangeTransport, MSExchangeADTopology -ErrorAction SilentlyContinue | Select-Object Name, Status
Write-Output ('No Exchange services found means this is not an Exchange server, which is expected on most PCs.')
