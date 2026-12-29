# Política de copias de seguridad (Restic)

- **Repositorio destino:** `srv-backup` (`10.10.10.20`), acceso cifrado por **SFTP/SSH (puerto `22`)** con usuario dedicado `restic` y clave SSH.
- **Qué se respalda:**
  - `srv-db`: volcado lógico `mysqldump` de `hospit_citas`.
  - `srv-web`: `/var/www/hospit-citas` (excluyendo `vendor/`, `node_modules/`), `/etc/nginx/`.
  - `srv-red`: `/etc/bind/`, `/etc/kea/`.
  - `srv-mgmt`: configuraciones de Zabbix, GLPI y `automation/`.
- **Frecuencia:** diaria a las `02:30` mediante `systemd` timer (`hospit-backup.timer`).
- **Retención:** `7` diarios, `4` semanales y `6` mensuales (`restic forget --prune`).
- **Verificación:** restauración trimestral/manual de prueba en carpeta temporal con `restore-test.sh`.
