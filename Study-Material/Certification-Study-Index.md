# Tech Stack Certification Study Material — Index and Notes

One place to plan certification study for IT support, Microsoft, cloud, security, networking, service management, AI, prompt engineering and AI project management roles.

**Golden rules**

1. Always download the current official exam skills outline / blueprint first. Domains and weightings change — this index is a study map, not a replacement for the official outline.
2. Use official vendor resources only for exam facts: Microsoft Learn, CompTIA, AWS Skill Builder, Google, PeopleCert, Broadcom/VMware, Cisco, PMI, Anthropic/Claude Academy, IBM and DeepLearning.AI. No exam dumps — they break vendor rules, can cancel your certification, and teach wrong answers. Separate a **proctored exam certification** from a **course completion certificate/badge** — they are not the same credential.
3. Practise in a lab or trial tenant with fake users only. Never learn on production. Snapshot is not backup.
4. Study loop for every exam: official outline → learn one domain → lab practise → official practice questions → weak-topic revision → mock under time → book exam only when mocks are consistently passing.
5. After passing, connect it to interviews: explain one lab you built and one problem you fixed for each domain. See [Interview Q&A Notes](Interview-QA-Notes.md).

**Suggested order by career path**

- IT support / desktop: Google IT Support or CompTIA A+ → MS-900 → MD-102 → Network+ → Security+
- Microsoft admin: MS-900 → AZ-900 → MD-102 → AZ-104 → SC-300
- Security / SOC: SC-900 → Security+ → SC-200 → AZ-500 or SC-300
- Cloud: AZ-900 or AWS Cloud Practitioner → AZ-104 → AZ-500
- Networking: Network+ → CCNA
- Service desk / ITSM: ITIL Foundation alongside any technical cert
- AI projects / AI governance: SC-900 → AI + AI Governance notes → PMI-CPMAI (for leading AI initiatives, not building models)
- AI user / prompt engineering: Claude 101 or Google Prompting Essentials → AI Fluency → vendor AI fundamentals (AI-901, AWS AI Practitioner, or Google Generative AI Leader)
- AI builder / developer: Python basics → DeepLearning.AI Generative AI with Large Language Models or IBM Generative AI Engineering → Microsoft AI-103 (Azure) or Claude API/MCP courses

---

## Microsoft AZ-900 — Azure Fundamentals

- **Level / for:** Beginner. Anyone starting cloud; good first Microsoft cert.
- **Domains:** Cloud concepts (IaaS/PaaS/SaaS, CapEx vs OpEx, shared responsibility); Azure architecture and services (regions, availability zones, resource groups, compute, networking, storage, databases); Azure management and governance (Entra ID, RBAC, Policy, cost management, Azure Monitor, Advisor).
- **Study plan (2–3 weeks, 1 hr/day):** Week 1 cloud concepts + core services with the free Azure account. Week 2 identity, governance, cost. Final days: Microsoft Learn practice assessment repeatedly until weak areas are clear.
- **Official resources:** https://learn.microsoft.com/en-us/credentials/certifications/azure-fundamentals/ and the free AZ-900 learning paths on Microsoft Learn.
- **Lab practise:** Create a free Azure account with a spending alert; deploy one VM, one storage account and one resource group; apply a tag and a budget alert; delete everything after.
- **Interview link:** Explain IaaS vs PaaS vs SaaS with one real example each; see [Entra ID Notes](Entra-ID-Notes.md).

## Microsoft SC-900 — Security, Compliance and Identity Fundamentals

- **Level / for:** Beginner. Security awareness for all IT roles.
- **Domains:** Security, compliance and identity concepts (Zero Trust, shared responsibility, encryption, hashing); Microsoft Entra ID (authentication, MFA, Conditional Access, identity protection, PIM concepts); Microsoft security solutions (Defender family, Sentinel); Microsoft compliance solutions (Purview, sensitivity labels, DLP, insider risk).
- **Study plan (2 weeks):** Learn identity first, then Defender/Sentinel, then Purview. Map every product to "what problem does it solve".
- **Official resources:** https://learn.microsoft.com/en-us/credentials/certifications/security-compliance-identity-fundamentals/
- **Lab practise:** In a trial tenant, turn on MFA for a fake user, create a report-only Conditional Access policy, label a test document with a sensitivity label.
- **Interview link:** Zero Trust in one line; MFA vs 2FA; see [Cybersecurity Notes](Cybersecurity-Notes.md) and [AI Governance Notes](AI-Governance-Notes.md).

