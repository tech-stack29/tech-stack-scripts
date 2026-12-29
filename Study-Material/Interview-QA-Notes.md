# Interview Q&A — Tech Stack Study Notes

Original revision Q&A made from Tech Stack blog topics: Active Directory, Windows, Microsoft Entra ID, Microsoft Intune, Networking and Cybersecurity.

**How to use:** Read the question, say your answer out loud in 30–60 seconds, then check. In an interview, give the definition first, then one practical check or example. That shows you can do the job, not only define words.

**Safety:** Practise in an isolated lab with fake users only. Review every command before running it. Report first, change second. Snapshot is not backup.

Related Tech Stack interview posts:

- Desktop Support Engineer L1 Interview: https://techstack-it.blogspot.com/2026/02/desktop-support-engineer-l1-interview.html
- Windows Server Admin Interview Q&A: https://techstack-it.blogspot.com/2026/03/top-windows-server-admin-interview-q.html
- Blog: https://techstack-it.blogspot.com/
- Scripts: https://github.com/tech-stack29/tech-stack-scripts

---

## 1. Active Directory

### Q1. What is Active Directory?
**A:** Active Directory (AD) is Microsoft's on-premises directory service. It stores users, computers, groups and organisational units (OUs), and domain controllers authenticate sign-ins and apply Group Policy. DNS is critical because clients use DNS SRV records to locate a domain controller.

### Q2. What is the difference between a domain, a tree and a forest?
**A:** A domain is an administrative boundary with its own database and policies. A tree is one or more domains sharing a contiguous DNS namespace. A forest is the top-level collection of trees that share a schema and configuration. The **forest** is the security boundary, not a single domain.

### Q3. What are the five FSMO roles?
**A:** Schema Master and Domain Naming Master are forest-wide. PDC Emulator, RID Master and Infrastructure Master are per-domain. Each role sits on a specific domain controller — no single DC automatically holds "three roles" as a rule. Check with `netdom query fsmo`.

### Q4. A user cannot sign in to the domain. What do you check first?
**A:** Check the basics in order: correct username/password and Caps Lock, account not locked/disabled/expired, PC network and DNS pointing to the domain controllers, system time close to the DC (Kerberos is time-sensitive), then whether the computer trust relationship is broken. Read the exact error before resetting anything.

### Q5. How do you troubleshoot an account lockout?
**A:** Find where the bad password attempts come from. Check Event ID 4740 on the PDC Emulator for the caller computer, then look for stale saved credentials, mapped drives, services or a phone still using the old password. Unlocking without removing the source only locks the account again.

### Q6. What is the difference between an OU and a group?
**A:** An OU is a container used to organise objects and apply Group Policy and delegate administration. A group is used to assign permissions to its members. A user sits in one OU at a time but can belong to many groups. Remember: **OU for policy, group for permission** — the AGDLP idea is Accounts into Global groups, into Domain Local groups, which get Permissions.

### Q7. Group Policy is not applying. How do you troubleshoot?
**A:** Run `gpresult /scope user /r` or `gpresult /scope computer /r` to see which GPOs applied and which were denied. Then check: is the GPO linked to the right OU, security filtering (the object needs Read + Apply Group Policy), inheritance/block inheritance, WMI filter, and AD replication. Refresh with `gpupdate /force` only after you know why.

### Q8. What is the difference between Group Policy and Intune?
**A:** Group Policy manages domain-joined Windows devices on-premises through AD. Intune is cloud device management for Entra-joined, hybrid and mobile devices, using configuration profiles and compliance policies. Many companies use both during a move to cloud — that is co-management.

### Q9. How do you check AD replication health?
**A:** Run `repadmin /replsummary` for a quick error summary and `dcdiag` for DC health. Then check DNS, network/firewall ports between DCs, and time sync. Replication problems show up as users or policies existing on one DC but not another.

### Q10. How do you back up and restore Active Directory?
**A:** Take a System State backup of a domain controller and keep copies off the server. A normal restore brings the DC back; an authoritative restore marks restored objects as the newest version so they replicate out — use it only with a plan, because a wrong restore can bring back deleted objects or cause USN rollback. Always test restores. A VM snapshot alone is not an AD backup strategy.

