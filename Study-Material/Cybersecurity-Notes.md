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
