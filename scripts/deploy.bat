@echo off
setlocal

echo ======================================
echo Infrastructure CI/CD Deployment
echo ======================================

REM ===================================================
REM Terraform
REM ===================================================

echo.
echo ======================================
echo Terraform Init
echo ======================================

cd terraform

terraform init
IF ERRORLEVEL 1 (
    echo ERROR: Terraform Init Failed
    EXIT /B 1
)

echo.
echo ======================================
echo Terraform Validate
echo ======================================

terraform validate
IF ERRORLEVEL 1 (
    echo ERROR: Terraform Validate Failed
    EXIT /B 1
)

echo.
echo ======================================
echo Terraform Plan
echo ======================================

terraform plan
IF ERRORLEVEL 1 (
    echo ERROR: Terraform Plan Failed
    EXIT /B 1
)

echo.
echo ======================================
echo Terraform Apply
echo ======================================

terraform apply -auto-approve
IF ERRORLEVEL 1 (
    echo ERROR: Terraform Apply Failed
    EXIT /B 1
)

cd ..

REM ===================================================
REM Update Inventory
REM ===================================================

echo.
echo ======================================
echo Updating Inventory
echo ======================================

call scripts\update_inventory.bat

IF ERRORLEVEL 1 (
    echo ERROR: Inventory Update Failed
    EXIT /B 1
)

REM ===================================================
REM Copy PEM
REM ===================================================

echo.
echo ======================================
echo Copy SSH Key
echo ======================================

call scripts\copy_key.bat

IF ERRORLEVEL 1 (
    echo ERROR: Copy Key Failed
    EXIT /B 1
)

REM ===================================================
REM Test WSL
REM ===================================================

echo.
echo ======================================
echo Checking WSL
echo ======================================

wsl -d Ubuntu -- bash -lc "pwd"

IF ERRORLEVEL 1 (
    echo ERROR: WSL is not available.
    EXIT /B 1
)

REM ===================================================
REM Ansible Ping
REM ===================================================

echo.
echo ======================================
echo Ansible Ping
echo ======================================

wsl -d Ubuntu -- bash -lc ^
"cd /mnt/d/Devops_New/Infrastructure-Pipeline/Infrastructure-Pipeline && ansible all -i ansible/inventory.ini -m ping"

IF ERRORLEVEL 1 (
    echo ERROR: Ansible Ping Failed
    EXIT /B 1
)

REM ===================================================
REM Deploy Apache
REM ===================================================

echo.
echo ======================================
echo Deploy Apache
echo ======================================

wsl -d Ubuntu -- bash -lc ^
"cd /mnt/d/Devops_New/Infrastructure-Pipeline/Infrastructure-Pipeline && ansible-playbook -i ansible/inventory.ini ansible/install-apache.yml"

IF ERRORLEVEL 1 (
    echo ERROR: Apache Deployment Failed
    EXIT /B 1
)

echo.
echo ======================================
echo Infrastructure Deployment Successful
echo ======================================

endlocal
EXIT /B 0