### Q11. What checks do you do before promoting a server to a domain controller?
**A:** Static IP address, correct hostname, DNS pointing to the right server, accurate time, enough disk space, Windows updates done, and the server on an isolated or authorised network. In a lab, use one consistent domain name everywhere and never reuse a printed example password.

---

## 2. Windows and Desktop Support

### Q12. What happens when you press the power button on a PC?
**A:** Power supply starts, firmware (UEFI/BIOS) runs POST hardware checks, then it finds the boot device, loads the Windows boot manager and kernel, starts services, and shows the sign-in screen. If it fails before Windows, think hardware/firmware/boot device; if it fails after sign-in, think profile, services or policy.
Read: https://techstack-it.blogspot.com/2026/12/how-it-works-part-1-what-really-happens.html

### Q13. What is the difference between GPT and MBR?
**A:** MBR is the older partition style: maximum four primary partitions and about 2 TB disk limit. GPT is the modern style used with UEFI: many partitions, disks larger than 2 TB, and redundant partition data for recovery. New Windows installs should use UEFI + GPT.

### Q14. A user says "my PC is slow". How do you troubleshoot?
**A:** Ask when it started and what changed. Check Task Manager for CPU, memory and disk pressure, free disk space, startup apps, Windows updates pending, and whether one app or the whole system is slow. Check Event Viewer for disk or service errors before reinstalling anything.

### Q15. What is a temporary profile and how do you fix it?
**A:** Windows loads a temporary profile when it cannot load the user's real profile, so desktop and files look missing. Do not delete the user's data. Sign out, restart, check disk space and profile service, then repair or recreate the profile carefully after backing up the user's files.

### Q16. What is the difference between MSI and EXE installers?
**A:** An MSI is a Windows Installer package with standard install, repair, uninstall and silent switches such as `msiexec /i app.msi /quiet`, which suits deployment tools. An EXE is any executable installer; its silent switches vary by vendor. For mass deployment, MSI is usually easier to manage.

### Q17. What do SFC and DISM do?
**A:** `sfc /scannow` checks and repairs protected Windows system files. DISM repairs the Windows component store that SFC depends on, for example `DISM /Online /Cleanup-Image /RestoreHealth`. A common order is DISM first if SFC cannot fix files, then SFC again. Run them from an elevated terminal.

### Q18. Which commands do you use for basic Windows network troubleshooting?
**A:** `ipconfig /all` for IP, gateway and DNS; `ping` for basic reachability; `nslookup` for DNS answers; `tracert` for the path; and in PowerShell `Test-NetConnection server -Port 443` to test a specific TCP port, which ping cannot do.

### Q19. What is the difference between a service, a process and a startup program?
**A:** A process is a running program. A service is a background process managed by Windows that can start before sign-in, such as Print Spooler. A startup program launches when a user signs in. Check services in `services.msc` and startup apps in Task Manager.

### Q20. A printer is not printing. What do you check?
**A:** Power and paper/toner, correct default printer, print queue stuck jobs, Print Spooler service, driver, and network/USB connection. Print a test page from the printer itself to separate printer faults from PC faults. Clear stuck jobs before reinstalling drivers.

### Q21. What is BitLocker and why does IT use it?
**A:** BitLocker encrypts the whole drive so data cannot be read if a laptop is lost or the disk is removed. IT manages recovery keys centrally, for example in AD or Entra ID, because encryption without a recovery key can lock the company out of its own data.

### Q22. Why is `wmic` not recommended now, and what replaces it?
**A:** WMIC is deprecated and removed in newer Windows versions. Use PowerShell CIM cmdlets instead, for example `Get-CimInstance Win32_ComputerSystem`. Also remember Sysinternals tools such as PsExec are separate downloads, not built-in Windows commands.

---

## 3. Microsoft Entra ID

### Q23. What is Microsoft Entra ID?
**A:** Microsoft Entra ID (formerly Azure AD) is Microsoft's cloud identity service. It manages users, groups, app sign-ins, MFA, Conditional Access and device registration for Microsoft 365 and other cloud apps. AD is on-premises; Entra ID is cloud identity.

### Q24. What is the difference between domain join, Entra join and hybrid join?
**A:** Domain join trusts the on-premises AD domain. Entra join trusts the cloud identity and is managed by Intune, with no DC needed at sign-in. Hybrid join is domain-joined and also registered with Entra ID, so it gets Group Policy and cloud checks, but is the hardest to troubleshoot. Check a device with `dsregcmd /status`.

