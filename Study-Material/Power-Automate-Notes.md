# Power Automate & Power Platform — Revision Notes

Original Tech Stack revision notes for IT learners. Practise in a trial/dev environment with fake users and fake data only. Never build a flow with company passwords, personal data or production access just to test an idea. A flow runs with the connection owner's permissions — design it like a small application, not like a macro.

## The Power Platform family (one line each)
- **Power Automate:** Automates workflows between apps and services. Cloud flows run online; desktop flows (RPA) click/type in Windows apps.
- **Power Apps:** Build low-code business apps. Canvas apps = pixel-level design, connect to many sources. Model-driven apps = data-first, built on Dataverse tables, forms and views.
- **Power BI:** Reports and dashboards from data. Power Query cleans data, DAX calculates measures, visuals tell the story.
- **Copilot Studio:** Build copilots/agents with topics, knowledge sources and actions. An agent that can act needs identity, least privilege, approval and audit — same rule as every AI agent.
- **Dataverse:** The Power Platform database. Tables, columns, relationships, business rules, security roles and auditing in one managed store.
- **Connectors:** Pre-built connections to services (SharePoint, Outlook, Teams, SQL, Dataverse and hundreds more). Standard vs premium connectors affect licensing — verify current licensing in Microsoft docs, do not guess prices.
- **AI Builder / Copilot in Power Platform:** Pre-built AI models (form processing, text classification) and natural-language help to draft flows/apps. Verify output; AI drafting is not approval.

Simple memory line: **Apps collect, Automate moves, BI shows, Dataverse stores, Copilot Studio converses.**

## Power Automate concepts in detail
- **Trigger:** What starts the flow. Automated (event, e.g. new SharePoint item), Instant (button/manual), Scheduled (recurrence).
- **Action:** One step — send email, create item, get rows, condition, loop.
- **Connector vs connection:** Connector is the service type; connection is your signed-in account for it. Flows break when the connection owner leaves or the password/token expires.
- **Dynamic content / expressions:** Values from previous steps. Expressions use functions like `formatDateTime()`, `concat()`, `coalesce()`, `if()`, `length()`. Check nulls before using a value.
- **Condition / Switch:** Branch on a value. Keep branches readable; deep nesting hides mistakes.
- **Apply to each (loop):** Runs actions for every item. Watch concurrency settings — parallel loops are faster but can create duplicates or race conditions.
- **Scope + Configure run after:** Group actions and handle failure like try/catch. A flow with no error path fails silently for the business.
- **Variables:** Initialize, set, append. Prefer Compose for a single calculated value; variables inside loops need care with concurrency.
- **Child flows / solutions:** Reuse common steps instead of copying them into ten flows.
- **Run history:** First troubleshooting stop. Check trigger inputs, each action's inputs/outputs, and the exact error — not just "flow failed".

## Cloud flow types and when to use them
- **Automated cloud flow:** "When a new item is created" → notify/approve/update. Best for event-driven work.
- **Instant cloud flow:** Button in Power Automate mobile, Teams or Power Apps. Best for "run this now" with user input.
- **Scheduled cloud flow:** Daily report, weekly cleanup reminder. Set time zone explicitly; recurrence drift is a classic bug.
- **Desktop flow (RPA):** Automates legacy Windows apps with no API — open app, read screen, type, click. Attended = user present; unattended = runs on a machine without a user, needs machine setup and licensing checks.
- **Business process flow:** Guides a user through stages (e.g. lead → qualify → close) in model-driven apps/Dataverse.

Rule: use an API/connector first. RPA is the last resort for apps with no integration — screen changes break RPA.

## Approvals (very common interview topic)
- **Start and wait for an approval:** Sends approve/reject to approvers in Teams/Outlook/Power Automate.
- **First to respond vs Everyone must approve:** One approver is faster; everyone is stricter. Choose deliberately.
- **Approval outcomes:** Approve, Reject, plus custom responses. Always build the reject path — what happens, who is told, what is logged.
- **Timeout:** Approvals waiting forever are a process bug. Add reminders/escalation with parallel branch + delay, or a scheduled check.
- **Audit:** Record requester, approver, decision, date/time and comments back to the list/table. The approval email alone is not your audit record.
- Example joiner flow: HR form → manager approval → IT approval for sensitive access → create tasks → notify. Standard access can be automatic; sensitive access needs a named approver.

