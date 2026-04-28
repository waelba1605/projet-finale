# ============================================================
#  EduFST — Script d'installation automatique (Windows)
#  Exécuter en tant qu'Administrateur dans PowerShell
# ============================================================

$ErrorActionPreference = "Stop"

function Write-Info    { Write-Host "[INFO]  $args" -ForegroundColor Cyan }
function Write-Success { Write-Host "[OK]    $args" -ForegroundColor Green }
function Write-Warn    { Write-Host "[WARN]  $args" -ForegroundColor Yellow }

Write-Host ""
Write-Host "╔══════════════════════════════════════════════╗" -ForegroundColor Blue
Write-Host "║   EduFST — Installation Infrastructure       ║" -ForegroundColor Blue
Write-Host "║   Spring Boot · MySQL · Java 17 (Windows)    ║" -ForegroundColor Blue
Write-Host "╚══════════════════════════════════════════════╝" -ForegroundColor Blue
Write-Host ""

# ─── 1. CHOCOLATEY ───────────────────────────────────────
Write-Info "Vérification de Chocolatey (gestionnaire de paquets)..."
if (!(Get-Command choco -ErrorAction SilentlyContinue)) {
    Write-Info "Installation de Chocolatey..."
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    refreshenv
    Write-Success "Chocolatey installé"
} else {
    Write-Success "Chocolatey déjà installé"
}

# ─── 2. JAVA 17 ──────────────────────────────────────────
Write-Info "Installation de Java 17..."
if (!(Get-Command java -ErrorAction SilentlyContinue)) {
    choco install temurin17 -y
    refreshenv
    Write-Success "Java 17 installé"
} else {
    $javaVer = java -version 2>&1
    Write-Success "Java déjà installé : $javaVer"
}

# ─── 3. MAVEN ────────────────────────────────────────────
Write-Info "Installation de Maven..."
if (!(Get-Command mvn -ErrorAction SilentlyContinue)) {
    choco install maven -y
    refreshenv
    Write-Success "Maven installé"
} else {
    Write-Success "Maven déjà installé"
}

# ─── 4. MYSQL 8 ──────────────────────────────────────────
Write-Info "Installation de MySQL 8..."
if (!(Get-Command mysql -ErrorAction SilentlyContinue)) {
    choco install mysql -y --params "/Password:root123"
    Start-Sleep -Seconds 5
    # Start MySQL service
    Start-Service -Name "MySQL" -ErrorAction SilentlyContinue
    Write-Success "MySQL 8 installé"
} else {
    Write-Success "MySQL déjà installé"
}

# ─── 5. CRÉER LA BASE DE DONNÉES ─────────────────────────
Write-Info "Création de la base de données..."
$sqlSetup = @"
CREATE DATABASE IF NOT EXISTS elearning CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'elearning'@'localhost' IDENTIFIED BY 'elearning123';
GRANT ALL PRIVILEGES ON elearning.* TO 'elearning'@'localhost';
FLUSH PRIVILEGES;
"@

$sqlSetup | mysql -u root -proot123 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Success "Base de données 'elearning' créée"
} else {
    # Try without password (fresh install)
    $sqlSetup | mysql -u root 2>$null
    Write-Warn "Essayé sans mot de passe root"
}

# ─── 6. IMPORTER LE SCHEMA ───────────────────────────────
$scriptDir  = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectDir = Split-Path -Parent $scriptDir

$initSql = Join-Path $projectDir "init.sql"
if (Test-Path $initSql) {
    Write-Info "Import du schéma..."
    Get-Content $initSql | mysql -u elearning -pelearning123 elearning
    Write-Success "Schéma importé"
}

$dataSql = Join-Path $projectDir "src\main\resources\data.sql"
if (Test-Path $dataSql) {
    Write-Info "Import des données de test..."
    Get-Content $dataSql | mysql -u elearning -pelearning123 elearning
    Write-Success "Données importées"
}

# ─── 7. BUILD ────────────────────────────────────────────
Write-Info "Construction de l'application..."
Set-Location $projectDir
mvn clean package -DskipTests
Write-Success "Application construite"

# ─── 8. DOSSIER UPLOADS ──────────────────────────────────
New-Item -ItemType Directory -Path "uploads" -Force | Out-Null
Write-Success "Dossier uploads/ créé"

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║       INSTALLATION TERMINÉE AVEC SUCCÈS !        ║" -ForegroundColor Green
Write-Host "╚══════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
Write-Host "  Lancer l'application :" -ForegroundColor Cyan
Write-Host "    cd $projectDir"
Write-Host "    mvn spring-boot:run"
Write-Host ""
Write-Host "  Accéder à la plateforme : http://localhost:8080" -ForegroundColor Green
Write-Host ""
Write-Host "  Comptes de test:"
Write-Host "    admin@fst.tn       / password123  (Admin)"
Write-Host "    instructor@fst.tn  / password123  (Formateur)"
Write-Host "    student@fst.tn     / password123  (Apprenant)"
