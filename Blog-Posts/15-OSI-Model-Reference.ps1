<#
.SYNOPSIS
  OSI model 7 layers reference with a matching check (prints only).
.DESCRIPTION
  Companion for: "OSI Model and Its 7 Layers Explained"
  https://techstack-it.blogspot.com/2026/02/osi-model-and-its-7-layers-explained.html
  Safety: report-only, makes no network changes.
#>
[CmdletBinding()]
param()
@(
  '7 Application  - HTTP, DNS, SMTP'
  '6 Presentation - TLS, encoding'
  '5 Session      - sessions, RPC'
  '4 Transport    - TCP, UDP, ports'
  '3 Network      - IP, routing, ping'
  '2 Data Link    - MAC, switches'
  '1 Physical     - cables, Wi-Fi radio'
) | ForEach-Object { Write-Output $_ }
Get-NetAdapter | Select-Object Name, Status, LinkSpeed
