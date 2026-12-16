# kali-ludus

**Ludus** deployment of the `kali_tools` role: stand up a Kali attacker box with
all the offensive tooling pre-installed.

```
kali-ludus/
└── range-config.yml   # Ludus range: one Kali VM that applies the role
```

> [!note] Single canonical role
> The role is not copied in here. It lives once at `../kali_tools` (shared with the
> AD lab and `kali-standalone/`); you register that folder with Ludus (see Deploy).

> [!note] Why this is different from kali-standalone
> Ludus runs Ansible for you and generates its own inventory, so there is no
> playbook or inventory here. You register the role with Ludus and reference it by
> name in the range config. For Proxmox/QEMU/VMware, use `kali-standalone/` instead.

## Prerequisites

- A working Ludus server (`ludus` CLI configured against it).
- A Kali template available (`ludus templates list`).

## Deploy

```bash
# 1. Register the canonical role with Ludus (registers as `kali_tools` from the folder name)
ludus ansible role add -d ../kali_tools
ludus ansible roles list            # confirm `kali_tools` is listed

# 2. Apply the range config and deploy
ludus range config set -f range-config.yml
ludus range deploy
# or just this role on a redeploy:
#   ludus range deploy --only-roles kali_tools
```

Deploy with internet reachable (the config keeps `block_internet: false`) so the
role can `apt`/`pipx`/`git clone` its tooling.

## Customise

- **VM sizing / template / IP:** edit `range-config.yml` (`template`, `ram_gb`,
  `cpus`, `vlan`, `ip_last_octet`).
- **Different login user:** uncomment `role_vars: { kali_user: <name> }` in the
  range config.
- **Add to an existing range:** instead of replacing your range, paste the single
  VM block from `range-config.yml` into your current config under `ludus:`.

## What the role installs

See `../kali_tools/README.md` for the full list (NetExec, Certipy, Coercer, mitm6,
BloodHound.py, kerbrute, impacket-based tools in `~/Tools`, and more).
