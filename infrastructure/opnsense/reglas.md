# Reglas de Firewall (OPNsense)

> **Importante:**
> 1. En OPNsense las reglas se evalúan **de arriba abajo** (primera coincidencia gana). Los `Allow` específicos deben ir **antes** de los `Block`.
> 2. El tráfico **dentro de la misma VLAN** (por ejemplo `srv-web` → `srv-db` en VLAN 20) **NO pasa por OPNsense**; debe filtrarse con `nftables` en el propio host destino (`srv-db`).

---

## 1. Reglas por interfaz / sentido

| Orden | Interfaz (OPNsense) | Origen | Destino | Protocolo / Puerto | Acción | Motivo |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `VLAN10_MGMT` | VLAN 10 (`10.10.10.0/24`) | Todas | Cualquiera | Allow | Administración total (SSH, Ansible, Cockpit, Zabbix, GLPI, Restic) |
| 2 | `VLAN40_CLIENTES` | VLAN 40 (`10.10.40.0/24`) | `10.10.30.10` (`srv-red`) | UDP/TCP `53` | Allow | Resolución DNS interna (BIND9) |
| 3 | `VLAN40_CLIENTES` | VLAN 40 (`10.10.40.0/24`) | `fw-opnsense` (`10.10.40.1`) | UDP `67`, `68` | Allow | Peticiones DHCP recogidas por el DHCP Relay de OPNsense |
| 4 | `VLAN40_CLIENTES` | VLAN 40 (`10.10.40.0/24`) | `10.10.20.10` (`srv-web`) | TCP `80`, `443` | Allow | Acceso de usuarios a `citas.sierrasalud.lan` (Laravel) |
| 5 | `VLAN20_DMZ` | VLAN 20 (`10.10.20.0/24`) | `10.10.30.10` (`srv-red`) | UDP/TCP `53` | Allow | Resolución DNS interna |
| 6 | `VLAN20_DMZ`, `VLAN30_RED`, `VLAN40_CLIENTES` | VLAN 20, 30, 40 | `10.10.10.10` (`srv-mgmt`) | TCP `10051` | Allow | Envío de métricas de `zabbix-agent2` (modo activo) |
| 7 | `VLAN20_DMZ`, `VLAN30_RED`, `VLAN40_CLIENTES` | VLAN 20, 30, 40 | `10.10.10.10` (`srv-mgmt`) | TCP `80`, `443` | Allow | Envío de inventario de `glpi-agent` |
| 8 | `VLAN20_DMZ`, `VLAN30_RED` | `srv-web`, `srv-db`, `srv-red` | `10.10.10.20` (`srv-backup`) | TCP `22` *(o `8000` si usas `rest-server`)* | Allow | Envío de copias cifradas con Restic (SFTP/SSH) |
| 9 | `VLAN20_DMZ`, `VLAN30_RED`, `VLAN40_CLIENTES` | VLAN 20, 30, 40 | WAN (No RFC1918) | TCP `80`, `443`, UDP `123` | Allow *(temporal)* | Actualizaciones `apt` / `composer` y sincronización NTP |
| 10 | `VLAN20_DMZ`, `VLAN30_RED`, `VLAN40_CLIENTES` | Cualquiera (no VLAN 10) | `10.10.10.0/24` (VLAN 10) | Cualquiera | Block | Bloquear cualquier otro acceso no autorizado a gestión |
| 11 | `VLAN30_RED`, `VLAN40_CLIENTES` | VLAN 30, 40 | `10.10.20.20` (`srv-db`) | Cualquiera | Block | Impedir acceso directo a la base de datos desde fuera de DMZ |

---

## 2. DHCP Relay (OPNsense)

- Activar **Services → DHCPv4 → Relay** en la interfaz `VLAN40_CLIENTES`.
- **Destination server:** `10.10.30.10` (`srv-red`).
- **Asegurar** en `VLAN30_RED` que el tráfico de respuesta DHCP (`UDP 67/68`) hacia OPNsense esté permitido (regla automática o explícita si restringes salida).

---

## 3. Regla intra-VLAN (en `srv-db`, NO en OPNsense)

En `srv-db` (`10.10.20.20`), además de `bind-address = 10.10.20.20` en MariaDB, aplicar con `nftables` (plantilla en [srv-db.nft](file:///home/roberto/Documentos/GitHub/portfolio/services/mariadb/srv-db.nft)):
- Permitir TCP `3306` **solo** desde `10.10.20.10` (`srv-web`) y `10.10.10.0/24` (gestión).
- Permitir TCP `22` y `10050` **solo** desde `10.10.10.0/24` (`srv-mgmt` / admin).
- Bloquear el resto del tráfico entrante.