### Q25. What is Conditional Access?
**A:** Conditional Access checks signals at sign-in — user, location/IP, device compliance, sign-in risk and the app — then allows access, blocks it, or requires MFA or a compliant device. It needs Entra ID P1 or P2 licensing. Start policies in report-only mode and exclude break-glass emergency accounts so you never lock out all admins.

### Q26. What is the difference between MFA and 2FA?
**A:** 2FA means exactly two factors. MFA means two or more factors from different categories: something you know (password), have (phone/passkey) or are (fingerprint/face). Two passwords are not MFA. Passkeys and authenticator apps are stronger than SMS codes.

### Q27. What is SSO, and SAML vs OIDC/OAuth in simple words?
**A:** Single sign-on lets a user sign in once and access many apps. SAML is an older XML-based standard common in enterprise apps. OIDC is a modern identity layer on OAuth 2.0 used by many web and mobile apps; OAuth itself is mainly about authorised access to resources. In support work, the practical point is checking the app's federation settings, certificates and claims when SSO fails.

### Q28. What is PIM and why does it matter?
**A:** Privileged Identity Management makes admin roles eligible instead of permanently active. An admin activates the role just-in-time for a short time, with MFA, justification and sometimes approval, and the activation is logged. It needs Entra ID P2 or Entra ID Governance licensing for the users it manages. Global Administrator should almost never be permanently assigned for daily work.

### Q29. What is a break-glass account?
**A:** An emergency access account kept for the day normal admin sign-in fails, for example a Conditional Access mistake. Microsoft recommends two cloud-only emergency accounts with Global Administrator, excluded from policies carefully, strongly protected, monitored with alerts and tested regularly. Never use them for daily work.

### Q30. What is hybrid identity and Entra Cloud Sync / Connect?
**A:** Hybrid identity means the same user exists on-premises and in Entra ID. Sync tools copy AD users and groups to Entra ID so people use one identity for office and cloud. When a new joiner cannot sign in to Microsoft 365, check whether the account has synced before resetting the password repeatedly.

### Q31. A user is locked out of MFA. What do you do?
**A:** Verify the user's identity through the company process first — never bypass MFA on a phone request alone. Then check their registered methods in Entra ID, issue a Temporary Access Pass if policy allows, help them register a new authenticator or passkey, and confirm sign-in works before closing the ticket.

### Q32. What is the principle of least privilege?
**A:** Give each person and service only the access needed for the job, for only as long as needed. Use groups instead of direct permissions, narrower admin roles instead of Global Administrator, and review access regularly. Most damage in identity incidents comes from access that was wider than necessary.

---

## 4. Microsoft Intune

### Q33. What is Microsoft Intune?
**A:** Intune is Microsoft's cloud endpoint management service. It enrols devices, pushes configuration and apps, checks compliance, encrypts disks and can wipe company data from lost devices. It manages Windows, macOS, iOS and Android.

### Q34. What is Windows Autopilot?
**A:** Autopilot is modern provisioning, not disk imaging. A new laptop is registered to the company, shipped to the user, and on first sign-in it joins Entra ID, enrols in Intune and receives policies and apps automatically. The hardware hash or a vendor registration identifies the device.

### Q35. What is the difference between enrolment and compliance?
**A:** Enrolment means the device is registered and managed by Intune. Compliance means the device meets your rules, such as encryption on, OS version minimum and antivirus healthy. Conditional Access can then allow only compliant devices to reach company apps.

### Q36. A device shows non-compliant. How do you troubleshoot?
**A:** Open the device in Intune and read which setting failed — do not guess. Check last sync time, force a sync, confirm encryption/antivirus/OS version on the device, and check whether a policy conflict exists. Give policies time to apply before wiping or re-enrolling.

### Q37. What is the Enrollment Status Page (ESP)?
**A:** ESP shows progress while a new Autopilot device installs required policies and apps, and can block the user from the desktop until required items finish. If ESP stalls, check which app or policy is stuck; large or failing apps are a common cause.

### Q38. How do you deploy an app with Intune?
**A:** Package or select the app (Win32, MSI/LOB, Microsoft Store or web link), set install/uninstall commands and detection rules for Win32 apps, assign it to a user or device group as Required or Available, then pilot on a small group before company-wide rollout.

