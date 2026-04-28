#!/bin/bash
# ============================================================
#  EduFST — Script d'installation automatique (Ubuntu/Debian)
# ============================================================
set -e

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; BLUE='\033[0;34m'; NC='\033[0m'

info()    { echo -e "${BLUE}[INFO]${NC}  $1"; }
success() { echo -e "${GREEN}[OK]${NC}    $1"; }
warning() { echo -e "${YELLOW}[WARN]${NC}  $1"; }
error()   { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

echo -e "${BLUE}"
echo "╔══════════════════════════════════════════════╗"
echo "║   EduFST — Installation Infrastructure       ║"
echo "║   Spring Boot · MySQL · Java 17              ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"

# ─── 1. MISE À JOUR SYSTÈME ───────────────────────────────
info "Mise à jour des paquets système..."
sudo apt-get update -q

# ─── 2. JAVA 17 ──────────────────────────────────────────
info "Vérification de Java..."
if java -version 2>&1 | grep -q "17\|21"; then
    success "Java $(java -version 2>&1 | head -1) déjà installé"
else
    info "Installation de Java 17..."
    sudo apt-get install -y openjdk-17-jdk
    echo 'export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64' >> ~/.bashrc
    echo 'export PATH=$JAVA_HOME/bin:$PATH' >> ~/.bashrc
    source ~/.bashrc
    success "Java 17 installé"
fi
java -version 2>&1

# ─── 3. MAVEN ────────────────────────────────────────────
info "Vérification de Maven..."
if command -v mvn &> /dev/null; then
    success "Maven $(mvn -version 2>&1 | head -1) déjà installé"
else
    info "Installation de Maven 3.9..."
    # Install via apt or manually for latest version
    sudo apt-get install -y maven
    success "Maven installé"
fi
mvn -version 2>&1 | head -1

# ─── 4. MYSQL 8 ──────────────────────────────────────────
info "Vérification de MySQL..."
if command -v mysql &> /dev/null; then
    success "MySQL $(mysql --version) déjà installé"
else
    info "Installation de MySQL 8..."
    sudo apt-get install -y mysql-server
    sudo systemctl start mysql
    sudo systemctl enable mysql
    success "MySQL 8 installé et démarré"
fi

# ─── 5. DÉMARRER MYSQL ───────────────────────────────────
info "Démarrage de MySQL..."
sudo systemctl start mysql 2>/dev/null || sudo service mysql start 2>/dev/null || true
sleep 2

# ─── 6. CRÉER LA BASE DE DONNÉES ─────────────────────────
info "Création de la base de données elearning..."
sudo mysql -u root << 'SQL'
CREATE DATABASE IF NOT EXISTS elearning CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'elearning'@'localhost' IDENTIFIED BY 'elearning123';
GRANT ALL PRIVILEGES ON elearning.* TO 'elearning'@'localhost';
FLUSH PRIVILEGES;
SELECT 'Base de données créée avec succès !' as Status;
SQL
success "Base de données 'elearning' créée"

# ─── 7. IMPORTER LE SCHEMA ───────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

if [ -f "$PROJECT_DIR/init.sql" ]; then
    info "Import du schéma SQL..."
    mysql -u elearning -pelearning123 elearning < "$PROJECT_DIR/init.sql"
    success "Schéma importé"
else
    warning "init.sql non trouvé dans $PROJECT_DIR"
fi

if [ -f "$PROJECT_DIR/src/main/resources/data.sql" ]; then
    info "Import des données de test..."
    mysql -u elearning -pelearning123 elearning < "$PROJECT_DIR/src/main/resources/data.sql"
    success "Données de test importées"
fi

# ─── 8. CONSTRUIRE L'APPLICATION ─────────────────────────
info "Construction de l'application Spring Boot..."
cd "$PROJECT_DIR"
mvn clean package -DskipTests
success "Application construite : target/elearning-platform-1.0.0.jar"

# ─── 9. CRÉER LE DOSSIER UPLOADS ─────────────────────────
mkdir -p "$PROJECT_DIR/uploads"
success "Dossier uploads/ créé"

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║          INSTALLATION TERMINÉE AVEC SUCCÈS !         ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "  ${BLUE}Lancer l'application :${NC}"
echo "    cd $PROJECT_DIR"
echo "    mvn spring-boot:run"
echo ""
echo -e "  ${BLUE}Ou avec le JAR :${NC}"
echo "    java -jar target/elearning-platform-1.0.0.jar"
echo ""
echo -e "  ${GREEN}Accéder à la plateforme :${NC} http://localhost:8080"
echo ""
echo "  Comptes de test:"
echo "    admin@fst.tn        / password123  (Admin)"
echo "    instructor@fst.tn   / password123  (Formateur)"
echo "    student@fst.tn      / password123  (Apprenant)"
echo ""
