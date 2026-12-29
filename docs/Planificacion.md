# Planificación técnica — HOSPIT-IT

## 1. Datos generales

- **Organización:** Hospital Sierra Salud (entorno simulado ASIR)
- **Dominio interno:** `sierrasalud.lan`
- **URL de la aplicación web:** `https://citas.sierrasalud.lan`
- **Estrategia de VLANs (laboratorio KVM):** `hospit-trunk` (`virbr-hospit`) como bridge trunk y subinterfaces 802.1Q **dentro de cada VM** (Opción A, portable a VPS/router físico).
  > *Nota de seguridad:* en producción se recomienda usar Open vSwitch o puertos *access* etiquetados en el switch/host físico para evitar *VLAN hopping*.
- **Protocolo de copias (Restic):** SFTP/SSH (puerto `22`) con clave dedicada y usuario restringido por defecto *(opcional: `rest-server` en puerto `8000` con `--append-only`)*.
- **CA interna:** alojada en `fw-opnsense` para firmar certificados HTTPS de `citas.sierrasalud.lan`, Zabbix, GLPI y Cockpit.

---

## 2. Tabla de VLANs y subredes

| VLAN ID | Nombre | Subred (CIDR) | Gateway (OPNsense) | Rango DHCP | Propósito / Servicios |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **10** | Gestión | `10.10.10.0/24` | `10.10.10.1` | No (solo IP fija) | OPNsense Web, Cockpit, Zabbix, GLPI, Ansible, Restic y SSH |
| **20** | DMZ / Web y BD | `10.10.20.0/24` | `10.10.20.1` | No (solo IP fija) | Servidor web (Nginx + Laravel) y base de datos (MariaDB) |
| **30** | Servicios de red | `10.10.30.0/24` | `10.10.30.1` | No (solo IP fija) | DNS interno (BIND9) y servidor DHCP (Kea DHCP) |
| **40** | Clientes | `10.10.40.0/24` | `10.10.40.1` | `10.10.40.100 - 10.10.40.200` | Puestos de prueba de médicos, recepción y pacientes |

> **Nota:** La interfaz WAN de `fw-opnsense` recibirá IP por NAT desde la red virtual `default` de KVM/libvirt (por ejemplo `192.168.122.x`).

---

## 3. Inventario de Máquinas Virtuales (KVM / QEMU)

| # | Hostname | FQDN | SO / Rol principal | VLAN | IP fija | Interfaz VLAN | vCPU | RAM | Disco (qcow2) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `fw-opnsense` | `fw-opnsense.sierrasalud.lan` | OPNsense (Firewall, Router, VLANs, NAT, DHCP Relay, CA) | Todas | `10.10.X.1` | `vtnet1.10/20/30/40` | 1-2 | 1,5 GB | 16 GB |
| 2 | `srv-red` | `srv-red.sierrasalud.lan` | Debian sin GUI (BIND9 + Kea DHCP) | 30 | `10.10.30.10` | `enp1s0.30` | 1 | 512 MB | 10 GB |
| 3 | `srv-web` | `srv-web.sierrasalud.lan` | Debian sin GUI (Nginx + PHP/Laravel) | 20 | `10.10.20.10` | `enp1s0.20` | 1-2 | 1 GB | 15 GB |
| 4 | `srv-db` | `srv-db.sierrasalud.lan` | Debian sin GUI (MariaDB) | 20 | `10.10.20.20` | `enp1s0.20` | 1 | 1 GB | 15 GB |
| 5 | `srv-mgmt` | `srv-mgmt.sierrasalud.lan` | Debian sin GUI (Zabbix + GLPI + Ansible + Cockpit) | 10 | `10.10.10.10` | `enp1s0.10` | 2 | 2 GB | 25 GB |
| 6 | `srv-backup` | `srv-backup.sierrasalud.lan` | Debian sin GUI (Repositorio Restic) | 10 | `10.10.10.20` | `enp1s0.10` | 1 | 512 MB | 25 GB |
| 7 | `cli-test` | `cli-test.sierrasalud.lan` | Debian mínimo / XFCE (Pruebas usuario) | 40 | DHCP (`10.10.40.x`) | `enp1s0.40` | 1 | 1 GB | 12 GB |

**Totales estimados del laboratorio:** 8–10 vCPU (sobreasignables), **~7,5 GB RAM** simultánea (8,5 GB si se amplía) y **~118 GB** en discos `qcow2` (*thin provisioning*).

---

## 4. Matriz rápida de puertos

| Servicio | Puerto / Protocolo | Servidor | Origen permitido |
| :--- | :--- | :--- | :--- |
| Web citas (HTTP→HTTPS) | TCP `80`, `443` | `srv-web` (`10.10.20.10`) | VLAN 10, VLAN 40 |
| MariaDB | TCP `3306` | `srv-db` (`10.10.20.20`) | Solo `srv-web` (`10.10.20.10`) y VLAN 10 (controlado por `nftables` local) |
| DNS (BIND9) | UDP/TCP `53` | `srv-red` (`10.10.30.10`) | VLAN 10, 20, 30, 40 y `fw-opnsense` |
| DHCP (Kea + Relay) | UDP `67`, `68` | `srv-red` (`10.10.30.10`) | `fw-opnsense` (DHCP Relay desde VLAN 40) |
| Zabbix Server (active) | TCP `10051` | `srv-mgmt` (`10.10.10.10`) | VLAN 20, 30, 40 |
| Zabbix Agent (passive) | TCP `10050` | Todos los nodos | `srv-mgmt` (`10.10.10.10`) |
| GLPI (web + agentes) | TCP `80`, `443` | `srv-mgmt` (`10.10.10.10`) | VLAN 10, 20, 30, 40 (para inventario `glpi-agent`) |
| Cockpit | TCP `9090` | Servidores Debian | Solo VLAN 10 |
| SSH / Ansible | TCP `22` | Todos los servidores | Solo VLAN 10 (`srv-mgmt` / admin) |
| Restic (SFTP/SSH) | TCP `22` | `srv-backup` (`10.10.10.20`) | `srv-mgmt`, `srv-web`, `srv-db`, `srv-red` *(opcional `8000/TCP` con `rest-server`)* |
| NTP | UDP `123` | Externo / `fw-opnsense` | Todas las VLANs |
