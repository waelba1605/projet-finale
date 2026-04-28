@echo off
chcp 65001 >nul
title EduFST — Lancement

echo.
echo  ╔══════════════════════════════════╗
echo  ║    EduFST — Demarrage            ║
echo  ╚══════════════════════════════════╝
echo.

:: Démarrer MySQL
echo  [1/3] Demarrage de MySQL...
net start MySQL >nul 2>&1
net start MySQL80 >nul 2>&1
echo  [OK] MySQL pret

:: Aller dans le dossier du projet
set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

:: Build si JAR absent
if not exist "target\elearning-platform-1.0.0.jar" (
    echo  [2/3] Compilation en cours (premiere fois)...
    call mvn clean package -DskipTests -q
    if %errorlevel% NEQ 0 (
        echo  [ERREUR] Echec de la compilation !
        echo  Verifiez que Java 17 et Maven sont installes.
        pause
        exit /b 1
    )
    echo  [OK] Application compilee
) else (
    echo  [2/3] Application deja compilee
)

echo  [3/3] Lancement de Spring Boot...
echo.
echo  ╔══════════════════════════════════════════════╗
echo  ║  Plateforme disponible sur :                 ║
echo  ║  http://localhost:8080                       ║
echo  ║                                              ║
echo  ║  Appuyer sur CTRL+C pour arreter             ║
echo  ╚══════════════════════════════════════════════╝
echo.
mvn spring-boot:run

pause
