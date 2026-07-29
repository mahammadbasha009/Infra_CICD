@echo off

echo ======================================
echo Terraform Init
echo ======================================

cd terraform

terraform init
IF ERRORLEVEL 1 EXIT /B 1

terraform validate
IF ERRORLEVEL 1 EXIT /B 1

terraform plan
IF ERRORLEVEL 1 EXIT /B 1

terraform apply -auto-approve
IF ERRORLEVEL 1 EXIT /B 1

cd ..

echo ======================================
echo Update Inventory
echo ======================================

call scripts\update_inventory.bat

echo ======================================
echo Copy SSH Key
echo ======================================

call scripts\copy_key.bat

echo ======================================
echo Ansible Ping
echo ======================================

wsl -d Ubuntu -- ansible all -i ansible/inventory.ini -m ping

echo ======================================
echo Deploy Apache
echo ======================================

wsl -d Ubuntu -- ansible-playbook -i ansible/install-apache.yml ansible/install-apache.yml

echo ======================================
echo Deployment Completed
echo ======================================