## Connectors and connections — safety rules
- A flow acts as the connection owner. If a maker uses their own account, the flow can do everything that account can do.
- Use a dedicated service account for production flows where your organisation allows it, with only the permissions the flow needs.
- Premium connectors (e.g. Dataverse, HTTP, custom connectors) and per-flow/per-user licensing: verify current rules before promising a design.
- **HTTP action / custom connector:** Powerful and risky. Never hard-code secrets in a flow. Use secure inputs/outputs, environment variables and approved credential stores.
- **On-premises data gateway:** Bridges cloud flows/apps to on-prem SQL/file shares. Gateway machine, service account and network access must be owned and patched like a server.
- DLP policies (below) can block connector combinations — design inside policy, do not work around it.

## Dataverse basics
- **Table / column / row:** Like a database table, but with business metadata, relationships and security built in.
- **Choice, lookup, calculated and rollup columns:** Use the right type; free text for everything creates reporting pain.
- **Security roles:** Row-level and column-level security. Least privilege applies here too — test with a non-admin test user.
- **Business rules / business process flows:** Logic that follows the data, not one app screen.
- **Auditing:** Turn it on for important tables; know who changed what and when.
- **Dataverse vs SharePoint list vs SQL:** SharePoint list = simple team data. Dataverse = structured app data with security/relationships. SQL = existing enterprise database. Pick by need, licensing and governance, not habit.

## Power Apps notes
- **Canvas vs model-driven:** Canvas for tailored mobile/task apps; model-driven for data-heavy back-office apps on Dataverse.
- **Delegation warning:** Some functions cannot be delegated to the data source, so the app only processes the first batch of records (default limit). Filtering a 50,000-row list in the app is a silent wrong-answer bug — design delegable queries and indexes.
- **Patch / SubmitForm:** Know which one writes data, handle errors, and confirm success to the user.
- **Offline, attachments, camera/barcode:** Possible in canvas apps; test on the real device, not only in the studio preview.
- App sharing is not data permission. A user needs both app access and data-source access.

## Power BI notes
- **Power Query:** Get and transform data (clean, merge, unpivot). Do cleaning here, not by hand in Excel every week.
- **Data model:** Star schema — fact tables (numbers/events) and dimension tables (date, user, department). Relationships beat one giant flat table.
- **DAX measures vs calculated columns:** Measures calculate at query time (totals, percentages); columns store a value per row. Prefer measures for aggregations.
- **Row-level security (RLS):** Users see only their department/region rows. Test with "View as role".
- **Refresh:** Scheduled refresh needs gateway for on-prem sources and credentials that do not expire quietly.
- A dashboard is only as honest as its source data and definitions. Agree what "resolved ticket" means before building the chart.

## Copilot Studio notes
- **Topic:** A conversation path with trigger phrases. **Knowledge:** documents/sites the copilot can answer from — permissions and oversharing rules apply exactly like Copilot.
- **Actions:** Call flows/APIs from the copilot. Every write action (create ticket, reset, approve) needs confirmation, least-privilege identity and logging.
- **Generative answers:** Ground in trusted sources, show citations where available, and provide a fallback to a human.
- Test with real questions, including rude, vague and out-of-scope ones. Measure containment vs correct handover, not just "it answered".

## Governance, DLP and environments
- **Environment:** A container for apps/flows/data with its own security and DLP. Typical pattern: Default (personal productivity, tightly governed), Dev, Test, Prod.
- **DLP (Data Loss Prevention) policies:** Classify connectors as Business / Non-business / Blocked so a flow cannot copy company data to a personal service. Example: SharePoint (business) cannot combine with personal email/social connectors in one flow.
- **Maker governance:** Who can create in which environment, naming standards, owner and support contact on every production app/flow, orphaned-flow cleanup when makers leave.
- **CoE (Centre of Excellence) Starter Kit:** Microsoft toolkit for inventory, governance and maker enablement. Inventory first — you cannot govern what you cannot see.
- **Managed environments:** Extra controls like sharing limits, usage insights and solution checker enforcement. Verify licensing before planning on them.
- Citizen development is welcome; citizen production without review is how shadow IT is born.