## Microsoft MS-900 — Microsoft 365 Fundamentals

- **Level / for:** Beginner. Microsoft 365 support and sales/admin roles.
- **Domains:** Microsoft 365 apps and services (Teams, Exchange, SharePoint, OneDrive, Intune); security, compliance, privacy and trust (Defender, Purview, Entra ID); Microsoft 365 pricing, licensing and support (plans, licence assignment, service health).
- **Study plan (2 weeks):** Use a Microsoft 365 trial tenant daily: create users, assign licences, check service health. Learn licence differences by scenario, not by memorising tables.
- **Official resources:** https://learn.microsoft.com/en-us/credentials/certifications/microsoft-365-fundamentals/
- **Lab practise:** Trial tenant: create fake users/groups, assign licences, set up Teams and SharePoint permissions, check the admin centre reports.
- **Interview link:** Which licence for which user type and why; see [Intune Notes](Intune-Notes.md).

## Microsoft MD-102 — Endpoint Administrator

- **Level / for:** Associate. Intune / modern desktop admins. Replaces the old MD-100/MD-101 path.
- **Domains:** Deploy Windows (Autopilot, provisioning, upgrade); manage identity and compliance (Entra join, Conditional Access, compliance policies); manage, maintain and protect devices (Intune configuration, apps, updates, Defender, BitLocker); manage applications (Win32, Microsoft Store, app protection).
- **Study plan (4–6 weeks):** Needs hands-on Intune. Week 1–2 deployment/Autopilot, week 3 compliance + Conditional Access, week 4 apps/updates/security, then practice assessments and troubleshooting scenarios.
- **Official resources:** https://learn.microsoft.com/en-us/credentials/certifications/endpoint-administrator/
- **Lab practise:** Intune trial tenant + one test VM: Autopilot-style enrolment, compliance policy, configuration profile, Win32 app deployment, update ring, remote wipe vs retire on the test device only.
- **Interview link:** Enrolment failure troubleshooting flow; see [Intune Notes](Intune-Notes.md) and [Windows Notes](Windows-Notes.md).

## Microsoft AZ-104 — Azure Administrator

- **Level / for:** Associate. The core Azure admin cert; needs real Azure practise.
- **Domains:** Manage Azure identities and governance (Entra ID, RBAC, Policy, subscriptions); implement and manage storage; deploy and manage compute (VMs, App Service, containers); configure and manage virtual networking (VNet, NSG, DNS, load balancing, VPN); monitor and maintain resources (Monitor, Backup, Site Recovery).
- **Study plan (6–8 weeks):** One domain per week with labs, then two weeks of scenario practice. Learn Azure CLI/PowerShell basics alongside the portal.
- **Official resources:** https://learn.microsoft.com/en-us/credentials/certifications/azure-administrator/
- **Lab practise:** Build a small landing zone: VNet with subnets and NSGs, two VMs, storage with lifecycle rules, RBAC for a fake user, Azure Policy deny rule, backup vault and a restore test. Set budget alerts; delete after.
- **Interview link:** NSG vs firewall, RBAC least privilege, backup vs snapshot; see [Networking Notes](Networking-Notes.md).

## Microsoft SC-300 — Identity and Access Administrator

- **Level / for:** Associate. Entra ID identity admins.
- **Domains:** Implement an identity management solution (users, groups, administrative units, external identities); implement authentication and access management (MFA, SSPR, Conditional Access, identity protection); plan and implement workload identities (app registrations, managed identities, service principals); plan and implement identity governance (entitlement management, access reviews, PIM).
- **Study plan (4–6 weeks):** Identity basics → Conditional Access deep dive → workload identities → governance/PIM. Practise every policy in report-only first.
- **Official resources:** https://learn.microsoft.com/en-us/credentials/certifications/identity-and-access-administrator/
- **Lab practise:** Trial tenant: Conditional Access policies with break-glass exclusion, PIM eligible assignment for a fake admin, access review, app registration with least-privilege permissions.
- **Interview link:** PIM just-in-time vs permanent admin; Conditional Access lockout prevention; see [Entra ID Notes](Entra-ID-Notes.md).

