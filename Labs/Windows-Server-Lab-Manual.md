# Windows Server Lab Manual (download)

Companion download for the Tech Stack post:
[Windows Server Lab Manual](https://techstack-it.blogspot.com/2026/03/windows-server-lab-manual.html)

## Safety first

- Lab only: use isolated/internal VM networking, never bridge a lab DC to production.
- Use lab-only passwords; never reuse production or personal passwords.
- Take a snapshot before each exercise; do not snapshot-restore a production DC.
- Download installers only from Microsoft and verify checksums where provided.

## Lab build checklist

1. Create 2 VMs: `DC01` (Windows Server) and `CLIENT01` (Windows client).
2. Set static IP on DC01; point its DNS to itself (127.0.0.1) after AD DS install.
3. Rename servers, patch fully, set correct time zone.
4. Install AD DS, DNS and DHCP roles on DC01; promote to a new lab forest, e.g. `lab.local`.
5. Create OUs, lab users and groups; join CLIENT01 to the lab domain.
6. Practise Group Policy, folder permissions, backup and restore in the lab.

## Verify (read-only script)

Run [`../Blog-Posts/09-Windows-Server-Lab-Check.ps1`](../Blog-Posts/09-Windows-Server-Lab-Check.ps1)
and [`../Blog-Posts/13-AD-Setup-Check.ps1`](../Blog-Posts/13-AD-Setup-Check.ps1).
Both only report; they make no changes.
