# kali_tools

Ansible role that installs the offensive tooling used in the LDAP Enumeration
Cheatsheet onto a Kali VM, so the attacker box comes up ready to use with no
manual setup.

## Usage

Reference the role from a playbook that targets your Kali host:

```yaml
- name: Install offensive tooling on Kali
  hosts: kali
  roles:
    - kali_tools
```

Run it:

```bash
ansible-playbook deploy.yml
# or limit to this role if it is one of several:
ansible-playbook site.yml --tags kali_tools
```

The host just needs SSH reachability, sudo, and internet egress during the run.
See the `deploy-guides/` folder for end-to-end, per-hypervisor instructions
(Ludus, Proxmox, VMware, QEMU), or the `kali-standalone/` and `kali-ludus/`
project folders for reference.

## What it installs

- **apt:** build-essential, python3-dev, libffi-dev, libssl-dev, nmap,
  impacket-scripts, responder, wordlists, sprayhound, bloodhound.py, bloodyad,
  tesseract-ocr, antiword, enum4linux, enum4linux-ng, hydra, hashcat, john, pipx,
  evil-winrm
- **pipx (as `kali`):** NetExec (`netexec`/`nxc`), MANSPIDER, DonPAPI,
  Certipy (`certipy`), Coercer, mitm6, lsassy, pypykatz, ldeep, adidnsdump
- **pip:** ldapdomaindump (user)
- **~/Tools (as `kali`):** smbspray (cloned + requirements), kerbrute v1.0.3 binary,
  krbrelayx, PetitPotam, pyGPOAbuse, targetedKerberoast, gMSADumper, and PKINITtools
  (cloned + requirements)
- Decompresses `/usr/share/wordlists/rockyou.txt`
- Removes the default `~/Music ~/Pictures ~/Public ~/Templates ~/Videos
  ~/Documents ~/Projects` folders

## Notes

- Variables in `defaults/main.yml`: `kali_user` (default `kali`) and `kali_home`.
  Override via play/inventory vars if your VM uses a different login user.
- User-space installs run as `kali` so the binaries are on that user's PATH
  (`~/.local/bin`). Re-open the shell after the first run to pick up the updated PATH.
- Idempotent: apt/pip/git are state-based and the pipx/gunzip steps are guarded
  with `creates`, so repeat runs are safe.
- The final step deletes unneeded directories under `~/` on the Kali box for a
  cleaner home directory.

---

## AI Assistance Disclaimer

Some of this project was developed with the assistance of **Claude Code**. AI was
used to help write, structure, and refine documentation and configuration for this
role. All AI-generated content was reviewed, tested, and validated by a human
before inclusion. Any errors are my own.