## Microsoft SC-200 — Security Operations Analyst

- **Level / for:** Associate. SOC analysts using Defender XDR and Sentinel.
- **Domains:** Mitigate threats using Microsoft Defender XDR (incidents, hunting, Defender for Endpoint/Office/Identity); mitigate threats using Microsoft Defender for Cloud; mitigate threats using Microsoft Sentinel (connectors, analytics rules, KQL hunting, playbooks/automation).
- **Study plan (5–7 weeks):** Defender XDR first, then Sentinel, KQL every day in small doses. Learn the incident lifecycle: detect → triage → investigate → respond → lessons learned.
- **Official resources:** https://learn.microsoft.com/en-us/credentials/certifications/security-operations-analyst/
- **Lab practise:** Use Microsoft's free lab/demo tenants where available; write KQL queries (where, project, summarize, join) on sample data; build one analytics rule and one playbook with human approval.
- **Interview link:** Phishing incident flow from alert to purge; see [Cybersecurity with AI Notes](Cybersecurity-with-AI-Notes.md).

## Microsoft AZ-500 — Azure Security Engineer

- **Level / for:** Associate (advanced). Azure security specialists; AZ-104 knowledge expected.
- **Domains:** Manage identity and access (Entra ID, PIM, Conditional Access for Azure); secure networking (NSG, Azure Firewall, Private Link, DDoS); secure compute, storage and databases (encryption, Key Vault, Defender for Cloud); manage security operations (Monitor, Sentinel integration, governance/Policy).
- **Study plan (6–8 weeks after AZ-104):** Map each AZ-104 service to "how do I secure it". Key Vault, private endpoints and Defender for Cloud recommendations are high value.
- **Official resources:** https://learn.microsoft.com/en-us/credentials/certifications/azure-security-engineer/
- **Lab practise:** Secure the AZ-104 lab: Key Vault with managed identity, private endpoint for storage, Azure Firewall rules, Defender for Cloud secure score improvements, Policy compliance dashboard.
- **Interview link:** Public endpoint vs Private Link; secrets in Key Vault vs code; see [Cybersecurity Notes](Cybersecurity-Notes.md).

---

## CompTIA A+

- **Level / for:** Entry. Desktop/helpdesk foundation. Two exams (Core 1 and Core 2).
- **Domains:** Core 1 — mobile devices, networking basics, hardware, virtualisation/cloud, hardware/network troubleshooting. Core 2 — operating systems, security, software troubleshooting, operational procedures.
- **Study plan (6–10 weeks for both):** Hardware hands-on if possible, even an old PC. Learn troubleshooting methodology properly; many questions test the process, not facts.
- **Official resources:** https://www.comptia.org/certifications/a — official objectives, CertMaster Learn/Practice.
- **Lab practise:** Build/upgrade a PC or VM: install Windows and Linux, drivers, disk partitions (GPT vs MBR), Event Viewer, user accounts, malware removal steps.
- **Interview link:** Slow PC and no-boot troubleshooting flows; see [Windows Notes](Windows-Notes.md).

## CompTIA Network+

- **Level / for:** Entry–intermediate. Network support roles.
- **Domains:** Networking concepts (OSI, TCP/IP, ports, topologies); network implementation (switching, routing, wireless, WAN); network operations (monitoring, documentation, disaster recovery); network security (firewalls, VPN, access control); network troubleshooting (methodology, tools, common issues).
- **Study plan (5–7 weeks):** Subnetting practise daily until fast. Learn ports with the service and protocol (TCP/UDP).
- **Official resources:** https://www.comptia.org/certifications/network — official objectives and CertMaster.
- **Lab practise:** Home lab or Packet Tracer-style simulator: VLANs, DHCP, DNS, static routes, wireless security, ping/tracert/nslookup/Test-NetConnection flows.
- **Interview link:** DHCP DORA, DNS record types, OSI bottom-up troubleshooting; see [Networking Notes](Networking-Notes.md).

## CompTIA Security+

