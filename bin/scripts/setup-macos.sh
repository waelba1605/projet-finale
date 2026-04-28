#!/bin/bash
# ============================================================
#  EduFST — Script d'installation automatique (macOS)
# ============================================================
set -e
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; BLUE='\033[0;34m'; NC='\033[0m'
info()    { echo -e "${BLUE}[INFO]${NC}  $1"; }
success() { echo -e "${GREEN}[OK]${NC}    $1"; }

echo -e "${BLUE}"
echo "╔══════════════════════════════════════════════╗"
echo "║   EduFST — Installation (macOS / Homebrew)   ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"

# 1. Homebrew
if ! command -v brew &>/dev/null; then
    info "Installation de Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
success "Homebrew OK"

# 2. Java 17
if ! java -version 2>&1 | grep -q "17\|21"; then
    info "Installation de Java 17..."
    brew install --cask temurin@17
    export JAVA_HOME=$(/usr/libexec/java_home -v 17)
    echo 'export JAVA_HOME=$(/usr/libexec/java_home -v 17)' >> ~/.zshrc
fi
success "Java: $(java -version 2>&1 | head -1)"

# 3. Maven
if ! command -v mvn &>/dev/null; then
    info "Installation de Maven..."
    brew install maven
fi
success "Maven: $(mvn -version 2>&1 | head -1)"

# 4. MySQL
if ! command -v mysql &>/dev/null; then
    info "Installation de MySQL 8..."
    brew install mysql@8.0
    brew services start mysql@8.0
    export PATH="/opt/homebrew/opt/mysql@8.0/bin:$PATH"
    echo 'export PATH="/opt/homebrew/opt/mysql@8.0/bin:$PATH"' >> ~/.zshrc
    sleep 3
fi
success "MySQL: $(mysql --version)"

# 5. Démarrer MySQL
brew services start mysql@8.0 2>/dev/null || true
sleep 2

# 6. Créer la base de données
info "Création de la base de données..."
mysql -u root << 'SQL'
CREATE DATABASE IF NOT EXISTS elearning CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'elearning'@'localhost' IDENTIFIED BY 'elearning123';
GRANT ALL PRIVILEGES ON elearning.* TO 'elearning'@'localhost';
FLUSH PRIVILEGES;
SQL
success "Base de données 'elearning' créée"

# 7. Import SQL
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

[ -f "$PROJECT_DIR/init.sql" ] && mysql -u elearning -pelearning123 elearning < "$PROJECT_DIR/init.sql" && success "Schéma importé"
[ -f "$PROJECT_DIR/src/main/resources/data.sql" ] && mysql -u elearning -pelearning123 elearning < "$PROJECT_DIR/src/main/resources/data.sql" && success "Données importées"

# 8. Build
info "Construction de l'application..."
cd "$PROJECT_DIR" && mvn clean package -DskipTests
mkdir -p uploads
success "Application prête !"

echo ""
echo -e "${GREEN}Installation terminée !${NC}"
echo -e "Lancer : ${BLUE}mvn spring-boot:run${NC}"
echo -e "Accéder : ${GREEN}http://localhost:8080${NC}"
