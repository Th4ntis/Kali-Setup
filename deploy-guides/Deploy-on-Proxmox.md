---
tags: [kali, tooling, proxmox, deploy]
---

# Deploy kali_tools on Proxmox

You build a Kali VM on Proxmox, then the `../kali-standalone/` project installs the
tooling over SSH.

Uses: `../kali-standalone/` with `inventory/proxmox.ini`.

---

## Prerequisites

- A Proxmox VE node you can create VMs on.
- A Kali Linux ISO uploaded to Proxmox storage (or a prebuilt Kali template to clone).
- A control node (your machine) with Ansible (`sudo apt install ansible` or
  `pipx install ansible`). No Galaxy collections needed.
- The VM will need internet egress during the run.

---

## Step 1 - Create the Kali VM

1. **Create VM**: disk on `local-lvm` (SCSI, VirtIO SCSI controller), NIC on `vmbr0`
   (VirtIO), 2-4 GB RAM, 40 GB disk.
2. **Install Kali** from the ISO (or clone a template).
3. Give it a reachable IP on your bridge/subnet. Default example (matches
   `inventory/proxmox.ini`): `10.0.10.99`.

---

## Step 2 - Enable SSH on the Kali VM

Log in to the VM (default creds `kali` / `kali`) and:

```bash
sudo systemctl enable --now ssh
sudo systemctl status ssh      # confirm it is listening
```

Confirm reachability from the control node:

```bash
nc -vz 10.0.10.99 22
```

> Optional: `ssh-copy-id kali@10.0.10.99` from the control node to use key auth instead
> of a password.

---

## Step 3 - Prepare the control node

```bash
cd Kali-Lab/kali-standalone
# Ansible only; the role uses built-in modules, so nothing from Galaxy is required.
```

---

## Step 4 - Configure the inventory

```bash
$EDITOR inventory/proxmox.ini
```

Set the VM IP and credentials:

```ini
[kali]
kali01 ansible_host=10.0.10.99 ansible_port=22

[kali:vars]
ansible_user=kali
ansible_password=kali
ansible_become=true
ansible_become_method=sudo
ansible_become_password=kali
# key auth instead? drop ansible_password and add:
# ansible_ssh_private_key_file=~/.ssh/id_ed25519
```

> Change the `kali`/`kali` defaults on anything that is not throwaway.

---

## Step 5 - Deploy

```bash
ansible kali -m ping -i inventory/proxmox.ini          # connectivity check
ansible-playbook deploy.yml -i inventory/proxmox.ini --check   # dry run
ansible-playbook deploy.yml -i inventory/proxmox.ini           # real run
```

The install is lengthy (apt set + pipx tools + git clones into `~/Tools`). Let it
finish.

---

## Step 6 - Verify

```bash
ssh kali@10.0.10.99
netexec --version
certipy --version
ls ~/Tools
ls /usr/share/wordlists/rockyou.txt
```

## Troubleshooting

- **`UNREACHABLE`**: SSH not up or wrong IP/port - recheck Step 2.
- **`Permission denied` on become**: wrong `ansible_become_password` or no sudo.
- **Downloads fail**: the VM has no internet - check it can reach `github.com` and the
  apt mirrors.
- **`externally-managed-environment`**: expected on Kali; the role already passes
  `--break-system-packages`, so it will not stop the run.
