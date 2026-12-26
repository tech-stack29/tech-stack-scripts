# Windows Shortcuts and Commands ⌨️

Tech Stack — Simplifying IT. Blog: https://techstack-it.blogspot.com/

> ⚠️ Some commands below change settings or policy. Test in a lab first, and only run commands you understand.

## Keyboard shortcuts

| Shortcut | Action |
| --- | --- |
| `Win + R` | Run dialog |
| `Win + E` | File Explorer |
| `Win + L` | Lock the computer |
| `Win + D` | Show / hide desktop |
| `Win + I` | Settings |
| `Win + X` | Power-user menu |
| `Win + Tab` | Task View |
| `Win + Shift + S` | Screenshot (Snipping Tool) |
| `Win + V` | Clipboard history |
| `Win + .` | Emoji panel |
| `Ctrl + Shift + Esc` | Task Manager |
| `Alt + Tab` | Switch between open apps |
| `Win + Left / Right` | Snap window to half the screen |

## Run commands (`Win + R`)

| Command | Opens |
| --- | --- |
| `cmd` | Command Prompt |
| `powershell` | Windows PowerShell |
| `services.msc` | Services |
| `eventvwr.msc` | Event Viewer |
| `gpedit.msc` | Local Group Policy Editor (Pro/Enterprise) |
| `lusrmgr.msc` | Local Users and Groups (Pro/Enterprise) |
| `compmgmt.msc` | Computer Management |
| `devmgmt.msc` | Device Manager |
| `diskmgmt.msc` | Disk Management |
| `ncpa.cpl` | Network Connections |
| `appwiz.cpl` | Programs and Features |
| `sysdm.cpl` | System Properties |
| `control` | Control Panel |
| `msinfo32` | System Information |
| `dxdiag` | DirectX Diagnostic Tool |
| `regedit` | Registry Editor (take a backup first!) |
| `dsa.msc` | Active Directory Users and Computers (RSAT / domain controller) |
| `gpmc.msc` | Group Policy Management (RSAT / domain controller) |
| `mrt` | Windows Malicious Software Removal Tool |

## Useful commands (Command Prompt / PowerShell)

```bat
ipconfig /all          :: Full IP configuration (read-only)
ipconfig /flushdns     :: Clear the DNS cache
ping contoso.com       :: Test connectivity (replace with your host)
nslookup contoso.com   :: DNS lookup
tracert contoso.com    :: Trace the route to a host
hostname               :: Show the computer name
whoami                 :: Show the current user
whoami /groups         :: Show your group memberships
gpresult /r            :: Group Policy summary (read-only)
gpupdate /force        :: Refresh Group Policy (changes policy - use with care)
systeminfo             :: OS and hardware summary
netstat -ano           :: Listening ports and process IDs
```

```powershell
Get-ComputerInfo                      # System details (read-only)
Get-Service | Where-Object Status -eq 'Running'
Get-EventLog -LogName System -Newest 20
Test-Connection -ComputerName contoso.com -Count 4
Get-NetIPAddress -AddressFamily IPv4
```
