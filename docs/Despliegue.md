# Orden y guía de despliegue — HOSPIT-IT

## 1. Preparación del host (KVM/libvirt)

1. Definir y arrancar la red trunk:
   ```bash
   sudo virsh net-define infrastructure/libvirt/hospit-trunk.xml
   sudo virsh net-start hospit-trunk
   sudo virsh net-autostart hospit-trunk
   ```
2. Verificar que la red NAT `default` existe y está activa (será la WAN de `fw-opnsense`):
   ```bash
   sudo virsh net-list --all
   ```

## 2. Orden de creación y arranque de VMs

1. **`fw-opnsense`** (2 NICs: `default` como WAN + `hospit-trunk` como LAN trunk):
   - Configurar VLANs `10`, `20`, `30`, `40` sobre `vtnet1`.
   - Configurar gateways `10.10.X.1/24`.
   - Configurar NAT outbound en WAN, reglas de [reglas.md](file:///home/roberto/Documentos/GitHub/portfolio/infrastructure/opnsense/reglas.md) y DHCP Relay en VLAN 40 → `10.10.30.10`.
   - Crear CA interna y emitir certificados para `citas.sierrasalud.lan` y `srv-mgmt.sierrasalud.lan`.
2. **`srv-red`** (`10.10.30.10`, VLAN 30):
   - Configurar subinterfaz `enp1s0.30` usando [interfaces-srv-red](file:///home/roberto/Documentos/GitHub/portfolio/infrastructure/network/interfaces-srv-red).
   - Desplegar BIND9 (`services/bind9/`) y Kea DHCP (`services/kea-dhcp/`).
3. **`srv-backup`** (`10.10.10.20`, VLAN 10):
   - Configurar `enp1s0.10` y crear usuario `restic` con clave SSH y directorio del repositorio (p. ej. `/srv/restic-repo`).
4. **`srv-mgmt`** (`10.10.10.10`, VLAN 10):
   - Configurar `enp1s0.10`.
   - Instalar Ansible, Zabbix Server, GLPI y Cockpit.
   - Copiar `automation/` y probar `ansible -m ping all`.
5. **`srv-db`** (`10.10.20.20`, VLAN 20):
   - Configurar `enp1s0.20`, MariaDB (`services/mariadb/50-server.cnf`) y reglas locales `nftables`.
6. **`srv-web`** (`10.10.20.10`, VLAN 20):
   - Configurar `enp1s0.20`, Nginx + PHP-FPM (`services/nginx/`), certificado TLS de la CA interna y la aplicación Laravel (`application/`).
7. **`cli-test`** (DHCP en VLAN 40):
   - Configurar `enp1s0.40` por DHCP ([interfaces-cli-test](file:///home/roberto/Documentos/GitHub/portfolio/infrastructure/network/interfaces-cli-test)).
   - Instalar el certificado raíz de la CA interna en el navegador y comprobar `https://citas.sierrasalud.lan`.

## 3. Verificación final

Ejecutar el checklist de [Pruebas.md](file:///home/roberto/Documentos/GitHub/portfolio/docs/Pruebas.md) y guardar capturas/salidas en `evidence/`.