- **Level / for:** Intermediate. The most asked-for entry security cert.
- **Domains:** General security concepts (controls, Zero Trust, cryptography basics); threats, vulnerabilities and mitigations (malware, phishing, social engineering); security architecture (network design, cloud, resilience); security operations (identity, access, automation, incident response); security program management and oversight (governance, risk, compliance).
- **Study plan (6–8 weeks):** Concepts first, then lots of scenario questions. Know the difference between similar terms (e.g. hashing vs encryption, IDS vs IPS).
- **Official resources:** https://www.comptia.org/certifications/security — official objectives and CertMaster.
- **Lab practise:** MFA setup, password manager, phishing analysis on sample headers, firewall rules in a lab VM, backup 3-2-1 test restore.
- **Interview link:** Spear phishing vs whaling, incident response steps; see [Cybersecurity Notes](Cybersecurity-Notes.md).

---

## AWS Certified Cloud Practitioner

- **Level / for:** Beginner. AWS equivalent of AZ-900.
- **Domains:** Cloud concepts; security and compliance (shared responsibility, IAM basics); cloud technology and services (compute, storage, database, networking core services); billing, pricing and support (pricing models, Cost Explorer, support plans).
- **Study plan (2–3 weeks):** Free AWS Skill Builder Cloud Practitioner Essentials course, then practice questions. Learn service names by category.
- **Official resources:** https://aws.amazon.com/certification/certified-cloud-practitioner/ and https://skillbuilder.aws/
- **Lab practise:** AWS free tier with billing alarm: launch and terminate one EC2 instance, create an S3 bucket with versioning, create an IAM user with MFA, then clean up.
- **Interview link:** Shared responsibility model; CapEx vs OpEx; compare with AZ-900 notes above.

## Google IT Support Professional Certificate

- **Level / for:** Beginner. Structured entry into IT support, no degree needed.
- **Domains (courses):** Technical support fundamentals; computer networking; operating systems (Windows/Linux); system administration and IT infrastructure services; IT security.
- **Study plan (3–6 months part-time):** Follow the course order; do every lab. Pair with A+ objectives afterwards if you want a vendor cert too.
- **Official resources:** https://grow.google/certificates/it-support/
- **Lab practise:** Course labs plus home practise: Linux commands, user/group management, network troubleshooting, ticket-style documentation.
- **Interview link:** Customer-service + troubleshooting stories; see [Interview Q&A Notes](Interview-QA-Notes.md).

## ITIL Foundation

- **Level / for:** Beginner. Service desk / ITSM roles; pairs with any technical cert.
- **Domains:** Key concepts of service management (value, outcomes, cost, risk); the four dimensions of service management; the ITIL service value system and value chain; ITIL practices (incident, problem, change, service request, service desk, SLA management).
- **Study plan (2–4 weeks):** Learn definitions precisely — ITIL exams test exact wording. Connect each practice to a real ticket example from your work or lab.
- **Official resources:** https://www.peoplecert.org/ (official ITIL owner/exam body) — official book and sample papers.
- **Lab practise:** Write sample incident, problem and change records for lab issues; define an SLA and priority matrix for a fake service desk.
- **Interview link:** Incident vs request vs problem vs change; SLA breach handling.

## VMware (Broadcom) — VCTA / VCP

- **Level / for:** VCTA = associate entry; VCP-DCV = professional data centre virtualisation. Check current names/requirements — VMware certification moved under Broadcom and rules change.
- **Domains:** vSphere concepts (ESXi, vCenter, clusters, datastores, networking); VM lifecycle (templates, clones, snapshots); availability and resource management (HA, DRS, vMotion); security, backup and troubleshooting basics.
- **Study plan (VCTA 3–4 weeks; VCP 8–12 weeks with lab):** Hands-on lab is essential for VCP. Note: some VMware paths have training-course requirements — verify on the official page before booking.
- **Official resources:** https://www.broadcom.com/support/education/vmware — official certification and training pages.
- **Lab practise:** Nested ESXi lab or VMware Hands-on Labs (free official labs): create VMs, snapshot vs clone vs template, vMotion concept, HA restart behaviour. Remember: snapshot is not backup.
- **Interview link:** Snapshot vs backup vs clone; HA vs FT vs backup/DR differences.

## Cisco CCNA

