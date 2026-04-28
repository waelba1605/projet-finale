@echo off
chcp 65001 >nul
title EduFST — Reset Base de Donnees

echo  ⚠  ATTENTION : Toutes les donnees seront supprimees !
set /p confirm="Confirmer ? (oui/non) : "
if /i "%confirm%" NEQ "oui" (echo Annule. && pause && exit /b 0)

set "SCRIPT_DIR=%~dp0"

echo  Reinitialisation...
echo DROP DATABASE IF EXISTS elearning; CREATE DATABASE elearning CHARACTER SET utf8mb4; GRANT ALL ON elearning.* TO 'elearning'@'localhost'; > "%TEMP%\reset.sql"
mysql -u root -proot123 < "%TEMP%\reset.sql" 2>nul || mysql -u root < "%TEMP%\reset.sql" 2>nul

mysql -u elearning -pelearning123 elearning < "%SCRIPT_DIR%init.sql"
mysql -u elearning -pelearning123 elearning < "%SCRIPT_DIR%data.sql"
echo  [OK] Base de donnees reinitialisee !
pause
