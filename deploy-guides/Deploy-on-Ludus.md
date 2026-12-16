---
tags: [kali, tooling, ludus, deploy]
---

# Deploy kali_tools on Ludus

Ludus provisions the Kali VM and runs the role for you. You only install the role and
point your range at the shipped config.

Uses: `../kali-ludus/`.

---

## Prerequisites

- A working Ludus server, with the `ludus` CLI configured against it.
- A Kali template built on the Ludus server (`ludus templates list`).
- Internet reachable during the deploy (the role pulls packages and clones tool repos).

---

## Step 1 - Install the role on the Ludus server

The role is at `Kali-Lab/kali_tools`:

```bash
ludus ansible roles add -d /path/to/Kali-Lab/kali_tools
ludus ansible roles list          # confirm it registered as `kali_tools`
```

If it registered under a different name, adjust the `roles:` entry in the range config
in Step 2.

---

## Step 2 - Load the range config

The config is in `Kali-Lab/kali-ludus/range-config.yml` (one Kali VM that applies
`kali_tools`).

```bash
cd Kali-Lab/kali-ludus

# optional: back up your current range config
ludus range config get > my-previous-config.yml

ludus range config set -f range-config.yml
```

Before applying, open `range-config.yml` and check the `template:` matches
`ludus templates list` and the `roles: [kali_tools]` entry matches Step 1. The block
keeps `block_internet: false` so the tooling can install.

> **Adding to an existing range?** Instead of replacing your config, paste the single
> VM block from `range-config.yml` into your current config under `ludus:`, then set it.

---

## Step 3 - Deploy

```bash
ludus range deploy
ludus range logs -f          # watch the install run
```

The install is lengthy (large apt set, pipx tools, git clones). When it finishes,
`ludus range status` shows the VM **deployed** with no failed tasks.

To re-run only the role later (after editing it, no rebuild):

```bash
ludus ansible roles add -d /path/to/Kali-Lab/kali_tools   # push the new version
ludus range deploy -t user-defined-roles                  # roles only
```

---

## Step 4 - Connect and verify

```bash
ludus user wireguard > ludus.conf    # your VPN config; bring the tunnel up
ludus range access                   # how to reach the Kali VM (RDP/SSH/console)
```

On the Kali box:

```bash
netexec --version
certipy --version
ls ~/Tools                           # krbrelayx, PetitPotam, PKINITtools, etc.
ls /usr/share/wordlists/rockyou.txt  # decompressed by the role
```

(Re-open the shell after first deploy so `~/.local/bin` is on PATH.)

---

## Customise

Override the role's defaults in the VM's `role_vars:` in `range-config.yml` (for
example `kali_user` if your template's login differs). Defaults are in
`../kali_tools/defaults/main.yml`; the full tool list is in `../kali_tools/README.md`.

## Troubleshooting

- **"role not found"**: the `roles:` name must match `ludus ansible roles list`.
- **Install steps fail to download**: the VM has no internet - ensure
  `block_internet: false` and the range can reach the internet during deploy.
