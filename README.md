# HOSPIT-IT

Infraestructura IT virtualizada para **Hospital Sierra Salud** (organización ficticia).

Este es mi proyecto académico de **ASIR**, donde diseño, despliego y administro desde cero un entorno informático completo usando exclusivamente software libre y de código abierto. El objetivo es simular un entorno real que combine redes segmentadas, servicios centrales, monitorización, automatización, copias de seguridad y una aplicación web propia de citas médicas.

---

## Objetivos

* Diseñar y desplegar una infraestructura virtualizada en un laboratorio aislado.
* Segmentar el tráfico mediante VLAN y aplicar reglas de firewall.
* Configurar servicios esenciales de red y sistemas (DNS, DHCP, web y base de datos).
* Desarrollar e integrar una aplicación web de gestión de citas médicas.
* Centralizar la monitorización, el inventario de equipos y la gestión de incidencias.
* Automatizar tareas repetitivas y definir una estrategia de copias de seguridad.
* Aplicar buenas prácticas de seguridad y *hardening* en todos los nodos.

---

## Arquitectura tecnológica

| Área | Tecnologías |
| :--- | :--- |
| **Sistema operativo** | Debian GNU/Linux |
| **Virtualización** | KVM, QEMU y libvirt |
| **Administración** | Cockpit |
| **Firewall y routing** | OPNsense Community |
| **Redes** | VLAN 802.1Q, IPv4 y NAT |
| **DNS / DHCP** | BIND9 y Kea DHCP |
| **Servidor web** | Nginx |
| **Aplicación web** | Laravel (PHP), HTML5, CSS3, JS y Bootstrap |
| **Base de datos** | MariaDB |
| **Gestión IT** | GLPI y GLPI Agent |
| **Monitorización** | Zabbix |
| **Automatización** | Ansible, Bash y PowerShell |
| **Copias de seguridad** | Restic |
| **Control de versiones** | Git |

**Posibles ampliaciones:** Samba Active Directory, LDAP y Kerberos, WireGuard y centralización de logs.

---

## Aplicación web

La plataforma gestiona las citas médicas de *Hospital Sierra Salud* con tres perfiles de usuario:

* **Paciente:** registro, consulta de disponibilidad, reserva, modificación y cancelación de citas.
* **Médico:** consulta de su agenda y gestión de horarios disponibles.
* **Administrador:** gestión de pacientes, profesionales, especialidades y citas.

---

## Estructura del repositorio

```text
hospit-it/
├── README.md
├── .gitignore
├── docs/            # Documentación técnica y manuales
├── diagrams/        # Diagramas de arquitectura y red
├── infrastructure/  # Configuraciones de virtualización y red
├── services/        # Configuraciones de los servicios desplegados
├── application/     # Código y documentación de la web en Laravel
├── automation/      # Playbooks de Ansible y scripts administrativos
├── backups/         # Políticas y scripts de respaldo con Restic
└── evidence/        # Capturas y pruebas de verificación