- **Level / for:** Associate. The standard networking cert; deeper than Network+.
- **Domains:** Network fundamentals (OSI/TCP-IP, IPv4/IPv6, subnetting); network access (VLANs, trunking, EtherChannel, wireless); IP connectivity (static routing, OSPF); IP services (DHCP, DNS, NAT, NTP, SNMP); security fundamentals (ACLs, port security, VPN concepts); automation and programmability (controllers, APIs, JSON basics).
- **Study plan (8–12 weeks):** Lab every topic in Cisco Packet Tracer (official, free with NetAcad). Subnetting and OSPF need repetition. Configuration questions reward practise, not reading.
- **Official resources:** https://www.cisco.com/site/us/en/learn/training-certifications/certifications/associate/ccna.html and Cisco Networking Academy (https://www.netacad.com/).
- **Lab practise:** Packet Tracer labs: VLANs + inter-VLAN routing, OSPF single area, ACLs, NAT, DHCP/DNS services, basic device hardening (SSH, passwords, banner).
- **Interview link:** Explain a packet's journey switch → router → DNS → server; see [Networking Notes](Networking-Notes.md).

## PMI-CPMAI — PMI Certified Professional in Managing AI

- **Official name:** PMI Certified Professional in Managing AI (PMI-CPMAI), from Project Management Institute (PMI). Built on the Cognitive Project Management in AI (CPMAI) methodology — a vendor-agnostic, iterative way to run AI/ML, advanced analytics and intelligent automation projects. It tests managing AI initiatives, not general project management and not hands-on model building.
- **Level / for:** Professional. Project/product managers, technologists, data/AI professionals, business analysts and consultants who lead or support AI initiatives. Pairs well after PMP or ITIL, and with AI governance work.
- **Exam facts to verify officially before booking:** PMI's September 2025 Examination Content Outline lists 120 questions (100 scored + 20 unscored pretest) in 160 minutes, no scheduled breaks. Completing PMI's official PMI-CPMAI Exam Prep Course is required before scheduling the exam. No prior project management, technical or AI experience is required per that outline. Maintain with 30 PDUs every 3 years (per PMI certification page). Fees, languages and delivery rules change — confirm on pmi.org.
- **Domains (September 2025 outline):** Support Responsible and Trustworthy AI Efforts (15%) — privacy/security plan, transparency, bias checks, regulatory/policy compliance, accountability documentation and audit trail; Identify Business Needs and Solutions (26%) — problem/personas, AI feasibility, security/safety/ethics risk, scope statement, ROI, adoption/integration risks, success criteria/KPIs, business case, resources; Identify Data Needs (26%) — required data, data SMEs, sources/locations, AI workspace/infrastructure, data gathering, privacy/compliance/access, data evaluation and go/no-go, communicating data understanding; Manage AI Model Development and Evaluation (16%) — model techniques/algorithm selection oversight, QA/QC, training, data transformation/preparation, data-quality and model-readiness go/no-go decisions; Operationalize AI Solution (17%) — deployment plan and deployment, model governance, solution metrics, final report/lessons learned, transition and contingency plans.
- **CPMAI phases (methodology, not the same as exam domains):** Business Understanding → Data Understanding → Data Preparation → Model Development → Model Evaluation → Model Operationalization, iterated as evidence changes, with trustworthy-AI governance throughout.
- **Study plan (4–6 weeks, 1 hr/day):** Week 1 official prep course + CPMAI phases and responsible AI. Weeks 2–3 the two big domains (business needs, data needs) with a worked example project. Week 4 model development/evaluation + operationalization, metrics and drift/governance. Final week: scenario practice questions, weak-domain revision, one full timed mock. Learn go/no-go thinking: when to stop, fix data, or not use AI at all.
- **Official resources:** https://www.pmi.org/pt-br/certifications/ai-project-management-cpmai (PMI certification page; use your region/language version on pmi.org) and the PMI-CPMAI Examination Content Outline on pmi.org. Use only the current outline — older CPMAI v7 materials use a different six-domain outline.
- **Lab practise:** Run one fake AI project on paper end to end: business problem, feasibility and ROI, data inventory with owners/quality/privacy checks, model evaluation criteria, bias and risk register, deployment + monitoring + rollback plan, audit trail. Practise with fake data only; never paste company data into AI tools.
- **Interview link:** Why AI projects fail (no business case, poor data, no governance), responsible AI in one minute, data go/no-go; see [AI Notes](AI-Notes.md), [AI Governance Notes](AI-Governance-Notes.md) and [Cybersecurity with AI Notes](Cybersecurity-with-AI-Notes.md).

