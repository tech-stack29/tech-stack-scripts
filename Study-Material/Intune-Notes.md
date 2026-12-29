# Microsoft Intune — Revision Notes

## Core idea
Intune manages devices from the cloud: enrolment, configuration profiles, apps, compliance and encryption — for remote and Entra-joined devices where Group Policy cannot reach.
Read: https://techstack-it.blogspot.com/2026/02/microsoft-intune.html

## Group Policy vs Intune
GPO: domain-joined, office network, thousands of settings. Intune: internet-managed, compliance + Conditional Access together. Many companies use both during hybrid move.
Read: https://techstack-it.blogspot.com/2026/12/group-policy-vs-intune-which-one-should.html

## Enrolment flow
Identity first, enrolment second, policies/apps after. Autopilot: user signs in, device joins Entra ID, enrols, receives configuration. Always verify in Intune: correct hostname/user, compliant, baseline policies received. A joined-but-not-enrolled device misses security settings quietly.
Read: https://techstack-it.blogspot.com/2026/12/automation-part-1-new-employee-joins.html

## Admin checks
- Device appears with right user/hostname
- Compliance state and failed settings
- App install status per device
- Encryption reported on
