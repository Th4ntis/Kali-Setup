# Kali tooling deployment

Install a full offensive-tooling loadout onto a Kali attacker box, on whatever
platform you run it. There is **one role** and **two deployment wrappers** that
point at it, so the tooling is defined once and deployed the same way everywhere.
If you would rather not touch Ansible at all, **`Kali-Setup.sh`** is a run-it-on-the-box
script that sets up a whole workstation in one shot.

## What's here

| Item | What it is | Use it when |
|---|---|---|
| **`kali_tools/`** | The Ansible **role** - the single source of truth for what the Ansible flows install (apt packages, pipx tools, `~/Tools` repos). Does nothing on its own. | You never run this directly; the two wrappers below invoke it. |
| **`kali-ludus/`** | **Ludus** deployment: a Kali range config that applies the role. | You deploy through Ludus. |
| **`kali-standalone/`** | **Proxmox / QEMU / VMware** deployment: a playbook + per-platform inventories that apply the role over SSH. | You built the VM yourself on any non-Ludus hypervisor. |
| **`Kali-Setup.sh`** | A standalone **bash/zsh script** you run on the Kali box itself - no Ansible, no inventory, no control node. Installs the tooling **plus** personal workstation setup (zsh/oh-my-zsh + powerlevel10k, dotfiles, fonts, tmux, wallpapers, Chrome). | You just want one box set up fast and do not want to use roles or flows. |
| **`deploy-guides/`** | Per-hypervisor, end-to-end instructions (Ludus, Proxmox, VMware, QEMU) that also cover building the VM. | You want a step-by-step from a blank hypervisor. |

```
kali_tools/              # the role (canonical, one copy)
├── tasks/ defaults/ meta/
└── README.md            # full list of what it installs

kali-ludus/
├── range-config.yml     # one Kali VM that applies kali_tools
└── README.md

kali-standalone/
├── ansible.cfg          # roles_path=.. -> finds ../kali_tools
├── deploy.yml           # applies kali_tools to the kali host
├── inventory/
│   ├── qemu.ini
│   ├── proxmox.ini
│   └── vmware.ini
└── README.md

deploy-guides/           # per-hypervisor end-to-end guides
Kali-Setup.sh            # no-Ansible bootstrap, run directly on the Kali box
```

## How they relate

`kali_tools/` is the **role**: it describes *what to install* but has no target and
nothing invokes it. `kali-ludus/` and `kali-standalone/` are the **harnesses** that
point at a VM and apply the role. Both reference the one canonical role outward (no
copies, no symlinks), so editing `kali_tools/` once updates every deployment path.

```
                 kali_tools/   (role: what to install)
                  /        \
       kali-ludus/          kali-standalone/
       (Ludus flow)         (Proxmox / QEMU / VMware flow)
```

## Quick start

**Ludus**
```bash
cd kali-ludus
ludus ansible role add -d ../kali_tools
ludus range config set -f range-config.yml
ludus range deploy
```

**Proxmox / QEMU / VMware** (build the VM first, then:)
```bash
cd kali-standalone
# edit inventory/<platform>.ini with the VM's IP / port / creds
ansible-playbook deploy.yml -i inventory/qemu.ini      # or proxmox.ini / vmware.ini
```

See each folder's `README.md` for reference, or the per-hypervisor, end-to-end guides
in `deploy-guides/` (Ludus, Proxmox, VMware, QEMU) that also cover building the VM.

## Simple setup without Ansible (`Kali-Setup.sh`)

`Kali-Setup.sh` is the quick path for people who do not want roles or flows: a single
script you copy onto a Kali box and run. It provisions a complete personal workstation,
not just the attack tooling.

**What it does**, beyond the tooling the role installs:

- Full **apt** tool set, **pipx** tools (NetExec, ManSpider, DonPAPI, Certipy, Coercer,
  mitm6, lsassy, pypykatz, ldeep, adidnsdump, Shodan, DeHashed), and many repos under
  `~/Tools` (AzureHound, PEASS-ng, PCredz, SecLists, krbrelayx, PetitPotam, PKINITtools,
  SMBCrunch, hcxtools, and more).
- **Workstation setup** the Ansible role deliberately leaves out: zsh + oh-my-zsh +
  powerlevel10k, the author's dotfiles, Meslo fonts, terminator + tmux config, GOPATH,
  Google Chrome, Bettercap, and desktop wallpapers.

**Run it on the Kali VM** (not from a control node):

```bash
# on the Kali box
chmod +x Kali-Setup.sh
./Kali-Setup.sh          # uses sudo internally; prompts as needed
# reboot when it finishes so all changes take effect
```

> [!note] How it differs from the role / flows
> - It runs **on the box itself** over a shell, so there is no inventory, SSH, or Ludus
>   involved - just copy and run.
> - It is **opinionated and personal** (installs the author's shell, dotfiles, fonts,
>   wallpapers). The `kali_tools` role installs tooling only, which is better when you
>   want a clean, repeatable attacker image.
> - It is **not idempotent** - it assumes a fresh Kali install and may error or duplicate
>   work if re-run. The role is safe to re-run.
> - Source / updates: <https://github.com/Th4ntis/Kali-Setup>.

## Notes

- **Keep the folders as siblings.** The wrappers depend on `../kali_tools` being in
  place, so do not move `kali-ludus/` or `kali-standalone/` away from the role.
- **Internet egress is required** on the Kali VM during setup (both the role and the
  script do `apt`, `pipx install`, and `git clone`).
- The `Kali-Lab/` and `AD-Lab/` projects are independent. The AD lab deploys its Kali
  attacker as a plain box and no longer applies this role, so the two labs can be used
  (or moved) separately.

---

## AI Assistance Disclaimer

Some of this project was developed with the assistance of **Claude Code**. AI was used
to help structure, and refine the documentation as well as the configuration here. All
AI-generated content was reviewed, tested, and validated by a human before inclusion.
Any errors are my own.
