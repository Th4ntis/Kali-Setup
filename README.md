# Kali Setup
Disclaimer: I did NOT create or develop any of these tools

This is still a work in a progress as I am adding additional tools and updating the script as I got. Any constructive criticism welcome or any other tool suggestions are welcome as well. This is a script to setup a fresh install of [Kali Linux](https://www.kali.org/). This will setup some keyboard shortcuts I use, power settings, etc.

# Running
```
git clone --quiet https://github.com/Th4ntis/Kali-Setup.git ~/Kali-Setup > /dev/null
chmod +x Kali-Setup.sh
./Kali-Setup.sh
```

## Description
* `Kali-Setup.sh`
  * Adds GO Path and pipx path to .zshrc
  * Installs Bettercap via GO
  * Add users to the vboxusers group
  * Installs the following tools/dependencies/drivers via apt:
    * terminator
    * neo4j
    * bloodhound
    * bloodhound.py
    * amass
    * pipx
    * git
    * xclip
    * realtek-rtl88xxau-dkms
    * dkms
    * libcurl4-openssl-dev
    * libssl-dev
    * zlib1g-dev
    * libnetfilter-queue-dev
    * libusb-1.0-0-dev
    * libpcap-dev
    * flameshot
    * bridge-utils
    * xfce4-dev-tools
    * pkg-config
    * golang-gir-gio-2.0-dev
    * libgtk-3-dev
    * libwnck-3-dev
    * libxfce4ui-2-dev
    * libxfce4panel-2.0-dev
    * docker.io
    * docker-compose
    * golang-go
    * gpsd
    * gpsd-clients
    * gpsd-tools
    * xorg
    * xrdp
    * autorecon
    * tesseract-ocr
    * antiword
  * Installs the following via pipx:
    * [NetExec](https://github.com/Pennyw0rth/NetExec)
    * [DeHashed-API-Tool](https://github.com/hmaverickadams/DeHashed-API-Tool)
    * [ShodanCli](https://github.com/achillean/shodan-python)
    * [DonPapi](https://github.com/login-securite/DonPAPI)
    * [ManSpider](https://github.com/blacklanternsecurity/MANSPIDER)
    * [Certipy-AD](https://github.com/ly4k/Certipy)
    * [Coercer](https://github.com/p0dalirius/Coercer)
  * Grabs the following tools and put them into `~/Tools/` as well as installs some to system:
    * [PEASS-ng](https://github.com/peass-ng/PEASS-ng)
    * [PCredz](https://github.com/lgandx/PCredz)
    * [OneDrive_User_Enum](https://github.com/nyxgeek/onedrive_user_enum)
    * [GNmap Parser](https://github.com/jasonjfrank/gnmap-parser)
    * [Google Chrome](https://www.google.com/chrome/)
    * [Nessus](https://www.tenable.com/products/nessus)
    * [HCXDumpTool](https://github.com/ZerBea/hcxdumptool)
    * [HCXTools](https://github.com/ZerBea/hcxtools)
    * [Hashcat Utilities](https://github.com/hashcat/hashcat-utils)
    * [Kerbrute](https://github.com/ropnop/kerbrute)
    * [SMBCrunch](https://github.com/Raikia/SMBCrunch)
    * [SMBSpray](https://github.com/absolomb/smbspray)
    * [krbrelayx](https://github.com/dirkjanm/krbrelayx)
    * [PetitPotam](https://github.com/topotam/PetitPotam)
 
You can start/enable SSH and RDP for remore access with:
```
sudo systemctl start ssh
```
```
sudo systemctl enable ssh
```
```
sudo systemctl start xrdp
```
```
sudo systemctl enable xrdp
```

# Kali Tools on Ludus

Installs the offensive tooling used in the LDAP Enumeration Cheatsheet onto the
Ludus Kali VM during `ludus range deploy`, so the attacker box comes up ready to
use with no manual setup.

## Usage

Attach to the Kali VM in your range config:

```yaml
  - vm_name: "{{ range_id }}-kali"
    template: kali-x64-desktop-template
    linux: true
    roles:
      - ludus_kali_tools
```

Install and deploy:

```bash
ludus ansible role add -d /path/to/ludus_kali_tools
ludus range deploy -r <RANGE_ID>
# or: ludus range deploy -r <RANGE_ID> --only-roles ludus_kali_tools
```

## What it installs

- **apt:** build-essential, python3-dev, libffi-dev, libssl-dev, nmap,
  impacket-scripts, responder, wordlists, sprayhound, bloodhound.py, bloodyad,
  tesseract-ocr, antiword, enum4linux, enum4linux-ng, hydra, pipx, evil-winrm
- **pipx (as `kali`):** NetExec (`netexec`/`nxc`), MANSPIDER, DonPAPI, Certipy (`certipy`)
- **pip:** ldapdomaindump (user)
- **~/Tools (as `kali`):** smbspray (cloned + requirements), kerbrute v1.0.3 binary
- Decompresses `/usr/share/wordlists/rockyou.txt`
- Removes the default `~/Music ~/Pictures ~/Public ~/Templates ~/Videos
  ~/Documents ~/Projects` folders

## Notes

- Variables in `defaults/main.yml`: `kali_user` (default `kali`) and `kali_home`.
  Override via `role_vars` if your template uses a different login user.
- User-space installs run as `kali` so the binaries are on that user's PATH
  (`~/.local/bin`). Re-open the shell after first deploy to pick up the updated PATH.
- Idempotent: apt/pip/git are state-based and the pipx/gunzip steps are guarded
  with `creates`, so redeploys are safe.
- The final step deletes unneeded directories under `~/` on the Kali box for a cleaner home directory.

---

## AI Assistance Disclaimer

Some of this project was developed with the assistance of **Claude Code**. AI was used to help write, structure, and refine documentation and configuration for the Vulnerable AD Ludus lab.

All AI-generated content was reviewed, tested, and validated by a human before inclusion. Any errors are my own.
