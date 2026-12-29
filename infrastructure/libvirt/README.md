# Virtualización con KVM / libvirt (Opción A: trunk + 802.1Q en VMs)

## 1. Red virtual trunk (`hospit-trunk.xml`)

```bash
sudo virsh net-define infrastructure/libvirt/hospit-trunk.xml
sudo virsh net-start hospit-trunk
sudo virsh net-autostart hospit-trunk
```

Todas las VMs conectan su interfaz interna (`enp1s0`, o `vtnet1` en OPNsense) a `hospit-trunk` (`virbr-hospit`). Cada VM etiqueta su propia subinterfaz VLAN (`enp1s0.10`, `enp1s0.20`, `enp1s0.30` o `enp1s0.40`).

> En Debian es necesario tener instalado el paquete `vlan` (o `ifupdown` con `vlan-raw-device`).

## 2. Plantilla de creación de VMs (`virt-install`)

Sustituye `ISO_DEBIAN` e `ISO_OPNSENSE` por tus rutas locales.

```bash
# fw-opnsense (WAN NAT + LAN trunk)
sudo virt-install --name fw-opnsense --vcpus 2 --memory 1536 \
  --disk path=/var/lib/libvirt/images/fw-opnsense.qcow2,size=16,format=qcow2 \
  --network network=default,model=virtio \
  --network network=hospit-trunk,model=virtio \
  --os-variant freebsd13.1 --cdrom /ruta/OPNsense.iso --noautoconsole

# Servidores Debian (ejemplo srv-red; ajustar nombre, RAM, disco)
sudo virt-install --name srv-red --vcpus 1 --memory 512 \
  --disk path=/var/lib/libvirt/images/srv-red.qcow2,size=10,format=qcow2 \
  --network network=hospit-trunk,model=virtio \
  --os-variant debian12 --cdrom /ruta/debian-netinst.iso --noautoconsole
```

| VM | vCPU | RAM (MB) | Disco (GB) | Redes |
| :--- | :--- | :--- | :--- | :--- |
| `fw-opnsense` | 2 | 1536 | 16 | `default` (WAN) + `hospit-trunk` (LAN trunk) |
| `srv-red` | 1 | 512 | 10 | `hospit-trunk` (VLAN 30) |
| `srv-web` | 2 | 1024 | 15 | `hospit-trunk` (VLAN 20) |
| `srv-db` | 1 | 1024 | 15 | `hospit-trunk` (VLAN 20) |
| `srv-mgmt` | 2 | 2048 | 25 | `hospit-trunk` (VLAN 10) |
| `srv-backup` | 1 | 512 | 25 | `hospit-trunk` (VLAN 10) |
| `cli-test` | 1 | 1024 | 12 | `hospit-trunk` (VLAN 40, DHCP) |
