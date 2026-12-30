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


## Concepts in detail
- **OSI model:** Physical, Data Link, Network, Transport, Session, Presentation, Application. Troubleshoot bottom-up: cable/link -> IP -> gateway -> DNS -> port -> app.
- **DNS:** A (name->IPv4), AAAA (IPv6), CNAME (alias), MX (mail), PTR (reverse), SRV (service location, AD DCs), TXT (SPF/DKIM/DMARC verification).
- **DHCP:** DORA (Discover Offer Request Ack); in AD, DHCP server must be authorised; keep exclusion range for static IPs (DCs, servers, printers).
- **Ports to know:** DNS 53, DHCP 67/68, HTTP 80, HTTPS 443, SMB 445, LDAP 389, LDAPS 636, Kerberos 88, RDP 3389, SSH 22. State TCP/UDP with the port.
- **TCP vs UDP:** TCP reliable/ordered (web, file), UDP fast/no guarantee (DNS queries, voice, DHCP).

## Commands
```powershell
ipconfig /all
ping 192.168.10.10
Test-NetConnection dc01 -Port 389
nslookup techstack.local
tracert 8.8.8.8
arp -a
Get-NetIPConfiguration
```
ping success does not prove the application port is open - Test-NetConnection checks the port.

## Troubleshooting flow
1. ipconfig: valid IP or APIPA 169.254.x.x? Gateway and DNS correct?
2. Ping gateway, then DC/server by IP, then by name (separates routing vs DNS).
3. Test the exact port, then check firewall both ends.
4. DHCP snooping on switches blocks rogue DHCP servers; only trusted uplink ports may offer addresses.

## Interview points
- What happens when you type a website name (DNS -> TCP -> TLS -> HTTP).
- Private vs public IP; NAT purpose; subnet mask in simple words.
- VPN vs direct internet access for remote users.

## Lab practise
Isolated lab network: static DC, DHCP scope with exclusion, break client DNS and fix it, capture ping/nslookup/Test-NetConnection results for same fault.

## Common mistakes
- Two DHCP servers fighting; static IP inside DHCP pool without reservation/exclusion; DNS pointing to router for domain clients; opening firewall ports without source restriction.
