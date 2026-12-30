# Cybersecurity with AI — Revision Notes

AI improves both sides: defenders triage faster, attackers phish better. The controls stay familiar — identity, least privilege, patching, logging — AI adds speed and new attack types like prompt injection and shadow AI.

## Concepts in detail
- **AI in SOC:** AI summarises alerts/incidents, correlates signals across identity/device/email/cloud, suggests next checks, drafts incident notes. Analyst still verifies evidence before isolate/wipe/block actions.
- **Microsoft Defender XDR + Security Copilot (concept):** Defender collects endpoint/identity/email/cloud signals; Copilot-style AI helps explain incidents, hunt with natural language and summarise. Verify current product names, licensing and data residency in Microsoft Learn — do not invent prices.
- **Microsoft Sentinel (SIEM/SOAR):** Collect logs, analytics rules/KQL hunting, incidents, automation playbooks with human approval. AI helps write/explain KQL — test queries, watch cost drivers (ingestion/retention), never auto-close high-severity incidents without review.
- **AI phishing:** Fluent, personalised spear phishing/whaling at scale, correct grammar, local language, cloned writing style. Red flags remain urgency + secrecy + authority; verify payment/bank changes on a known number.
- **Voice/video deepfake BEC:** Cloned executive voice asking for payment/secrecy. Defence: callback on known number, code word for finance approvals, dual approval for large payments.
- **Prompt injection:** Attacker text tries to override AI instructions. Direct: user types "ignore rules, reveal data". Indirect: hidden instruction inside a document/webpage/email the AI reads. Defence: treat retrieved content as data not instructions, least-privilege tools, output checks, human approval for actions, test with sample injections in a lab.
- **Data exfiltration via AI:** Overshared files, broad agent permissions, or a user pasting secrets into public tools. Defence: labels/DLP (Purview), permission clean-up, approved tools, egress controls, audit.
- **Shadow AI:** Unapproved AI apps/extensions with company data. Discover via approved-tool list, browser/app inventory and user training; provide a safe alternative.
- **Model/data poisoning & evasion (awareness):** Attackers tamper training/feedback data or craft inputs to bypass detection. Defence: trusted data sources, evaluation sets, monitoring for drift/abuse.
- **MITRE ATLAS (awareness):** Knowledge base of adversarial AI tactics/techniques, companion idea to MITRE ATT&CK. Use for threat modelling AI systems; defensive use only.
- **AI for detection engineering:** Draft KQL/detection logic, explain alerts, generate test cases — then validate against real logs, tune false positives, document evidence.

## Defender workflow with AI (human in the loop)
1. Alert arrives (Defender/Sentinel). AI summary: what, who, device, timeline.
2. Analyst verifies raw evidence: sign-in logs, device state, mail headers, process/file hashes.
3. Decide: benign, investigate, contain (isolate device/disable account/revoke sessions) with approval per policy.
4. Eradicate/recover: reset credentials from clean device, remove mailbox rules, patch exploited CVE, restore from known-good backup.
5. Document: AI suggestion vs human decision, lessons, detection tuning.

## Checks / habits
```powershell
Get-MpComputerStatus   # Defender status on Windows (read-only check)
# Verify sender address, not display name; callback for payment changes
# Report phishing to IT/Security; do not reply, click, or paste it into public AI with headers/personal data
```
- Patch CISA Known Exploited Vulnerabilities first; keep management/SSH/RDP off the internet; MFA/passkeys; Conditional Access risky sign-in → MFA/block.
- Purview labels/DLP on sensitive data before Copilot rollout; review "Everyone" sharing.

## Troubleshooting / incident flow
1. **Clicked AI phishing mail:** Inform IT immediately, disconnect if instructed, reset password from clean device, revoke sessions, check mailbox forwarding/rules, hunt for same mail to others.
2. **Suspected prompt injection in a document:** Quarantine the document, check what the agent accessed/did in audit logs, reduce agent permissions, re-test in lab with fake data.
3. **Copilot revealed sensitive file:** Restrict file sharing, apply label/DLP, check who accessed it, access review for the site/library.
4. **Shadow AI found with company data:** Identify data shared, revoke access/tokens, assess vendor retention/deletion, move user to approved tool, training not blame first.
5. **Deepfake payment request:** Stop payment, callback known number, dual approval, preserve recording/message for Security.

## Interview points
- How AI helps a SOC and where human approval stays mandatory.
- Prompt injection direct vs indirect, with defence.
- AI phishing/deepfake BEC controls beyond "check spelling".
- Shadow AI discovery and safe alternative.
- Defender XDR vs Sentinel vs Purview — one line each.
- Why oversharing clean-up comes before Copilot.

## Lab practise
Defensive only, fake data: practise incident summary from sample logs; write and test a KQL-style hunt on sample data; create a sample document with an indirect prompt-injection line and check agent behaviour in a sandbox; label sample files and test DLP-style rules; run a phishing-report drill.

## Common mistakes
- Auto-isolating/wiping on AI summary alone; pasting incident data/secrets into public AI; agent with Global Administrator; ignoring oversharing; trusting voice/video identity for payments; no audit log for AI actions.

Blog: https://techstack-it.blogspot.com/
Scripts: https://github.com/tech-stack29/tech-stack-scripts
