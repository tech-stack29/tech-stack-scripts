# Microsoft Entra ID (Azure AD) Lab Setup (download)

Companion download for the Tech Stack post:
[Step-by-Step Azure AD Lab Setup](https://techstack-it.blogspot.com/2026/03/step-by-step-azure-ad-lab-setup-for.html)

## Safety first

- Use a separate lab tenant and lab-only users; never practise in a production tenant.
- Turn on MFA for every lab admin account; keep one break-glass account documented securely.
- Use least privilege: daily work in a standard account, admin roles only when needed.
- Never store passwords, client secrets or tokens in scripts, screenshots or this repository.

## Lab checklist

1. Create the lab tenant and verify a lab domain if available.
2. Create lab users, groups and an administrative unit.
3. Enable security defaults or a Conditional Access policy requiring MFA (report-only first).
4. Join a lab VM/device to Entra ID and confirm state with `dsregcmd /status`.
5. Practise password reset, group membership and sign-in logs.

## Verify (read-only script)

Run [`../Blog-Posts/12-Entra-ID-Lab-Check.ps1`](../Blog-Posts/12-Entra-ID-Lab-Check.ps1).
It only reports device join state; it makes no changes.
