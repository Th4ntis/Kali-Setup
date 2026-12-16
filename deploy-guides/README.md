# Deploy guides

End-to-end, step-by-step instructions for installing the `kali_tools` offensive
tooling onto a Kali VM on each hypervisor. Each file is self-contained: it covers
building the VM on that platform, then deploying the role.

| Hypervisor | Guide | Flow it uses |
|---|---|---|
| Ludus | [Deploy-on-Ludus.md](Deploy-on-Ludus.md) | `../kali-ludus/` (Ludus does everything) |
| Proxmox | [Deploy-on-Proxmox.md](Deploy-on-Proxmox.md) | `../kali-standalone/` (inventory/proxmox.ini) |
| VMware | [Deploy-on-VMware.md](Deploy-on-VMware.md) | `../kali-standalone/` (inventory/vmware.ini) |
| QEMU/KVM | [Deploy-on-QEMU.md](Deploy-on-QEMU.md) | `../kali-standalone/` (inventory/qemu.ini) |

Target: a single **Kali attacker VM** with the tooling pre-installed (NetExec,
Certipy, Coercer, mitm6, BloodHound.py, kerbrute, impacket-based tools in `~/Tools`,
and more). The role documentation lives in `../kali_tools/README.md`.

> The role needs the VM to have **internet egress** during the run (`apt`,
> `pipx install`, `git clone`). No Ansible Galaxy collections are required - the role
> uses only built-in modules.
