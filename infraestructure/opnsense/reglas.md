## 3. Reglas de Firewall (OPNsense)

| Origen | Destino | Protocolo / Puerto | Accion | Motivo |
| :--- | :--- | :--- | :--- | :--- |
| VLAN 10 (`10.10.10.0/24`) | Todas | Cualquiera | Allow | Administracion total (SSH, Zabbix, GLPI, Ansible, Restic) |
| VLAN 40 (`10.10.40.0/24`) | `10.10.20.10` (`srv-web`) | TCP 80, 443 | Allow | Acceso de usuarios a la web de citas (Laravel) |
| VLAN 40 (`10.10.40.0/24`) | `10.10.30.10` (`srv-red`) | UDP/TCP 53 | Allow | Resolucion de nombres DNS (BIND9) |
| VLAN 40 (`10.10.40.0/24`) | `10.10.30.10` (`srv-red`) | UDP 67, 68 | Allow | Peticiones DHCP (via DHCP Relay en OPNsense) |
| VLAN 20 (`srv-web`) | `10.10.20.20` (`srv-db`) | TCP 3306 | Allow | Conexion de Laravel a MariaDB (dentro de la misma VLAN) |
| VLAN 20 (`10.10.20.0/24`) | `10.10.10.10` (`srv-mgmt`) | TCP 10051 | Allow | Envio de metricas de agentes Zabbix |
| VLAN 20 y 30 | `10.10.10.20` (`srv-backup`) | TCP 22 / 8000 | Allow | Envio de copias cifradas con Restic |
| Cualquiera (no 10) | VLAN 10 / `srv-db` | Cualquiera | Block | Bloquear acceso no autorizado a gestion y BD |
