# Microsoft Entra ID — Revision Notes

## Core idea
Entra ID is cloud identity: users, groups, MFA, Conditional Access and app sign-in for Microsoft 365. AD is on-premises; hybrid sync connects both so one identity works everywhere.

## Join types
- Domain join: trusts office DC, Group Policy applies.
- Entra join: trusts cloud identity, Intune manages, no DC needed at sign-in.
- Hybrid join: both — most complex to troubleshoot.
Check on device: `dsregcmd /status` (AzureAdJoined / DomainJoined).
Read: https://techstack-it.blogspot.com/2026/12/automation-part-1-new-employee-joins.html

## Conditional Access
Signals: user/group, location/IP, device compliance, sign-in risk, app. Decision: allow, block, or require MFA. Start report-only, pilot group, exclude break-glass emergency accounts, check sign-in logs. Needs Entra ID P1/P2.

## Lab practise
Trial tenant, fake users, MFA registration, one Conditional Access policy in report-only first.
Read: https://techstack-it.blogspot.com/2026/03/step-by-step-azure-ad-lab-setup-for.html

## Joiner rule
Least privilege groups, licence by group, temporary password changed at first sign-in, never send passwords in plain email/chat.


## Concepts in detail
- **Entra ID** is cloud identity (formerly Azure AD); **Entra Connect** syncs on-prem AD identities to cloud - sync does not fix messy groups, it syncs the chaos faster.
- **Join types:** Domain join (AD), Entra join (cloud), Entra hybrid join (both). Check with `dsregcmd /status`: AzureAdJoined / DomainJoined YES/NO.
- **MFA:** prefer passkeys/authenticator; SMS/voice MFA retiring from 1 Feb 2027 for most Microsoft-provided cases - find SMS-only users early.
- **Conditional Access:** signals (user, location/IP, device compliance, sign-in risk, app) -> decision (allow, block, require MFA/compliant device). Needs Entra ID P1/P2. Start report-only, exclude break-glass accounts.
- **PIM:** eligible just-in-time privileged roles, activate with MFA + justification + approval + short duration. Global Administrator is unique/standalone, never daily account, two cloud-only break-glass GA accounts.
- **SSO:** SAML (XML, enterprise apps) vs OIDC/OAuth 2.0 (modern apps/APIs, tokens).

## Commands / checks
```powershell
dsregcmd /status
Install-Module Microsoft.Graph
Connect-MgGraph -Scopes "User.Read.All"
Get-MgUser -Top 10
Get-MgAuditLogSignIn -Top 10
```

## Troubleshooting flow
1. Sign-in fails: check account enabled, licence, MFA method, Conditional Access sign-in log result (which policy blocked).
2. Sync errors: Entra Connect health, InvalidHardMatch, duplicate attributes, OU sync scope.
3. New joiner cannot sign in cloud: sync delay first, then licence group, then CA policy.
4. Never lock out all admins: test CA on pilot group, keep break-glass excluded and monitored.

## Interview points
- AD vs Entra ID; hybrid identity why companies use it.
- Conditional Access example for admins: require MFA + compliant device, report-only first.
- Least privilege: narrow role (User Administrator) instead of Global Administrator for password resets.

## Lab practise
Trial tenant only, fake users: create user/group, enable MFA, create CA policy in report-only, read sign-in logs, practise dsregcmd on a test VM.

## Common mistakes
- CA policy applied to all users including break-glass; permanent Global Administrator for daily work; copying access; secrets/passwords in scripts; assuming free tenant has P1/P2 features.
