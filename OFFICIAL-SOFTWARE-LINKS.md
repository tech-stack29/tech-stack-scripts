# Official Software Links

A Tech Stack index of official download and administration links for common IT, lab and productivity software. This page supports the [Tech Stack blog](https://techstack-it.blogspot.com/) and the labs in this repository.

Last updated: 27 December 2026

> [!IMPORTANT]
> **Disclaimer — official sources only.** Every download below links to the software vendor's or project's own official website. This page does not host software and does not link to mirrors, repacks, cracks, key generators, licence-bypass tools or unofficial installers. Tech Stack is **not affiliated with, sponsored by or endorsed by** Microsoft or any other vendor or project named here. All product names and trademarks belong to their respective owners.
>
> A link being listed here does **not** grant a licence. Before downloading or installing anything, read the vendor's licence terms and confirm that your intended use — personal, lab, evaluation, educational or commercial/production — is permitted. Trial and evaluation software may be time-limited, feature-limited or restricted to non-production use. If in doubt, ask the vendor or your organisation's licensing contact.

## Microsoft and Windows

| Software | Official source | Notes |
| --- | --- | --- |
| Windows 11 | [Microsoft software download](https://www.microsoft.com/en-gb/software-download/windows11) | A valid Windows licence is still required for activation and use. |
| Microsoft Evaluation Center | [Microsoft Evaluation Center](https://www.microsoft.com/en-us/evalcenter/) | Official trial and evaluation downloads; check each product's evaluation period and terms. |
| Windows Server evaluation | [Evaluate Windows Server](https://www.microsoft.com/en-us/evalcenter/evaluate-windows-server-2025) | For evaluation and lab testing only unless properly licensed for production. |
| PowerShell | [Install PowerShell — Microsoft Learn](https://learn.microsoft.com/en-us/powershell/scripting/install/installing-powershell) | Official installation guidance for Windows, Linux and macOS. |
| Sysinternals Suite | [Sysinternals — Microsoft Learn](https://learn.microsoft.com/en-us/sysinternals/downloads/sysinternals-suite) | Official Microsoft troubleshooting utilities. |
| Remote Server Administration Tools (RSAT) | [RSAT — Microsoft Learn](https://learn.microsoft.com/en-us/windows-server/remote/remote-server-administration-tools) | Official guidance for installing Windows Server management tools. |
| Visual Studio Code | [Visual Studio Code download](https://code.visualstudio.com/download) | Check extension licences separately. |
| Microsoft Edge | [Microsoft Edge download](https://www.microsoft.com/en-gb/edge/download) | Official browser download. |

### Official Microsoft administration portals

- [Microsoft 365 admin centre](https://admin.microsoft.com/)
- [Microsoft Entra admin centre](https://entra.microsoft.com/)
- [Microsoft Intune admin centre](https://intune.microsoft.com/)
- [Azure portal](https://portal.azure.com/)

Only sign in to these portals from links you trust, and check the domain in your browser's address bar before entering credentials.

## Linux, virtualisation and containers

| Software | Official source | Notes |
| --- | --- | --- |
| Ubuntu | [Ubuntu download](https://ubuntu.com/download) | Verify the published SHA256 checksum before use. |
| Debian | [Debian installation images](https://www.debian.org/distrib/) | Use the official images and checksum files. |
| Rocky Linux | [Rocky Linux download](https://rockylinux.org/download) | Verify the published checksum. |
| AlmaLinux | [Get AlmaLinux](https://almalinux.org/get-almalinux/) | Verify the published checksum. |
| Oracle VirtualBox | [VirtualBox downloads](https://www.virtualbox.org/wiki/Downloads) | Check the licence terms, including for the Extension Pack. |
| Docker Desktop | [Docker Desktop](https://www.docker.com/products/docker-desktop/) | Licence terms vary by organisation size and use; check before commercial use. |

## Development and IT tools

| Software | Official source | Notes |
| --- | --- | --- |
| Git | [Git downloads](https://git-scm.com/downloads) | Official installers and source. |
| Python | [Python downloads](https://www.python.org/downloads/) | Official installers; verify checksums where published. |
| Node.js | [Node.js download](https://nodejs.org/en/download) | Choose an LTS release for stability unless you need a newer version. |
| PuTTY | [PuTTY latest release](https://www.chiark.greenend.org.uk/~sgtatham/putty/latest.html) | Official PuTTY download page. |
| WinSCP | [WinSCP download](https://winscp.net/eng/download.php) | Official SFTP/SCP client download. |
| Wireshark | [Wireshark download](https://www.wireshark.org/download.html) | Only capture traffic on networks and systems you are authorised to test. |
| Nmap | [Nmap download](https://nmap.org/download.html) | Only scan systems you own or have written permission to test. |
| 7-Zip | [7-Zip download](https://www.7-zip.org/download.html) | Official archiver download. |
| Notepad++ | [Notepad++ downloads](https://notepad-plus-plus.org/downloads/) | Official editor downloads. |
| Rufus | [Rufus](https://rufus.ie/en/) | Official bootable USB tool; double-check the target drive before writing. |
| KeePassXC | [KeePassXC download](https://keepassxc.org/download/) | Official password-manager downloads; verify signatures where provided. |

## Browsers, productivity and media

| Software | Official source | Notes |
| --- | --- | --- |
| Mozilla Firefox | [Firefox download](https://www.mozilla.org/en-GB/firefox/new/) | Official browser download. |
| Google Chrome | [Chrome download](https://www.google.com/chrome/) | Official browser download; business deployment terms may differ. |
| LibreOffice | [LibreOffice download](https://www.libreoffice.org/download/download-libreoffice/) | Official office-suite download. |
| VLC media player | [VLC download](https://www.videolan.org/vlc/) | Official VideoLAN download. |
| OBS Studio | [OBS Studio download](https://obsproject.com/download) | Official recording and streaming software. |
| GIMP | [GIMP downloads](https://www.gimp.org/downloads/) | Official image-editor downloads. |
| Blender | [Blender download](https://www.blender.org/download/) | Official 3D creation suite download. |

## Licence and lab-evaluation checklist

Before installing anything in a lab or production environment:

1. **Use the official source.** Download only from the vendor or project domain linked above — never from a search advert, file-sharing site or unknown mirror.
2. **Read the licence.** Confirm the licence covers your use case, number of users/devices, organisation size and environment (lab, evaluation or production).
3. **Respect evaluation limits.** Do not use trial or evaluation software in production, extend an evaluation beyond its permitted period, or bypass activation or licensing controls.
4. **Isolate the lab.** Test in a virtual machine or isolated network, take snapshots first, and do not use production data unless the licence and your organisation's policies allow it.
5. **Plan the exit.** Note the evaluation expiry date, and either remove the software, convert it to a properly licensed installation or rebuild the lab when the evaluation ends.
6. **Back up and test.** Back up important data and test updates and installers in the lab before any production rollout.

## Verify the checksum before installing

Where the vendor publishes a checksum (usually SHA256) or a digital signature, verify your download against the value on the **official** download page. Do not trust a checksum copied from a third-party site. If the values do not match exactly, delete the file and download it again from the official source.

Windows PowerShell:

```powershell
Get-FileHash -Algorithm SHA256 .\downloaded-file.iso
Get-AuthenticodeSignature .\downloaded-installer.exe
```

Linux or macOS:

```bash
sha256sum downloaded-file.iso
```

Compare the output character-for-character with the checksum published by the vendor for that exact file name and version.

## No affiliation and link maintenance

Tech Stack provides these links for convenience and education only. Listing a product is not an endorsement, and no affiliation with any vendor or project is implied. Vendors may change download pages, licence terms, evaluation periods and checksums at any time, so always check the official page for the current terms before downloading.

Found a broken link, or want to suggest an addition? Please open an issue in this repository. Suggestions will only be accepted if they point to the vendor's or project's official website and comply with the licence and official-sources-only rules above.