### Q39. What is the difference between wipe, retire and delete in Intune?
**A:** Wipe resets the device and removes company and personal data — use for lost company devices. Retire removes company management and company data but keeps personal data — use for BYOD leavers. Delete only removes the Intune record. Always confirm ownership and approval before wipe.

### Q40. Group Policy or Intune for a new remote laptop — which and why?
**A:** Intune with Entra join, because the device may never touch the office network or a domain controller. It still gets configuration, compliance and apps from the cloud. Keep Group Policy for domain-joined office devices and legacy settings that still need AD.

---

## 5. Networking

### Q41. What are the seven OSI layers?
**A:** Physical, Data Link, Network, Transport, Session, Presentation, Application. Use them to troubleshoot bottom-up: cable/link first, then IP, then port/service, then the application. Example: link light is Layer 1, switch MAC is Layer 2, IP routing is Layer 3, TCP port is Layer 4, HTTPS is Layer 7.
Read: https://techstack-it.blogspot.com/2026/02/osi-model-and-its-7-layers-explained.html

### Q42. TCP vs UDP — what is the difference?
**A:** TCP is connection-based, ordered and retransmits lost data — used by HTTPS, RDP and file sharing. UDP is connectionless and faster with no delivery guarantee — used by DNS queries, DHCP, voice and video. Always state the protocol with a port number, for example DNS is mainly UDP 53 but also TCP 53.

### Q43. Name common ports and their services.
**A:** DNS 53, DHCP 67/68, HTTP 80, HTTPS 443, Kerberos 88, LDAP 389, LDAPS 636, SMB 445, RDP 3389, SMTP 25, POP3 110, IMAP 143. Remember POP3/IMAP receive mail; SMTP sends and relays mail.
Read: https://techstack-it.blogspot.com/2026/02/port-numbers.html

### Q44. How does DHCP work?
**A:** DORA: the client Discovers, the server Offers an address, the client Requests it, and the server Acknowledges the lease. The lease includes IP address, subnet mask, default gateway and DNS servers. In AD, a DHCP server must be authorised, and static devices need addresses outside the pool or reservations/exclusions.

### Q45. What is DNS and which records matter in support?
**A:** DNS (Domain Name System) translates names to IP addresses. A record: name to IPv4. AAAA: IPv6. CNAME: alias to another name. MX: mail servers. PTR: reverse lookup, IP to name. SRV: locates services such as domain controllers. Wrong DNS is the first check in most AD sign-in problems.

### Q46. What is the difference between a switch and a router?
**A:** A switch connects devices inside one network using MAC addresses (Layer 2). A router connects different networks using IP addresses (Layer 3) and is the default gateway to other networks and the internet.

### Q47. A user cannot open a website but others can. How do you troubleshoot?
**A:** Check that PC only: cable/Wi-Fi, IP address (a 169.254 address means DHCP failed), gateway and DNS settings, `ping` the gateway, `nslookup` the site name, try another browser/site, and check proxy settings. Compare with a working PC on the same network.

### Q48. What is a subnet mask / CIDR in simple words?
**A:** It divides an IP address into network part and host part, deciding which addresses are local and which must go through the gateway. /24 means 255.255.255.0 and 254 usable host addresses. Wrong mask or gateway causes "works locally, fails outside" problems.

### Q49. Ping works but the application still fails. What next?
**A:** Ping only proves basic reachability. Test the actual port with `Test-NetConnection server -Port portnumber`, check DNS resolves to the right server, check firewall rules, and check whether the service is running on the server. Many firewalls also block ping while the app works, and the reverse happens too.

### Q50. What is NAT and why is it used?
**A:** Network Address Translation lets many private IP devices share one public IP address on the internet. It conserves public addresses and hides internal addressing, but it is not a firewall by itself — you still need proper firewall rules.

---

## 6. Cybersecurity

### Q51. Phishing vs spear phishing vs whaling?
**A:** Phishing is a bulk fake message to many people. Spear phishing is personalised for a specific person or team using their name or role. Whaling targets senior executives such as a CEO or CFO, usually to approve a large payment. Red flags: urgency, secrecy and authority — pause and verify on a known number.

