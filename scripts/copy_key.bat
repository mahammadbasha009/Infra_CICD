@echo off

echo =====================================
echo Copying PEM to WSL
echo =====================================

wsl -d Ubuntu -- bash -lc "cp /mnt/d/Devops_New/Infrastructure-Pipeline/Infrastructure-Pipeline/Infrasture.pem /tmp/"

IF ERRORLEVEL 1 (
    echo ERROR: Unable to copy PEM file.
    EXIT /B 1
)

wsl -d Ubuntu -- bash -lc "chmod 400 /tmp/Infrasture.pem"

IF ERRORLEVEL 1 (
    echo ERROR: Unable to change PEM permissions.
    EXIT /B 1
)

echo.
echo SSH Key Copied Successfully
EXIT /B 0