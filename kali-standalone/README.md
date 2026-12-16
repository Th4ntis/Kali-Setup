---
tags: [ansible, kali, qemu, proxmox, vmware, tooling]
---

# kali-standalone

Deploys the `kali_tools` role onto a Kali VM running on **Proxmox, QEMU/KVM, or
VMware**. One playbook, one role; the only thing that changes between platforms is
which inventory you pass with `-i`.

```
kali-standalone/
├── ansible.cfg            # roles_path=.. (finds the shared ../kali_tools role)
├── deploy.yml             # applies kali_tools to the kali host
└── inventory/
    ├── qemu.ini           # QEMU: localhost:2222 (port forward) by default
    ├── proxmox.ini        # Proxmox: VM's bridged LAN IP
    └── vmware.ini         # VMware: VM's LAN IP
```

> [!note] Single canonical role
> The role is not copied in here. It lives once at `../kali_tools` (shared with the
> AD lab and `kali-ludus/`), and `ansible.cfg` sets `roles_path=..` so `deploy.yml`
> finds it by name. Run commands from inside this folder so that path resolves.

> [!note] Not for Ludus
> Ludus runs Ansible itself and makes its own inventory, so it does not use this
> project. For Ludus use the `kali-ludus/` folder instead.

## Prerequisites

- A **Kali VM** already built on your hypervisor, booting, with **SSH enabled**
  (`sudo systemctl enable --now ssh`) and **internet egress** (the role does
  `apt`, `pipx install`, and `git clone`).
- **Ansible** on your machine (`sudo apt install ansible` or `pipx install ansible`).
- No Galaxy collections needed: the role uses only built-in modules.

## Step 1 - Point an inventory at your VM

Edit the inventory for your platform (`ansible_host`, port, creds):

- **QEMU** - `inventory/qemu.ini`. Default is user-mode networking with a port
  forward: launch the VM with
  `-netdev user,id=n0,hostfwd=tcp::2222-:22 -device virtio-net,netdev=n0`
  and leave the inventory at `127.0.0.1:2222`. If the VM is bridged, use its LAN
  IP on port 22 instead.
- **Proxmox** - `inventory/proxmox.ini`. Set `ansible_host` to the VM's bridged IP.
- **VMware** - `inventory/vmware.ini`. Set `ansible_host` to the VM's IP.

> [!warning] Credentials
> `kali`/`kali` are the Kali defaults. Change them on anything non-throwaway, and
> prefer SSH keys or `ansible-vault` over plaintext passwords in the inventory.

## Step 2 - Test connectivity

```bash
cd kali-standalone
ansible kali -m ping -i inventory/qemu.ini
```

Expect `SUCCESS` / `"ping": "pong"`.

## Step 3 - Deploy

```bash
# dry run (changes nothing):
ansible-playbook deploy.yml -i inventory/qemu.ini --check

# real run (swap the inventory for your platform):
ansible-playbook deploy.yml -i inventory/qemu.ini
ansible-playbook deploy.yml -i inventory/proxmox.ini
ansible-playbook deploy.yml -i inventory/vmware.ini
```

It installs a large apt set, pipx tools (NetExec, Certipy, Coercer, mitm6, lsassy,
pypykatz, ldeep, adidnsdump), and git-clones several repos into `~/Tools`. Give it
time.

## Step 4 - Verify on the VM

```bash
ssh kali@<vm-ip>        # or: ssh -p 2222 kali@127.0.0.1  (QEMU default)
netexec --version
certipy --version
ls ~/Tools
ls /usr/share/wordlists/rockyou.txt
```

## Provisioning the VM (out of scope, per platform)

This project only installs tooling onto an existing VM. Creating the VM differs
per hypervisor:

- **QEMU** - `qemu-system-x86_64` by hand, or `virt-install` / libvirt.
- **Proxmox** - clone a template (manually, or with Terraform's `bpg/proxmox`
  provider).
- **VMware** - deploy from a template/OVA (manually, `govc`, or Terraform's
  vSphere provider).

Whatever you use, the only handoff this project needs is the VM's IP in the
matching inventory file.

## Troubleshooting

> [!bug] `UNREACHABLE` - SSH not up or wrong port
> `sudo systemctl status ssh` in the guest; confirm `ansible_port` matches
> (2222 for the QEMU forward, 22 for bridged/Proxmox/VMware).

> [!bug] `Permission denied` on become
> `ansible_become_password` wrong or no sudo. Test: `ansible kali -m shell -a id --become -i inventory/<file>`.

> [!bug] downloads fail
> The VM has no internet. Check it can reach `github.com` and the apt mirrors.

> [!bug] `the role 'kali_tools' was not found`
> Run from inside `kali-standalone/` so `roles_path=..` resolves to `../kali_tools`.
> If you moved this folder, make sure `../kali_tools` still points at the role.

## What the role installs

See `../kali_tools/README.md` for the full tool list.
