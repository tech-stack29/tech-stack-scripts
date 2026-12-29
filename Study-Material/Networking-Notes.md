# Networking — Revision Notes

## OSI model in one line each
7 Application, 6 Presentation, 5 Session, 4 Transport (TCP/UDP, ports), 3 Network (IP, routing), 2 Data Link (MAC, switch), 1 Physical (cable/Wi-Fi). Troubleshoot bottom-up: link → IP → gateway → DNS → app.
Read: https://techstack-it.blogspot.com/2026/02/osi-model-and-its-7-layers-explained.html

## Ports to memorise
DNS 53, DHCP 67/68, HTTP 80, HTTPS 443, Kerberos 88, LDAP 389, LDAPS 636, SMB 445, RDP 3389, WinRM 5985/5986.
Read: https://techstack-it.blogspot.com/2026/02/port-numbers.html

## AD networking
Clients must use DCs for DNS. Replication and logon need their ports open between DCs and clients; a firewall change can look like an AD failure.
Read: https://techstack-it.blogspot.com/2026/02/active-directory-ad-replication-ports.html
Read: https://techstack-it.blogspot.com/2026/02/dns-in-active-directory.html

## Quick checks
```powershell
ipconfig /all
ping gateway-address
Resolve-DnsName example.local
Test-NetConnection server-name -Port 443
```
