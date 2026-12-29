# Referencia de configuración de `fw-opnsense`

## 1. Asignación de interfaces
- `WAN` → `vtnet0` (conectada a red `default` de libvirt, IPv4 por DHCP/NAT).
- `LAN_TRUNK` → `vtnet1` (sin IP, soporte para VLANs 802.1Q).

## 2. VLANs sobre `vtnet1`
| Nombre interfaz | Parent | VLAN Tag | IPv4 / Máscara |
| :--- | :--- | :--- | :--- |
| `VLAN10_MGMT` | `vtnet1` | `10` | `10.10.10.1/24` |
| `VLAN20_DMZ` | `vtnet1` | `20` | `10.10.20.1/24` |
| `VLAN30_RED` | `vtnet1` | `30` | `10.10.30.1/24` |
| `VLAN40_CLIENTES` | `vtnet1` | `40` | `10.10.40.1/24` |

## 3. Servicios en OPNsense
- **DHCPv4 Relay:** habilitado en `VLAN40_CLIENTES` apuntando a `10.10.30.10` (`srv-red`).
- **Outbound NAT:** modo automático/híbrido sobre `WAN`.
- **CA Interna:** *System → Trust → Authorities* (`Hospital-Sierra-Salud-CA`).
- **Certificados:** emitir para `citas.sierrasalud.lan` (`srv-web`) y `srv-mgmt.sierrasalud.lan` (Zabbix/GLPI/Cockpit).
- **Backup de configuración:** cuando esté desplegado, exportar `config.xml` **anonimizando** contraseñas/claves antes de subirlo aquí.