## ALM — Application Lifecycle Management
- **Solution:** Package of apps, flows, tables and components that moves between environments.
- **Unmanaged vs managed solution:** Unmanaged = editable in Dev. Managed = locked for Test/Prod deployment. Never edit production directly and call it a fix.
- **Environment variables & connection references:** Store URLs, list names and connections per environment so the same solution works in Dev/Test/Prod without editing flows.
- **Pipelines / Azure DevOps / GitHub:** Automate solution export/import with approvals. Keep solution files in source control.
- **Solution checker:** Run it before deployment; fix accessibility, performance and reliability warnings.
- ALM one-liner for interviews: build in Dev as unmanaged, deploy to Test/Prod as managed, promote with pipelines, configure with environment variables.

## IT support use cases (safe, realistic)
- New joiner checklist: form → approvals → tasks for account, laptop, licence → notifications → audit log.
- Password-reset / access request triage: classify, route to the right queue, human approves identity-sensitive actions.
- Ticket SLA reminders: scheduled flow checks due dates, warns before breach, escalates after.
- Asset allocation: app records laptop asset tag → flow updates inventory and notifies user/manager.
- Leaver process: HR trigger → manager confirmation → disable-access tasks with approval and evidence. Automation creates tasks; it does not silently delete accounts.
- Daily report: scheduled flow posts yesterday's ticket summary to Teams from a governed data source.

## Troubleshooting flow
1. **Flow did not trigger:** Check trigger condition, flow on/off state, connection owner, and whether the event actually happened in the source. Polling triggers are not instant.
2. **Action failed:** Open run history, read inputs/outputs and error code. 401/403 = connection/permission. 404 = item/list/site moved. 429 = throttling — add retry/delay, reduce loops.
3. **Wrong data:** Inspect dynamic content actually passed, null values, time zone conversion, and "first item" assumptions in loops.
4. **Duplicates:** Trigger fired twice, concurrency in loops, or users submitting twice. Add a check/idempotency key before creating records.
5. **Approval stuck:** Approver on leave, wrong approver field, no timeout path. Check approval history and reassign/escalate by process.
6. **Desktop flow broke:** UI changed, element selector no longer matches, machine offline/locked, credentials expired. RPA needs monitoring like a robot employee.
7. **Works for maker, fails for users:** Connection permissions, app sharing vs data permission, DLP policy, premium licensing.
8. **Flow owner left:** Reassign ownership/connections before accounts are disabled. Inventory orphaned flows regularly.

## Interview points
- Trigger vs action; automated vs instant vs scheduled vs desktop flow.
- Approval design: first-to-respond vs everyone, reject path, timeout, audit.
- Connector vs connection, and why flows run as the connection owner.
- Dataverse vs SharePoint list; canvas vs model-driven app; delegation warning.
- DLP policies and environments — how you stop data leaking to personal connectors.
- ALM: unmanaged vs managed solutions, environment variables, pipelines.
- RPA attended vs unattended, and why API/connector beats screen automation.
- Power BI: Power Query, star schema, DAX measure vs column, RLS.
- Copilot Studio agent safety: knowledge permissions, action approval, human handover.
- How you test a flow: dev environment, fake data, test each branch, error path, run history evidence.

## Lab practise
Trial/dev environment, fake data only: build a joiner-request flow (form → approval → Teams notification → log row); add reject and timeout paths; break it on purpose (wrong approver, empty field) and read run history; package it in a solution with an environment variable; write a one-page governance note (owner, data used, connectors, DLP check, support contact).

## Common mistakes
- Building in production/Default environment with personal connections; no error handling; approval with no reject/timeout path; hard-coded secrets/URLs; loops that create duplicates; ignoring delegation warnings; sharing app but not data (or data but not app); RPA for something an API already does; no owner/support contact; flow named "Test123" running a business process.

Blog: https://techstack-it.blogspot.com/
Scripts: https://github.com/tech-stack29/tech-stack-scripts
