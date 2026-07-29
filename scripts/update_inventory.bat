@echo off

echo Getting EC2 Public IP...

for /f %%i in ('terraform -chdir=terraform output -raw ec2_public_ip') do set EC2_IP=%%i

echo [web] > ansible\inventory.ini
echo %EC2_IP% ansible_user=ubuntu ansible_ssh_private_key_file=/tmp/Infrasture.pem >> ansible\inventory.ini

echo Inventory Updated
echo EC2 IP = %EC2_IP%