# Laboratorio 5: Virtualización con VBoxManage
**Estudiante:** Osorio

## Estructura del Repositorio
* `README.md`: Documentación completa.
* `capturas/`: Evidencias visuales de cada paso.
* `VBoxManage_commands.sh`: Script con los comandos utilizados.

## Paso 1 y 2: Despliegue de Alpine Linux
* **Configuración:** VM de 64 bits, 512MB RAM, 8GB VDI.
* **Instalación:** Se utilizó la ISO de Alpine Linux para una instalación mínima (diskless).
* **Acceso:** Usuario root configurado para administración.

## Paso 3: Configuración de Red
* Adaptador 1: NAT para salida a Internet.
* Adaptador 2: Host-Only para comunicación con el anfitrión.

## Paso 4: Gestión de Snapshots
Se crearon dos puntos de control:
1. `snap_base`: Sistema limpio.
2. `snap_con_herramientas`: Sistema con curl.
* **Verificación:** Tras restaurar `snap_base`, se confirmó que el comando `curl` no se encuentra en el sistema (`not found`), validando la reversión del estado.

## Paso 5: Exportación OVA
* Se generó el archivo `Lab5-Alpine-export.ova` como respaldo portable de la VM.
