# Microsoft Entra ID 🔐

Tech Stack — Simplifying IT. Blog: https://techstack-it.blogspot.com/

Microsoft Entra ID is the cloud identity service formerly called Azure AD.
This folder collects safe, read-only Microsoft Graph PowerShell examples.

> ⚠️ Test in a lab / test tenant first. Use least-privilege scopes,
> never store credentials or tokens in scripts, and review consent prompts.

## Install the Microsoft Graph PowerShell SDK (once)

```powershell
Install-Module Microsoft.Graph -Scope CurrentUser
```

## Read-only examples

```powershell
# Connect with read-only scopes only
Connect-MgGraph -Scopes 'User.Read.All', 'Group.Read.All'

# Who am I connected as?
Get-MgContext

# List the first 10 users (read-only)
Get-MgUser -Top 10 -Property DisplayName, UserPrincipalName, AccountEnabled |
    Select-Object DisplayName, UserPrincipalName, AccountEnabled

# Find one user (replace with a sample UPN from your tenant)
Get-MgUser -UserId 'jdoe@contoso.com' -Property DisplayName, UserPrincipalName, AccountEnabled

# List groups (read-only)
Get-MgGroup -Top 10 -Property DisplayName, MailEnabled, SecurityEnabled |
    Select-Object DisplayName, MailEnabled, SecurityEnabled

# Always disconnect when finished
Disconnect-MgGraph
```

## Safety checklist

- Prefer `*.Read.All` scopes for reporting; add write scopes only for a specific, approved change.
- Check `Get-MgContext` so you know which tenant you are connected to before running anything.
- Do not disable, delete or reset passwords from a script without a ticket, approval and a rollback plan.
- MFA and Conditional Access changes can lock everyone out — pilot with a small test group first, and keep a break-glass account.
