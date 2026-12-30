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


## Concepts in detail
- **Intune** is cloud MDM/MAM: enrol device -> compliance policy -> configuration profiles -> apps -> Conditional Access uses compliance signal.
- **Autopilot:** modern provisioning, not imaging; hardware hash registered, user signs in, device Entra joins + enrols + gets policies/apps. Modes: user-driven, self-deploying, pre-provisioning.
- **Enrolment routes:** Autopilot, automatic MDM enrolment via Entra join, Company Portal BYOD, Group Policy enrolment for hybrid.
- CNAME auto-discovery for Windows MDM-only enrolment ended 15 Dec 2026 - new setups may need enrolment server URL; enrolled devices unaffected.
- **Compliance vs configuration:** compliance judges health (encryption, OS version, Defender); configuration sets settings. Non-compliant can be blocked by Conditional Access.

## Checks
```powershell
dsregcmd /status
# Intune portal: Devices > check hostname, user, compliance, last check-in
# On device: Settings > Accounts > Access work or school > Info > Sync
```

## Troubleshooting flow
1. Device not in Intune: enrolment completed? Licence assigned? MDM user scope?
2. Policy not applied: assignment group, conflicts, device check-in time, ESP stage stuck (device prep/account setup).
3. App install fails: detection rule, install context user vs system, return codes, Company Portal logs.
4. Compliance fails: read exact setting (BitLocker, firewall, OS build), fix that one, sync, re-evaluate.

## Interview points
- Group Policy vs Intune: on-prem domain settings vs cloud device management anywhere.
- Autopilot flow step by step for a remote joiner.
- Wipe vs retire: wipe removes everything, retire removes company data/management only (BYOD).

## Lab practise
Trial tenant + test VM: enrol, push Wi-Fi/configuration profile, compliance policy, one Win32/Store app, mark non-compliant on purpose and read the reason.

## Common mistakes
- Assigning to all devices without pilot ring; no break-glass/exclusion planning; mixing user/device targeting; trusting success screen without checking portal check-in.
