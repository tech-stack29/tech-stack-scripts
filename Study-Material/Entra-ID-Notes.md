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
