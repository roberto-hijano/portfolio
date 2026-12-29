## 1. Tabla de VLANs y subredes

| VLAN ID | Nombre | Subred (CIDR) | Gateway (OPNsense) | Rango DHCP | Proposito / Servicios |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **10** | Gestion | `10.10.10.0/24` | `10.10.10.1` | No (Solo IP fija) | OPNsense Web, Cockpit, Zabbix, GLPI, Ansible, Restic y SSH |
| **20** | DMZ / Web y BD | `10.10.20.0/24` | `10.10.20.1` | No (Solo IP fija) | Servidor web (Nginx + Laravel) y base de datos (MariaDB) |
| **30** | Servicios de red | `10.10.30.0/24` | `10.10.30.1` | No (Solo IP fija) | DNS interno (BIND9) y servidor DHCP (Kea DHCP) |
| **40** | Clientes | `10.10.40.0/24` | `10.10.40.1` | `10.10.40.100 - 10.10.40.200` | Puestos de prueba de medicos, recepcion y pacientes |

> **Nota:** La interfaz WAN de `fw-opnsense` recibira IP por NAT desde la red virtual de KVM/libvirt (por ejemplo `192.168.122.x`).

---

## 2. Inventario de Maquinas Virtuales (KVM / QEMU)

| # | Hostname | SO / Rol principal | VLAN | IP fija | vCPU | RAM | Disco (qcow2) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `fw-opnsense` | OPNsense (Firewall, Router, VLANs, NAT, CA) | Todas | `10.10.X.1` (Gateway) | 1-2 | 1,5 GB | 16 GB |
| 2 | `srv-red` | Debian sin GUI (BIND9 + Kea DHCP) | 30 | `10.10.30.10` | 1 | 512 MB | 10 GB |
| 3 | `srv-web` | Debian sin GUI (Nginx + PHP/Laravel) | 20 | `10.10.20.10` | 1-2 | 1 GB | 15 GB |
| 4 | `srv-db` | Debian sin GUI (MariaDB) | 20 | `10.10.20.20` | 1 | 1 GB | 15 GB |
| 5 | `srv-mgmt` | Debian sin GUI (Zabbix + GLPI + Ansible) | 10 | `10.10.10.10` | 2 | 2 GB | 25 GB |
| 6 | `srv-backup` | Debian sin GUI (Repositorio Restic) | 10 | `10.10.10.20` | 1 | 512 MB | 25 GB |
| 7 | `cli-test` | Debian minimo / XFCE (Pruebas usuario) | 40 | DHCP (`10.10.40.x`) | 1 | 1 GB | 12 GB |
