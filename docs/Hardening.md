# Guía de hardening — HOSPIT-IT

## 1. Sistema base (todos los nodos Debian)

- **SSH:** deshabilitar login de `root` (`PermitRootLogin no`) y autenticación por contraseña (`PasswordAuthentication no`); usar claves Ed25519 solo desde VLAN 10.
- **Firewall local (`nftables`):** política por defecto `drop` en `input`, permitir solo los puertos estrictamente necesarios.
- **Fail2ban:** protección básica para SSH y Nginx.
- **Actualizaciones:** activar `unattended-upgrades` para parches de seguridad.
- **Usuarios y `sudo`:** usuario nominal sin privilegios de root directo.
- **NTP:** sincronización horaria con `systemd-timesyncd` o `chrony`.

## 2. Red y VLANs

- Aislamiento inter-VLAN aplicado en OPNsense según [reglas.md](file:///home/roberto/Documentos/GitHub/portfolio/infrastructure/opnsense/reglas.md).
- En el laboratorio KVM (Opción A), las etiquetas 802.1Q se gestionan en cada VM sobre `virbr-hospit`.
  > **Limitación conocida:** en un entorno real, un atacante con `root` en una VM podría crear otra subinterfaz VLAN (*VLAN hopping*). En producción esto se mitiga con **Open vSwitch** o puertos *access* etiquetados en el switch físico.

## 3. Servicios

- **MariaDB (`srv-db`):** `bind-address = 10.10.20.20`, `mysql_secure_installation`, usuario de Laravel con permisos mínimos solo sobre su BD (`hospit_citas`), filtrado intra-VLAN en `nftables`.
- **Nginx (`srv-web`):** TLS 1.2/1.3 con CA interna, `server_tokens off`, cabeceras de seguridad (`X-Frame-Options`, `X-Content-Type-Options`, `Referrer-Policy`).
- **Laravel:** `APP_DEBUG=false`, `APP_ENV=production`, permisos restrictivos en `.env` (`640`).
- **Cockpit:** accesible únicamente desde VLAN 10.
- **Restic (`srv-backup`):** copias cifradas en origen antes de viajar por SFTP/SSH; usuario dedicado sin shell interactiva y clave independiente por servidor.
