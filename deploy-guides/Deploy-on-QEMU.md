---
tags: [kali, tooling, qemu, kvm, deploy]
---

# Deploy kali_tools on QEMU/KVM

You build a Kali VM with QEMU/KVM, then the `../kali-standalone/` project installs the
tooling over SSH. A single box only needs outbound internet and SSH from your host, so
either user-mode networking (with a port forward) or bridged networking works.

Uses: `../kali-standalone/` with `inventory/qemu.ini`.

---

## Prerequisites

- A Linux host with QEMU/KVM (optionally libvirt / `virt-install`).
- A Kali Linux ISO, or an existing Kali `qcow2` disk image.
- A control node with Ansible (can be the same host). No Galaxy collections needed.

---

## Step 1 - Network and boot the Kali VM

Pick whichever matches how you launch QEMU.

### Option A - User-mode networking with a port forward (simplest)

```bash
qemu-system-x86_64 \
  -enable-kvm -m 4096 -smp 2 \
  -drive file=kali.qcow2,if=virtio \
  -netdev user,id=n0,hostfwd=tcp::2222-:22 \
  -device virtio-net,netdev=n0
```

The guest gets outbound internet (needed by the role) and host `localhost:2222` maps to
guest `:22`. You will target `127.0.0.1` port `2222`. (This is the default in
`inventory/qemu.ini`.)

### Option B - Bridged / libvirt networking (VM gets its own IP)

Boot via libvirt (`virt-install`) or a tap bridge so the VM gets a routable IP, then:

```bash
virsh domifaddr <vm-name>        # libvirt
# or inside the VM:
ip -4 addr show
```

You will target that IP on port `22`.

---

## Step 2 - Enable SSH on the Kali VM

Log in (default creds `kali` / `kali`) and:

```bash
sudo systemctl enable --now ssh
sudo systemctl status ssh
```

> Optional: `ssh-copy-id -p 2222 kali@127.0.0.1` (Option A) to use key auth.

---

## Step 3 - Prepare the control node

```bash
cd Kali-Lab/kali-standalone
# Ansible only; the role uses built-in modules, so nothing from Galaxy is required.
```

---

## Step 4 - Configure the inventory

```bash
$EDITOR inventory/qemu.ini
```

Set the block that matches your Step 1 choice:

```ini
# --- Option A: user-mode port forward (default) ---
[kali]
kali01 ansible_host=127.0.0.1 ansible_port=2222

# --- Option B: bridged VM (its own LAN IP), use port 22 ---
# kali01 ansible_host=192.168.122.50 ansible_port=22

[kali:vars]
ansible_user=kali
ansible_password=kali
ansible_become=true
ansible_become_method=sudo
ansible_become_password=kali
# key auth? drop ansible_password and add:
# ansible_ssh_private_key_file=~/.ssh/id_ed25519
```

> Change the `kali`/`kali` defaults on anything that is not throwaway.

---

## Step 5 - Deploy

```bash
ansible kali -m ping -i inventory/qemu.ini             # connectivity check
ansible-playbook deploy.yml -i inventory/qemu.ini --check   # dry run
ansible-playbook deploy.yml -i inventory/qemu.ini           # real run
```

The install is lengthy (apt set + pipx tools + git clones into `~/Tools`). Let it
finish.

---

## Step 6 - Verify

```bash
ssh -p 2222 kali@127.0.0.1     # or the bridged IP on port 22
netexec --version
certipy --version
ls ~/Tools
ls /usr/share/wordlists/rockyou.txt
```

## Troubleshooting

- **`UNREACHABLE`**: SSH not up or wrong port - confirm `systemctl status ssh` and that
  `ansible_port` matches (2222 for Option A, 22 for Option B).
- **`Permission denied` on become**: wrong `ansible_become_password` or no sudo.
- **Downloads fail**: no internet from the guest - with user-mode networking outbound
  usually works; with a locked-down bridge, check it can reach `github.com` and the apt
  mirrors.
- **`externally-managed-environment`**: expected on Kali; the role passes
  `--break-system-packages` already.
