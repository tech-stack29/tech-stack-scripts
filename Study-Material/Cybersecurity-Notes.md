# Cybersecurity — Revision Notes

## Phishing types
Phishing: mass fake mail. Spear phishing: personalised to one person/team. Whaling: targets CEO/CFO for large payment or sensitive data. Red flags: urgency, secrecy, authority.
Defence: check sender address, verify payment changes on a known number, open official site directly, MFA/passkeys, report to IT.

## Identity defence
- MFA everywhere, passkeys preferred; SMS/voice is weakest.
- Least privilege: narrow role, just-in-time elevation, break-glass accounts monitored.
- Conditional Access: risky sign-in → MFA or block.
- Clean AD groups before syncing to cloud — sync copies the mess too.

## Account lockout as a security signal
Repeated lockouts can mean attack or a stale saved password. Find source device first, do not just unlock repeatedly.
Read: https://techstack-it.blogspot.com/2026/02/account-lockout-troubleshooting.html

## Safe automation
Preview/WhatIf, exclude admin/service/break-glass accounts, export target list, confirmation before destructive action, audit log. Never one shared password for bulk resets.
Read: https://techstack-it.blogspot.com/2026/03/active-directory-automation-scripts.html

## Terms revision
https://techstack-it.blogspot.com/2026/02/important-it-computer-related-words.html


## Concepts in detail
- **Phishing types:** phishing (mass), spear phishing (targeted person/team), whaling (CEO/CFO executives), BEC (business email compromise, payment fraud). Red flags: urgency + secrecy + authority.
- **MFA vs 2FA:** 2FA is two factors; MFA is two or more factor types (know/have/are). Passkeys resist phishing better than SMS codes.
- **Hashing vs salting:** hash is one-way fingerprint; salt is unique random value per password so identical passwords store differently. Hashing is not encryption.
- **Red vs Blue vs Purple:** Red attacks (authorised), Blue defends/detects, Purple works together to improve detection.
- **Email security:** SPF (allowed senders), DKIM (signature), DMARC (policy + reporting) - all three together stop spoofing.
- **Endpoint:** antivirus vs EDR (behaviour detection/response) vs XDR (across email/identity/device/cloud).

## Checks / habits
```powershell
Get-MpComputerStatus
# Check sender address, not display name; verify payment changes on known number
# Report phishing to IT/Security, do not reply or click
```

## Troubleshooting / incident flow
1. Suspicious mail clicked: disconnect from network if instructed, inform IT immediately, reset password from clean device, revoke sessions, check mailbox rules.
2. Account lockouts spike: possible password spray - check source, enforce MFA, review sign-in logs.
3. Patch critical exploited CVEs first (CISA KEV list), keep management interfaces off internet, check logs for unknown changes.

## Interview points
- How you handle a phishing report step by step.
- Least privilege + MFA + patching as basic controls, with one example each.
- Difference vulnerability vs threat vs risk.

## Lab practise
Defensive only, fake data: check SPF/DKIM/DMARC records of a test domain with nslookup TXT, practise header reading on sample mail, enable MFA/passkey on test account.

## Common mistakes
- Approving payment/bank changes from email alone; reusing passwords; disabling MFA for convenience; exposing RDP/management to internet; promising or downloading unknown 'free PDF' tools.
