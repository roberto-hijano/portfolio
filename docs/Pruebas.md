# Plan de pruebas y verificación — HOSPIT-IT

Marca cada prueba y guarda la captura o salida de comando en `evidence/`.

## 1. Red y VLANs (`evidence/network/`)
- [ ] `cli-test` recibe IP en el rango `10.10.40.100–200` desde `srv-red` (vía DHCP Relay).
- [ ] `dig @10.10.30.10 citas.sierrasalud.lan` devuelve `10.10.20.10`.
- [ ] `dig @10.10.30.10 -x 10.10.20.10` devuelve `srv-web.sierrasalud.lan.` (zona inversa).
- [ ] Conectividad saliente NAT desde `fw-opnsense` verificada.

## 2. Firewall y aislamiento (`evidence/firewall/`)
- [ ] Desde `cli-test` (VLAN 40) se accede a `https://citas.sierrasalud.lan` (`10.10.20.10:443`).
- [ ] Desde `cli-test` (VLAN 40) **NO** se accede a `10.10.10.10` (SSH/Cockpit) ni a `10.10.20.20:3306` (MariaDB).
- [ ] Desde `srv-web` (VLAN 20) **NO** se inicia sesión SSH hacia `srv-mgmt` (VLAN 10).
- [ ] Desde `srv-web` (VLAN 20) **SÍ** se conecta a `10.10.20.20:3306`.
- [ ] Desde `srv-mgmt` (VLAN 10) se accede por SSH a todos los servidores.

## 3. Servicios y aplicación (`evidence/services/`, `evidence/app/`)
- [ ] `nginx -t` y `systemctl status nginx php*-fpm` en `srv-web`.
- [ ] Certificado HTTPS válido (emitido por la CA interna de OPNsense) sin errores de confianza en `cli-test`.
- [ ] Flujo completo en la web de citas: registro paciente, login médico, gestión admin.

## 4. Monitorización e inventario (`evidence/monitoring/`)
- [ ] Todos los hosts aparecen en verde (*Available*) en Zabbix (`srv-mgmt`).
- [ ] `glpi-agent` reporta inventario de `srv-red`, `srv-web`, `srv-db`, `srv-backup` y `cli-test` en GLPI.

## 5. Automatización y copias de seguridad (`evidence/backups/`)
- [ ] `ansible -i automation/inventory/hosts.yml all -m ping` responde `pong`.
- [ ] Ejecución manual de `backups/backup-db.sh` y `backups/backup-files.sh` sin errores.
- [ ] `restic snapshots` lista las instantáneas cifradas en `srv-backup`.
- [ ] Prueba de restauración completa (`backups/restore-test.sh`) en carpeta temporal verificada.
