# Laboratorio 5: Virtualización con VBoxManage

Estudiante: Osorio

## Estructura del Repositorio

- README.md: documentación completa del laboratorio.
- capturas/: evidencias visuales de cada checkpoint.
- VBoxManage_commands.sh: comandos utilizados durante el laboratorio.

---

## Paso 1 — Creación de la Máquina Virtual

Se creó una máquina virtual llamada `Lab5-Alpine` utilizando Oracle VirtualBox.

### Configuración utilizada

- Sistema operativo: Linux 64 bits
- Memoria RAM: 1024 MB
- Disco duro: VDI dinámico de 10 GB
- Red inicial: NAT
- ISO utilizada: Alpine Linux Standard 3.19

La ISO fue montada correctamente como unidad óptica y la VM quedó lista para instalación.

---

## Paso 2 — Instalación de Alpine Linux

Se inició la VM desde la ISO y se ejecutó el instalador mediante:

```bash
setup-alpine
```

### Configuración aplicada

- Hostname: `lab5-vm`
- Interfaz de red: `eth0`
- Configuración IP: DHCP
- DNS: `8.8.8.8`
- Zona horaria: `America/Bogota`
- Servidor SSH: `openssh`

La instalación se realizó correctamente sobre el disco `sda`.

Posteriormente se apagó la VM y se retiró la ISO para iniciar desde el disco virtual instalado.

---

## Paso 3 — Configuración de Red

Se probaron distintos modos de red disponibles en VirtualBox.

### NAT

- La VM obtuvo una IP del rango `10.0.2.x`
- Se verificó acceso a Internet usando:

```bash
ping -c 3 8.8.8.8
```

### Host-Only

- La VM obtuvo una IP del rango `192.168.56.x`
- Se verificó comunicación con el anfitrión
- No hubo acceso a Internet desde la VM

---

## Paso 4 — Gestión de Snapshots

Se crearon los siguientes snapshots:

- `snap_base`
  - Sistema Alpine recién instalado

- `snap_con_herramientas`
  - Sistema con herramientas adicionales instaladas:
    - curl
    - wget
    - nano
    - htop

### Verificación

Después de restaurar `snap_base`, se comprobó que las herramientas instaladas ya no estaban disponibles, confirmando que la restauración funcionó correctamente.

---

## Paso 5 — Exportación OVA

La máquina virtual fue exportada correctamente utilizando:

```bash
VBoxManage export "Lab5-Alpine" --output "Lab5-Alpine-export.ova"
```

Se generó el archivo:

```text
Lab5-Alpine-export.ova
```

el cual permite importar la máquina virtual en otros entornos compatibles.

---

## Conclusiones

- El modo NAT permite acceso a Internet mediante el anfitrión.
- El modo Host-Only permite comunicación aislada entre anfitrión y máquina virtual.
- Los snapshots facilitan restaurar estados anteriores del sistema rápidamente.
- El formato OVA permite distribuir máquinas virtuales de forma portable.
