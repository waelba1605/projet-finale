@echo off
chcp 65001 >nul
title EduFST — Installation Windows

echo.
echo  ╔══════════════════════════════════════════════════╗
echo  ║     EduFST — Installation Automatique Windows    ║
echo  ║     Java 17 + Maven + MySQL 8 + Spring Boot      ║
echo  ╚══════════════════════════════════════════════════╝
echo.

:: ─── Vérifier les droits Administrateur ──────────────────
net session >nul 2>&1
if %errorLevel% NEQ 0 (
    echo  [ERREUR] Ce script doit etre execute en tant qu'Administrateur !
    echo.
    echo  Clic droit sur INSTALLER.bat puis "Executer en tant qu'administrateur"
    echo.
    pause
    exit /b 1
)
echo  [OK] Droits administrateur confirmes

:: ─── Variables ────────────────────────────────────────────
set "TOOLS_DIR=C:\EduFST-Tools"
set "JAVA_URL=https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.10%%2B7/OpenJDK17U-jdk_x64_windows_hotspot_17.0.10_7.msi"
set "MAVEN_URL=https://archive.apache.org/dist/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.zip"
set "MYSQL_URL=https://dev.mysql.com/get/Downloads/MySQLInstaller/mysql-installer-community-8.0.36.0.msi"

mkdir "%TOOLS_DIR%" 2>nul

:: ─── Étape 1 : Java 17 ────────────────────────────────────
echo.
echo  [1/5] Verification de Java 17...
java -version >nul 2>&1
if %errorlevel% EQU 0 (
    for /f "tokens=3" %%v in ('java -version 2^>^&1 ^| findstr /i "version"') do set JAVA_VER=%%v
    echo  [OK] Java detecte : %JAVA_VER%
    goto :check_maven
)

echo  [INFO] Telechargement de Java 17 (Adoptium Temurin)...
echo  [INFO] Ceci peut prendre 2-3 minutes...
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol='Tls12'; Invoke-WebRequest -Uri 'https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.10+7/OpenJDK17U-jdk_x64_windows_hotspot_17.0.10_7.msi' -OutFile '%TOOLS_DIR%\java17.msi' -UseBasicParsing}"
if not exist "%TOOLS_DIR%\java17.msi" (
    echo  [ERREUR] Echec du telechargement de Java. Installation manuelle requise.
    echo  Telecharger : https://adoptium.net/temurin/releases/?version=17
    goto :manual_java
)
echo  [INFO] Installation de Java 17...
msiexec /i "%TOOLS_DIR%\java17.msi" /quiet ADDLOCAL=FeatureMain,FeatureEnvironment,FeatureJarFileRunWith,FeatureJavaHome
echo  [OK] Java 17 installe

:manual_java
set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.10.7-hotspot"
if not exist "%JAVA_HOME%" set "JAVA_HOME=C:\Program Files\Java\jdk-17"
if not exist "%JAVA_HOME%" set "JAVA_HOME=C:\Program Files\Microsoft\jdk-17.0.10.7-hotspot"

:check_maven
:: ─── Étape 2 : Maven ─────────────────────────────────────
echo.
echo  [2/5] Verification de Maven...
mvn -version >nul 2>&1
if %errorlevel% EQU 0 (
    echo  [OK] Maven deja installe
    goto :check_mysql
)

echo  [INFO] Telechargement de Maven 3.9.6...
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol='Tls12'; Invoke-WebRequest -Uri 'https://archive.apache.org/dist/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.zip' -OutFile '%TOOLS_DIR%\maven.zip' -UseBasicParsing}"
if not exist "%TOOLS_DIR%\maven.zip" (
    echo  [ERREUR] Echec telechargement Maven.
    echo  Telecharger manuellement : https://maven.apache.org/download.cgi
    pause
    goto :check_mysql
)
echo  [INFO] Extraction de Maven...
powershell -Command "Expand-Archive -Path '%TOOLS_DIR%\maven.zip' -DestinationPath '%TOOLS_DIR%' -Force"
set "MAVEN_HOME=%TOOLS_DIR%\apache-maven-3.9.6"
setx MAVEN_HOME "%MAVEN_HOME%" /M >nul
setx PATH "%PATH%;%MAVEN_HOME%\bin" /M >nul
set "PATH=%PATH%;%MAVEN_HOME%\bin"
echo  [OK] Maven 3.9.6 installe dans %MAVEN_HOME%

:check_mysql
:: ─── Étape 3 : MySQL ─────────────────────────────────────
echo.
echo  [3/5] Verification de MySQL...
mysql --version >nul 2>&1
if %errorlevel% EQU 0 (
    echo  [OK] MySQL deja installe
    goto :setup_db
)

