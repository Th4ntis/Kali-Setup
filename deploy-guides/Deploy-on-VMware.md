---
tags: [kali, tooling, vmware, deploy]
---

# Deploy kali_tools on VMware

You build a Kali VM in VMware (Workstation, Fusion, or ESXi/vSphere), then the
`../kali-standalone/` project installs the tooling over SSH.

Uses: `../kali-standalone/` with `inventory/vmware.ini`.

---

## Prerequisites

- VMware Workstation / Fusion / Player, or ESXi / vSphere.
- A Kali Linux ISO, or a prebuilt Kali VM/OVA to clone. Kali also ships prebuilt VMware
  images you can import directly.
- A control node (your machine) with Ansible. No Galaxy collections needed.
- The VM will need internet egress during the run.

---

## Step 1 - Create the Kali VM

1. **New VM**: Guest OS = Linux / Debian 64-bit, 2-4 GB RAM, 40 GB disk (or import a
   Kali VMware image).
2. **Network adapter**: **bridged** (own LAN IP) or **NAT** - either works for a single
   box that only needs outbound internet and SSH from your host.
3. **Install Kali** from the ISO (skip if importing an image).
4. Install **open-vm-tools** inside Kali if not already present (`sudo apt install -y
   open-vm-tools`).

Default example IP (matches `inventory/vmware.ini`): `192.168.1.99`. Adjust to your
network.

---

## Step 2 - Enable SSH on the Kali VM

Log in (default creds `kali` / `kali`) and:

```bash
sudo systemctl enable --now ssh
sudo systemctl status ssh
ip -4 addr show         # note the VM's IP
```

Confirm from the control node:

```bash
nc -vz 192.168.1.99 22
```

> Optional: `ssh-copy-id kali@192.168.1.99` to use key auth.

---

## Step 3 - Prepare the control node

```bash
cd Kali-Lab/kali-standalone
# Ansible only; no Galaxy collections required.
```

---

## Step 4 - Configure the inventory

```bash
$EDITOR inventory/vmware.ini
```

Set the VM IP and credentials:

```ini
[kali]
kali01 ansible_host=192.168.1.99 ansible_port=22

[kali:vars]
ansible_user=kali
ansible_password=kali
ansible_become=true
ansible_become_method=sudo
ansible_become_password=kali
# ansible_ssh_private_key_file=~/.ssh/id_ed25519
```

> Change the `kali`/`kali` defaults on anything that is not throwaway.

---

## Step 5 - Deploy

```bash
ansible kali -m ping -i inventory/vmware.ini           # connectivity check
ansible-playbook deploy.yml -i inventory/vmware.ini --check   # dry run
ansible-playbook deploy.yml -i inventory/vmware.ini           # real run
```

---

## Step 6 - Verify

```bash
ssh kali@192.168.1.99
netexec --version
certipy --version
ls ~/Tools
ls /usr/share/wordlists/rockyou.txt
```

## Troubleshooting

- **`UNREACHABLE`**: SSH not up, wrong IP/port, or a restrictive NAT with no inbound to
  the guest - recheck Step 2 (`ip -4 addr show`).
- **`Permission denied` on become**: wrong `ansible_become_password` or no sudo.
- **Downloads fail**: no internet from the VM - check `github.com` and apt mirrors.
- **`externally-managed-environment`**: expected on Kali; the role passes
  `--break-system-packages` already.
