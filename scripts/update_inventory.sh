#!/bin/bash

IP=$(cd terraform && terraform output -raw ec2_public_ip)

echo "[web]" > ansible/inventory.ini
echo "$IP ansible_user=ubuntu ansible_ssh_private_key_file=/tmp/Infrasture.pem" >> ansible/inventory.ini

echo "Inventory updated with IP: $IP"