---

## AI certifications and courses — read this first

AI credentials come in three different types. Do not mix them up on a resume:

1. **Proctored exam certification** — identity-checked exam, vendor badge, renewal rule. Examples: Microsoft AI-901/AI-103, AWS Certified AI Practitioner, Google Cloud Generative AI Leader, Claude Certified exams for eligible partners.
2. **Professional Certificate / Specialization** — a series of online courses with graded work and a shareable course certificate. Examples: IBM AI Engineering Professional Certificate, DeepLearning.AI specializations on Coursera. Valuable learning, but not a proctored vendor exam.
3. **Course completion badge/certificate** — finish lessons and pass quizzes. Examples: Claude Academy courses, Google Prompting Essentials. Good proof of study, not a licence and not an industry certification.

**Prompt engineering warning:** there is no official, industry-standard "Certified Prompt Engineer" licence from Anthropic, OpenAI, Google, Microsoft, AWS or IBM. Any course using that title is a course certificate. Employers value a prompt portfolio with evaluated examples more than the title.

## Anthropic Claude — Claude Academy courses and Claude Certified exams

- **Official courses (completion badges, not certification):** Claude Academy is Anthropic's learning home (formerly Anthropic Academy). Start with **Claude 101** for everyday Claude use, then **AI Fluency: Framework & Foundations** for human–AI collaboration, then the role course that fits: **Claude Code 101** for developers, **Claude Platform 101 / Building with the Claude API** for API builders, and Model Context Protocol (MCP) courses for tool/agent integration. Course names, lengths and badges change — check the current catalogue.
- **Prompt engineering practise:** Anthropic's **Prompt Engineering Interactive Tutorial** teaches clear/direct instructions, roles, separating data from instructions, output formatting, step-by-step thinking, few-shot examples and avoiding hallucinations. It is practise material, not a certification.
- **Official exam certifications (partner route):** Anthropic announced **Claude Certified Architect: Foundations** first, then **Claude Certified Associate: Foundations**, **Claude Certified Developer: Foundations** and **Claude Certified Architect: Professional** for Claude Partner Network members. Exams are proctored/identity-verified through Pearson, credential issued through Credly, preparation in Anthropic Partner Academy. **Check eligibility first** — do not assume a public individual booking route.
- **Study plan (2–4 weeks):** Claude 101 → AI Fluency → prompt tutorial exercises → one API or Claude Code mini-project with fake data → evaluation: test the same prompt on 10 sample inputs and record failures.
- **Official resources:** https://academy.claude.com/help/faq and https://www.anthropic.com/news/claude-partner-network and https://claude.com/changelog/claude-certifications
- **Lab practise:** Build a prompt library for IT support: ticket summary, log explanation, KB article draft, change-risk checklist. Add guardrails: fake data only, cite sources, human approval before any action.
- **Interview link:** Prompt structure, evaluation, MCP/tool use, prompt injection defence; see [AI Notes](AI-Notes.md) and [Cybersecurity with AI Notes](Cybersecurity-with-AI-Notes.md).

## Prompt engineering — skills and honest course options

- **Core skills to learn:** define task + audience + output format; give context and constraints; separate instructions from untrusted data; few-shot examples; prompt chaining (split big jobs); iteration with feedback; evaluation sets (golden examples, pass/fail checks); structured output (tables/JSON); safety: privacy, hallucination checks, prompt injection, human approval for risky actions.
- **Google Prompting Essentials** — Google course series on Coursera, under 10 hours, 5-step framework, earn a Google course certificate. Google states it does not prepare you for a job as a prompt engineer. Official: https://grow.google/intl/en_ph/prompting-essentials/
- **DeepLearning.AI — ChatGPT Prompt Engineering for Developers** — short developer course with OpenAI, basic Python, summarising/inferring/transforming/expanding and a simple chatbot. Treat any accomplishment/certificate terms as course completion, not certification.
- **Anthropic Prompt Engineering Interactive Tutorial** — free practise, no certification (see Claude section above).
- **Study plan (1–2 weeks):** One course → rewrite 20 weak prompts into strong prompts → build a 30-example evaluation set → publish a prompt portfolio with before/after and failure cases.
- **Lab practise:** Same task, three prompt versions, score accuracy/format/safety. Include one prompt-injection test with fake data and show how instructions/data separation blocks it.
- **Interview link:** Explain evaluation, not just clever wording; see [AI Governance Notes](AI-Governance-Notes.md).

