# Kali Setup
Disclaimer: I did NOT create or develop any of these tools

This is still a work in a progress as I am adding additional tools and updating the script as I got. Any constructive criticism welcome or any other tool suggestions are welcome as well. This is a script to setup a fresh install of [Kali Linux](https://www.kali.org/). This will setup some keyboard shortcuts I use, power settings, etc.

# Kali-Setup.sh
```
git clone --quiet https://github.com/Th4ntis/Kali-Setup.git ~/Kali-Setup > /dev/null
chmod +x Kali-Setup.sh
./Kali-Setup.sh
```

## Description
* `Kali-Setup.sh`
  * Adds GO Path and pipx path to .zshrc.
  * Installs Bettercap via GO.
  * Add users to the vboxusers group.
  * Installs my preferred tools/dependencies/drivers via apt, and pipx.
  * Clones additional tools into `~/Tools/` as well as installs some to system.
 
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