echo  [INFO] Telechargement de MySQL 8.0...
echo  [INFO] Ceci peut prendre 5-10 minutes...
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol='Tls12'; Invoke-WebRequest -Uri 'https://dev.mysql.com/get/Downloads/MySQLInstaller/mysql-installer-community-8.0.36.0.msi' -OutFile '%TOOLS_DIR%\mysql-installer.msi' -UseBasicParsing}"
if exist "%TOOLS_DIR%\mysql-installer.msi" (
    echo  [INFO] Lancement de l'installateur MySQL...
    echo  [INFO] Dans l'installateur : choisir "Server Only" et mot de passe root = root123
    start /wait msiexec /i "%TOOLS_DIR%\mysql-installer.msi"
    echo  [OK] MySQL installe
) else (
    echo  [WARN] Telecharger MySQL manuellement : https://dev.mysql.com/downloads/installer/
)

:: Ajouter MySQL au PATH
for /d %%i in ("C:\Program Files\MySQL\MySQL Server 8*") do set "MYSQL_PATH=%%i\bin"
if defined MYSQL_PATH (
    setx PATH "%PATH%;%MYSQL_PATH%" /M >nul
    set "PATH=%PATH%;%MYSQL_PATH%"
)

:setup_db
:: ─── Étape 4 : Créer la base de données ──────────────────
echo.
echo  [4/5] Configuration de la base de donnees...
set "SCRIPT_DIR=%~dp0"

:: Essayer de se connecter à MySQL
echo  [INFO] Connexion a MySQL...
echo CREATE DATABASE IF NOT EXISTS elearning CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci; > "%TEMP%\setup_db.sql"
echo CREATE USER IF NOT EXISTS 'elearning'@'localhost' IDENTIFIED BY 'elearning123'; >> "%TEMP%\setup_db.sql"
echo GRANT ALL PRIVILEGES ON elearning.* TO 'elearning'@'localhost'; >> "%TEMP%\setup_db.sql"
echo FLUSH PRIVILEGES; >> "%TEMP%\setup_db.sql"
echo SELECT 'Base de donnees creee !' as Status; >> "%TEMP%\setup_db.sql"

mysql -u root -proot123 < "%TEMP%\setup_db.sql" >nul 2>&1
if %errorlevel% EQU 0 (
    echo  [OK] Base de donnees 'elearning' creee ^(root/root123^)
    goto :import_sql
)
mysql -u root < "%TEMP%\setup_db.sql" >nul 2>&1
if %errorlevel% EQU 0 (
    echo  [OK] Base de donnees 'elearning' creee ^(root sans mot de passe^)
    goto :import_sql
)
echo  [WARN] Impossible de creer la BDD automatiquement.
echo  Executer manuellement dans MySQL Workbench ou mysql :
echo    CREATE DATABASE elearning;
echo    CREATE USER 'elearning'@'localhost' IDENTIFIED BY 'elearning123';
echo    GRANT ALL ON elearning.* TO 'elearning'@'localhost';

:import_sql
:: Import schema
if exist "%SCRIPT_DIR%init.sql" (
    echo  [INFO] Import du schema SQL...
    mysql -u elearning -pelearning123 elearning < "%SCRIPT_DIR%init.sql" >nul 2>&1
    if %errorlevel% EQU 0 (echo  [OK] Schema importe) else (echo  [WARN] Erreur import schema)
)

:: Import donnees de test
if exist "%SCRIPT_DIR%data.sql" (
    echo  [INFO] Import des donnees de test...
    mysql -u elearning -pelearning123 elearning < "%SCRIPT_DIR%data.sql" >nul 2>&1
    if %errorlevel% EQU 0 (echo  [OK] Donnees de test importees) else (echo  [WARN] Erreur import donnees)
)

:: ─── Étape 5 : Compiler et Lancer ────────────────────────
echo.
echo  [5/5] Compilation du projet Spring Boot...
if exist "%SCRIPT_DIR%pom.xml" (
    cd /d "%SCRIPT_DIR%"
    mkdir uploads 2>nul
    call mvn clean package -DskipTests
    if %errorlevel% EQU 0 (
        echo.
        echo  [OK] Application compilee avec succes !
    ) else (
        echo.
        echo  [WARN] Erreur de compilation. Verifiez Java et Maven.
    )
) else (
    echo  [WARN] pom.xml introuvable. Placez ce script dans le dossier racine du projet.
)

:: ─── Résumé ───────────────────────────────────────────────
echo.
echo  ╔══════════════════════════════════════════════════════╗
echo  ║          INSTALLATION TERMINÉE !                     ║
echo  ╚══════════════════════════════════════════════════════╝
echo.
echo  Pour lancer l'application : double-cliquer sur LANCER.bat
echo.
echo  Ou dans PowerShell/CMD :
echo    mvn spring-boot:run
echo.
echo  Puis ouvrir : http://localhost:8080
echo.
echo  Comptes de test :
echo    admin@fst.tn       / password123  (Admin)
echo    instructor@fst.tn  / password123  (Formateur)
echo    student@fst.tn     / password123  (Apprenant)
echo.
pause