## Microsoft AI-900 / AI-102 — retired, use AI-901 / AI-103

- **Important retirement update:** Microsoft retired **Exam AI-900** and **Exam AI-102** on **30 June 2026**. Do not book or study old AI-900/AI-102 material as if current.
- **Microsoft Certified: Azure AI Fundamentals — Exam AI-901** replaces AI-900 for the same fundamentals credential. Current focus: AI concepts/capabilities and implementing AI solutions with Microsoft Foundry; Microsoft expects conceptual AI knowledge, Python syntax familiarity and Azure resource familiarity. Official: https://learn.microsoft.com/en-us/credentials/certifications/azure-ai-fundamentals/?source=recommendations
- **Microsoft Certified: Azure AI Apps and Agents Developer Associate — Exam AI-103** replaces the retired Azure AI Engineer Associate (AI-102). Focus: building generative AI apps and agents on Azure/Microsoft Foundry, multi-step reasoning and production-ready agent workflows. Python app development expected.
- **Study plan:** AI-901 in 2–3 weeks with Microsoft Learn + small Foundry labs. AI-103 in 6–8 weeks after Python/Azure basics: build chat, RAG, tool-using agent and evaluation labs, with responsible AI and content safety in every lab.
- **Lab practise:** Trial/free Azure with budget alert: deploy a model, build a grounded chat over fake documents, add evaluation questions, test prompt-injection and data-leakage cases, delete resources after.
- **Interview link:** RAG vs fine-tuning, agents with human approval, responsible AI; see [AI Notes](AI-Notes.md).

## AWS Certified AI Practitioner (AIF-C01)

- **Level / for:** Foundational proctored exam. People who use AI/ML and generative AI on AWS; coding/model building not required.
- **Domains:** Fundamentals of AI and ML; fundamentals of generative AI; applications of foundation models; guidelines for responsible AI; security, compliance and governance for AI solutions.
- **Exam facts to verify officially:** AWS lists 65 questions, 90 minutes, foundational level, valid 3 years. Fees/languages change — confirm before booking.
- **Study plan (3–4 weeks):** AWS Skill Builder exam prep plan → Amazon Bedrock/SageMaker concepts → responsible AI and governance → official practice questions.
- **Official resources:** https://docs.aws.amazon.com/aws-certification/latest/ai-practitioner-01/ai-practitioner-01.html and AWS Skill Builder.
- **Lab practise:** Free-tier/Bedrock playground where available with fake prompts only, billing alarm on, compare model outputs, record cost/latency/quality trade-offs.
- **Interview link:** Foundation model use case, responsible AI, security/governance; compare with AZ-900/AI-901 notes.

## Google Cloud Generative AI Leader

- **Level / for:** Proctored certification for any job role, technical or non-technical, focused on business transformation with generative AI.
- **Domains:** Fundamentals of generative AI; Google Cloud's generative AI offerings; techniques to improve generative AI model output; business strategies for a successful generative AI solution.
- **Exam facts to verify officially:** Google lists 90 minutes, 50–60 multiple-choice questions, no prerequisites, validity 3 years, renewal options through Google Skills. Fee/tax/languages change — confirm before booking.
- **Study plan (2–4 weeks):** Google Skills Generative AI Leader learning path → Gemini/NotebookLM/Vertex AI concepts → prompt/output improvement techniques → sample questions.
- **Official resources:** https://cloud.google.com/learn/certification/generative-ai-leader
- **Related course certificate:** Google Prompting Essentials (above) is separate course learning, not this exam.
- **Lab practise:** Design one fake business use case: problem, data, model choice, prompt/RAG approach, evaluation metric, risk/governance, rollout and training plan.
- **Interview link:** AI adoption strategy, ROI, responsible AI; see [AI Governance Notes](AI-Governance-Notes.md) and PMI-CPMAI above.

