<#
.SYNOPSIS
  Microsoft Entra ID (Azure AD) lab device check (report-only).
.DESCRIPTION
  Companion for: "Step-by-Step Azure AD Lab Setup"
  https://techstack-it.blogspot.com/2026/03/step-by-step-azure-ad-lab-setup-for.html
  Safety: lab tenant only, no changes, no passwords stored.
  Enable MFA on lab admin accounts. Full download:
  ../Labs/Entra-ID-Lab-Setup.md
#>
[CmdletBinding()]
param()
dsregcmd.exe /status | Select-String -Pattern 'AzureAdJoined|DomainJoined|WorkplaceJoined'
Write-Output ('Use a separate lab tenant and lab-only users; never practise on a production tenant.')
