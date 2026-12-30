# AI Governance — Revision Notes

AI governance = the rules, roles and checks that let a company use AI safely: what data, which tools, who approves, how actions are logged, and how risk is reviewed. Governance is not "block all AI" — it is "use AI with guardrails".

## Concepts in detail
- **AI inventory:** List every AI tool/agent in use — owner, purpose, data it can access, vendor, users. You cannot govern what you do not know exists.
- **Shadow AI:** Employees using unapproved AI tools with company data. Risk: data leakage, no retention control, no audit. Defence: approved tool list, easy approved alternative, training, discovery (see below), block only with a usable replacement.
- **Risk tiers:** Low (drafting public text), Medium (internal documents, ticket summaries), High (HR/finance data, automated account/device changes, customer decisions). Higher tier = stronger approval, logging, human review.
- **Acceptable Use Policy (AUP):** One page, plain words: approved tools, data allowed/not allowed, never paste passwords/keys/personal data, verify output, disclose AI use where required, report mistakes.
- **Data classification first:** Public / Internal / Confidential / Highly Confidential. AI rules follow the label. Microsoft Purview sensitivity labels + DLP help mark and protect data before Copilot/AI can surface it.
- **Microsoft Purview for AI:** Sensitivity labels, Data Loss Prevention (DLP), retention, eDiscovery/audit and AI hub-style reporting help answer: what data can Copilot reach, who shared it, was a policy triggered? Verify current Purview features/licensing in Microsoft Learn before promising a control.
- **Oversharing clean-up:** Copilot respects existing permissions. Old "Everyone" shares and broad groups become visible through AI search. Fix sharing, labels and access reviews before wide AI rollout.
- **Human in the loop:** A person approves risky actions — sending mail, closing tickets, resetting accounts, granting access, deleting data. AI recommends; human decides; system logs both.
- **Agent identity & least privilege:** Every agent gets its own identity, narrow permissions, no shared admin account, never Global Administrator for a support agent. Short-lived access, approval for elevation, audit every action.
- **Evaluation & monitoring:** Test set of real questions, accuracy/safety scoring, drift checks, user feedback, incident process when AI gives harmful/wrong output.
- **Frameworks (know the names):** NIST AI Risk Management Framework (Govern, Map, Measure, Manage), ISO/IEC 42001 AI management system, EU AI Act risk-based approach. Use them as structure; verify current legal duties for your country/sector — do not quote fines/dates from memory.
- **Vendor questions:** Where is data stored, is it used to train models, retention/deletion, subprocessors, security certifications, audit logs, admin controls, exit/export.

## Governance flow for a new AI use case
1. Request: purpose, users, data, expected benefit.
2. Classify data and risk tier; check approved-tool list.
3. Security/privacy review: permissions, labels/DLP, retention, vendor terms.
4. Pilot with fake/limited data, small group, success measures.
5. Train users (AUP + examples), enable logging.
6. Approve, review on a schedule, retire agents/tools no longer needed.

## Checks / habits
```text
- Is the tool approved and in the AI inventory, with a named owner?
- What data can it read — and should it read all of that?
- Labels/DLP applied? Oversharing cleaned? Access review done?
- Human approval before write/send/delete/grant actions?
- Audit log: who asked, what AI suggested, who approved, what changed?
- Test set passed? Incident/reporting route known to users?
```

## Troubleshooting governance problems
1. **Users bypass approved tool:** Approved tool is slow/missing a feature. Fix usability and training; publish clear allowed examples, not only bans.
2. **Copilot surfaces sensitive file:** Check file permissions and label first, restrict sharing, apply DLP, then re-test with a normal user account.
3. **Agent acted without approval:** Disable/pause agent, review audit log, reduce permissions, add approval step, re-pilot.
4. **No one owns an AI tool:** Assign owner or retire it. Orphan agents with access are a security finding.
5. **AI output used in a decision without checking:** Require source links, reviewer sign-off for high-tier use, record the decision basis.

## Interview points
- Define AI governance and shadow AI with one example each.
- How Purview labels/DLP + permission clean-up prepare a tenant for Copilot.
- Risk tiers and human-in-the-loop for an IT support agent.
- Why an agent must never be Global Administrator.
- Your checklist before approving a new AI tool.

## Lab practise
Fake data only: write a one-page AI AUP; inventory 5 sample tools with risk tiers; label sample documents Public/Internal/Confidential; design approval flow for a password-reset agent (verify identity, approval, audit, never reveal passwords).

## Common mistakes
- Rolling out Copilot before fixing oversharing; policy with no approved alternative; no owner/inventory; agents with broad permanent access; no logging; treating vendor "AI-powered" claims as security proof.

Blog: https://techstack-it.blogspot.com/
Scripts: https://github.com/tech-stack29/tech-stack-scripts
