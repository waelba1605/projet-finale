@echo off
REM ============================================================
REM  EduFST — Lancer l'application (Windows)
REM ============================================================
echo.
echo  Demarrage de MySQL...
net start MySQL 2>nul || echo MySQL deja demarre

echo.
echo  Lancement de EduFST E-Learning...
cd /d "%~dp0.."
mvn spring-boot:run

pause