### Q52. What do SPF, DKIM and DMARC do?
**A:** They protect a domain from email spoofing. SPF lists which servers may send for the domain. DKIM adds a cryptographic signature to messages. DMARC tells receivers what to do when SPF/DKIM checks fail and sends reports to the domain owner. All three together are the standard setup.

### Q53. Antivirus vs EDR vs XDR?
**A:** Antivirus blocks known malware, mainly by signatures and basic behaviour. EDR (Endpoint Detection and Response) watches endpoint behaviour, records activity and helps investigate and isolate a device. XDR extends that correlation across email, identity, cloud and endpoints. Modern Defender for Endpoint is EDR, not only antivirus.

### Q54. Hashing vs encryption vs salting?
**A:** Encryption is reversible with a key, for protecting data you need to read again. Hashing is one-way, used to verify passwords and file integrity. A salt is random data added before hashing each password so identical passwords produce different hashes and rainbow-table attacks fail.

### Q55. What do you do first when a user reports a suspicious email?
**A:** Tell them not to click or reply. Check the sender address and headers, search whether others received it, remove it from mailboxes if confirmed malicious, and check whether anyone clicked or entered credentials. If credentials were entered, reset the password, revoke sessions and check sign-in logs. Report through the company security process.

### Q56. What is ransomware and how does IT reduce the risk?
**A:** Ransomware encrypts files and demands payment. Reduce risk with patched systems, MFA, least privilege, email filtering, EDR, user awareness, and tested backups following 3-2-1 with an offline or immutable copy. A backup you never test-restore is only a hope.

### Q57. What is the difference between backup, HA and DR?
**A:** Backup is a copy of data to restore from. High availability keeps a service running through a component failure, such as a cluster. Disaster recovery is the plan to restore service after a major loss, measured by RTO (how fast) and RPO (how much data loss is acceptable).

### Q58. Full vs incremental vs differential backup?
**A:** Full copies everything. Incremental copies changes since the last backup of any type, so restore needs the full plus every incremental in order. Differential copies changes since the last full backup, so restore needs the full plus the latest differential only.

### Q59. What is a SOC and what does a SIEM do?
**A:** A Security Operations Center monitors and responds to security alerts. A SIEM such as Microsoft Sentinel collects logs from identity, endpoints, email and cloud, correlates them into incidents, and can run automated playbooks — with human approval before actions such as disabling accounts.

### Q60. How do you keep admin accounts safe?
**A:** Separate daily and admin accounts, phishing-resistant MFA, least-privilege roles, just-in-time activation through PIM instead of permanent Global Administrator, monitored break-glass accounts, and regular access reviews. Never share one admin password across a team.

---

## Quick-fire definitions

- **DNS:** Domain Name System — names to IP addresses.
- **DHCP:** Dynamic Host Configuration Protocol — automatic IP settings.
- **LDAP:** protocol used to query and manage directory services such as AD.
- **Kerberos:** AD authentication protocol using tickets; needs accurate time.
- **GPO:** Group Policy Object — settings applied to users/computers in AD.
- **OU:** Organisational Unit — container for policy and delegation.
- **MFA:** Multi-Factor Authentication — two or more factor categories.
- **SSO:** Single Sign-On — one sign-in for many apps.
- **EDR:** Endpoint Detection and Response.
- **SIEM:** Security Information and Event Management.
- **RTO / RPO:** recovery time objective / recovery point objective.
- **MSI:** Windows Installer package format.
- **PTR:** DNS reverse-lookup record, IP to name.
- **SMTP:** sends/relays mail. **POP3/IMAP:** receive mail.

## Last-day revision plan

1. Say Q4, Q7, Q25, Q36, Q47 and Q55 out loud — these are troubleshooting questions interviewers love.
2. Practise the commands in a lab: `gpresult /scope user /r`, `dsregcmd /status`, `repadmin /replsummary`, `Test-NetConnection`, `Get-ADUser` report-only checks.
3. Prepare one real example for each area: a lockout, a policy issue, an enrolment issue, a network issue and a phishing report. Use fake names and no company secrets.
4. If you do not know an answer, say how you would check it safely. Interviewers trust a safe method more than a guessed answer.

Blog: https://techstack-it.blogspot.com/
Scripts: https://github.com/tech-stack29/tech-stack-scripts
Watch: https://www.youtube.com/@Stack_Tech
