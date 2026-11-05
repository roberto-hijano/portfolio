# HOSPIT-IT

**Infraestructura IT virtualizada para un entorno sanitario**

HOSPIT-IT es un proyecto académico de ASIR orientado al diseño, despliegue, administración, seguridad y monitorización de una infraestructura informática integral para una organización sanitaria ficticia: **Hospital Sierra Salud**.

El proyecto utiliza tecnologías gratuitas y de código abierto para construir un entorno virtualizado que integra servicios de red, servidores, gestión IT, monitorización, automatización, copias de seguridad y una aplicación web propia para la gestión de citas médicas.

## Objetivos

- Diseñar e implementar una infraestructura IT virtualizada.
- Configurar redes segmentadas mediante VLAN.
- Desplegar servicios de red como DNS y DHCP.
- Administrar servidores GNU/Linux.
- Implementar una aplicación web de gestión de citas médicas.
- Centralizar la monitorización de los sistemas.
- Gestionar inventario e incidencias IT.
- Automatizar tareas administrativas.
- Implementar políticas de copias de seguridad y recuperación.
- Aplicar medidas de seguridad y hardening.

## Arquitectura tecnológica

| Área | Tecnologías |
|---|---|
| Sistema operativo | Debian GNU/Linux |
| Virtualización | KVM, QEMU y libvirt |
| Administración | Cockpit |
| Firewall y routing | OPNsense Community |
| Redes | VLAN 802.1Q, IPv4 y NAT |
| DNS | BIND9 |
| DHCP | Kea DHCP |
| Servidor web | Nginx |
| Backend web | Laravel y PHP |
| Frontend | HTML5, CSS3, JavaScript y Bootstrap |
| Base de datos | MariaDB |
| Gestión IT | GLPI y GLPI Agent |
| Monitorización | Zabbix |
| Automatización | Ansible, Bash y PowerShell |
| Copias de seguridad | Restic |
| Control de versiones | Git |

### Ampliaciones previstas

- Samba Active Directory.
- LDAP y Kerberos.
- WireGuard.
- Centralización de logs.

## Aplicación web

La infraestructura alojará una aplicación web propia para la gestión de citas médicas de Hospital Sierra Salud.

La aplicación contempla tres perfiles:

- **Paciente:** registro, consulta de disponibilidad, reserva, modificación y cancelación de citas.
- **Médico:** consulta de agenda y gestión de disponibilidad.
- **Administrador:** gestión de pacientes, profesionales, especialidades y citas.

La aplicación utilizará Laravel y PHP en el backend, HTML5, CSS3, JavaScript y Bootstrap en el frontend, y MariaDB como sistema gestor de bases de datos.

## Organización del repositorio

```text
hospit-it/
├── README.md
├── .gitignore
├── docs/
├── diagrams/
├── infrastructure/
├── services/
├── application/
├── automation/
├── backups/
└── evidence/
```

- `docs/`: documentación técnica y manuales.
- `diagrams/`: diagramas de arquitectura y red.
- `infrastructure/`: configuraciones de infraestructura y red.
- `services/`: configuraciones de los servicios desplegados.
- `application/`: aplicación web y documentación asociada.
- `automation/`: playbooks y scripts administrativos.
- `backups/`: procedimientos y políticas de respaldo.
- `evidence/`: capturas y resultados de pruebas.

## Seguridad

La infraestructura contempla:

- Segmentación de red mediante VLAN.
- Filtrado del tráfico mediante firewall.
- Acceso administrativo restringido.
- Uso de SSH y HTTPS.
- Control de permisos y privilegios.
- Actualización y hardening de sistemas.
- Protección y recuperación de datos.
- Monitorización de servicios y eventos.

## Alcance y limitaciones

HOSPIT-IT es un proyecto académico desarrollado en un laboratorio virtualizado y aislado.

No está destinado a prestar asistencia sanitaria real, no se integra con infraestructuras hospitalarias reales y no gestiona historiales clínicos ni información médica real. Los datos utilizados serán ficticios.

## Estado del proyecto

El desarrollo se realizará por fases. Las tecnologías y componentes descritos representan el alcance previsto y no implican que todos estén ya desplegados o verificados.

| Componente | Estado |
|---|---|
| Planificación y diseño | Pendiente |
| Virtualización | Pendiente |
| Redes y firewall | Pendiente |
| DNS y DHCP | Pendiente |
| Servidores web y base de datos | Pendiente |
| Aplicación Laravel | Pendiente |
| GLPI | Pendiente |
| Zabbix | Pendiente |
| Restic | Pendiente |
| Automatización | Pendiente |
| Seguridad y hardening | Pendiente |
| Pruebas finales | Pendiente |

Los estados se actualizarán conforme se complete y verifique cada componente.

## Licencia y tecnologías

El proyecto utiliza herramientas gratuitas y de código abierto, respetando las licencias individuales de cada tecnología. Las configuraciones y desarrollos propios se documentarán en este repositorio.

---

**Proyecto académico de Administración de Sistemas Informáticos en Red (ASIR).**
