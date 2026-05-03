#!/bin/bash
# Comandos usados en el Laboratorio 5 - Osorio
VBoxManage createvm --name "Lab5-Alpine" --ostype "Linux26_64" --register
VBoxManage modifyvm "Lab5-Alpine" --nic1 nat
VBoxManage modifyvm "Lab5-Alpine" --nic2 hostonly --hostonlyadapter2 "VirtualBox Host-Only Ethernet Adapter"
VBoxManage snapshot "Lab5-Alpine" take "snap_base"
VBoxManage snapshot "Lab5-Alpine" take "snap_con_herramientas"
VBoxManage snapshot "Lab5-Alpine" restore "snap_base"
VBoxManage export "Lab5-Alpine" --output "Lab5-Alpine-export.ova" --manifest
