## Segmentacion de Red (VLANs)

| VLAN | Nombre | Subred | Servicios / Uso |
| :--- | :--- | :--- | :--- |
| **VLAN 10** | Gestion | `10.10.10.0/24` | OPNsense Web, Cockpit, Zabbix, GLPI, SSH |
| **VLAN 20** | DMZ / Web y BD | `10.10.20.0/24` | Nginx, Laravel, MariaDB |
| **VLAN 30** | Servicios de red | `10.10.30.0/24` | BIND9, Kea DHCP |
| **VLAN 40** | Clientes | `10.10.40.0/24` | Puestos de prueba de medicos/pacientes |
