#!/bin/bash

echo "Terraform Init"
cd terraform
terraform init

echo "Terraform Validate"
terraform validate

echo "Terraform Plan"
terraform plan

echo "Terraform Apply"
terraform apply -auto-approve

cd ..

echo "Update Inventory"
bash scripts/update_inventory.sh

echo "Copy PEM"
bash scripts/copy_key.sh

echo "Ansible Ping"
ansible all -i ansible/inventory.ini -m ping

echo "Run Playbook"
ansible-playbook -i ansible/inventory.ini ansible/install-apache.yml