## IBM AI Engineering Professional Certificate

- **Type:** IBM Professional Certificate series on Coursera — graded course certificate, not a proctored IBM exam.
- **Level / for:** Intermediate. Aspiring AI/ML engineers with Python; broader and deeper than vendor fundamentals.
- **Domains:** Machine learning and deep learning with Python; neural networks including CNN/RNN/autoencoders; computer vision and NLP; generative AI/LLMs, RAG and LangChain applications; libraries such as scikit-learn, Keras, PyTorch and TensorFlow.
- **Related IBM option:** **IBM Generative AI Engineering Professional Certificate** focuses more on LLMs, transformers, prompt engineering, fine-tuning, RAG and agents.
- **Study plan:** Plan months, not days, at a steady weekly pace. Finish projects properly — portfolio matters more than speed. Check current course count, price/subscription and financial-aid terms on Coursera before enrolling.
- **Official resources:** https://www.coursera.org/professional-certificates/ibm-generative-ai-engineering and the IBM AI Engineering Professional Certificate page on Coursera.
- **Lab practise:** Keep every project in GitHub with README, dataset source/licence, evaluation results and limitations. Fake/public data only.
- **Interview link:** Model evaluation, overfitting, RAG architecture, deployment monitoring; see [AI Notes](AI-Notes.md).

## DeepLearning.AI — courses and specializations

- **Type:** Online courses/specializations, mainly on Coursera and DeepLearning.AI. Shareable course/specialization certificates where the paid certificate option is completed; not proctored vendor certification.
- **Beginner / non-technical:** **AI For Everyone** and **Generative AI for Everyone** — what AI/gen AI can and cannot do, business use and strategy.
- **Foundations:** **Machine Learning Specialization** (DeepLearning.AI + Stanford Online) — supervised/unsupervised learning, evaluation, practical ML in Python.
- **Depth:** **Deep Learning Specialization** — neural networks, optimisation, CNNs, sequence models and Transformers in Python/TensorFlow.
- **LLM builder:** **Generative AI with Large Language Models** (with AWS) — transformer architecture, generative AI lifecycle, training/tuning/inference and deployment considerations.
- **Prompting:** **ChatGPT Prompt Engineering for Developers** and **AI Prompting for Everyone** — course learning; see prompt engineering warning above.
- **Study plan:** Pick one path only: non-technical (AI For Everyone → Generative AI for Everyone), ML foundations (Machine Learning Specialization), or LLM builder (Generative AI with LLMs → RAG/agent project). Do assignments yourself; do not copy notebooks.
- **Official resources:** https://www.deeplearning.ai/courses?topics=Prompt%20Engineering,Deep%20Learning
- **Lab practise:** One portfolio project per specialization with evaluation, error analysis and a short demo write-up.
- **Interview link:** Bias/variance, evaluation metrics, transformer/RAG explanation in simple words.

---

## 30-60-90 day example plan (Microsoft support path)

- **Days 1–30:** MS-900 + AZ-900 fundamentals, trial tenant practise daily.
- **Days 31–60:** MD-102 Intune labs, Interview Q&A revision, one lab write-up per week on the blog.
- **Days 61–90:** AZ-104 or SC-300 (pick by job target), mock exams, apply for roles while studying.

## Exam-day checklist

- Government ID matching the booking name; quiet room if online proctored; test system check the day before.
- Flag hard questions and return; manage time per question; no dumps, no notes — vendor rules.
- After the result, add the credential to LinkedIn/profile only when officially issued, and note the renewal rule (many Microsoft certs renew free yearly on Microsoft Learn; CompTIA needs CEUs; Cisco/AWS typically 3 years; PMI-CPMAI needs 30 PDUs every 3 years — verify current rules officially).

Blog: https://techstack-it.blogspot.com/
Scripts: https://github.com/tech-stack29/tech-stack-scripts
Study notes: [README](README.md)

Safety: practise in an isolated lab or trial tenant with fake users only. Review every command before running it. Snapshot is not backup. Never paste company data or secrets into study tools or AI chats.
