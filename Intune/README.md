# Microsoft Intune 📱

Tech Stack — Simplifying IT. Blog: https://techstack-it.blogspot.com/

This folder collects safe Intune notes and read-only checks.

> ⚠️ Test in a lab / test tenant first. Pilot every policy and app with a
> small test group before assigning it to everyone. Never wipe or retire a
> device from a script without approval — wipe is destructive.

## Read-only device check with Microsoft Graph

```powershell
Install-Module Microsoft.Graph -Scope CurrentUser   # once only

# Read-only scope for managed devices
Connect-MgGraph -Scopes 'DeviceManagementManagedDevices.Read.All'

# Confirm which tenant you are connected to
Get-MgContext

# List the first 10 managed devices (read-only)
Get-MgDeviceManagementManagedDevice -Top 10 |
    Select-Object DeviceName, OperatingSystem, ComplianceState, LastSyncDateTime

Disconnect-MgGraph
```

## Check Intune enrolment on a Windows device (read-only)

```powershell
dsregcmd /status
```

Look for `AzureAdJoined : YES` and the `MDM` URLs in the output.

## Safety checklist

- Assign new compliance / configuration policies to a pilot group first.
- Check assignment filters and group membership before saving.
- `Retire` removes company data; `Wipe` factory-resets the device. Both need a ticket and user confirmation.
- Export / document current settings before changing a policy that many devices use.
