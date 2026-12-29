# Cockpit (administración web de nodos Debian)

- Puerto: `9090/TCP`
- Acceso restringido únicamente a **VLAN 10** (`10.10.10.0/24`) mediante OPNsense y `nftables` local.
- Instalación en cada nodo:
  ```bash
  sudo apt install -y cockpit
  sudo systemctl enable --now cockpit.socket
  ```
- URL de ejemplo: `https://srv-mgmt.sierrasalud.lan:9090`
