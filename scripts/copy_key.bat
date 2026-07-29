@echo off

echo =====================================
echo Copying PEM to WSL
echo =====================================

wsl -d Ubuntu -- bash -c "cp /mnt/d/Devops_New/Infrastructure-Pipeline/Infrastructure-Pipeline/Infrasture.pem /tmp/"

wsl -d Ubuntu -- bash -c "chmod 400 /tmp/Infrasture.pem"

echo SSH Key Copied Successfully