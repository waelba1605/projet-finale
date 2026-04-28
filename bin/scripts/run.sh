#!/bin/bash
# ============================================================
#  EduFST — Lancer l'application (Linux / macOS)
# ============================================================
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
GREEN='\033[0;32m'; BLUE='\033[0;34m'; NC='\033[0m'

echo -e "${BLUE}Démarrage de MySQL...${NC}"
sudo systemctl start mysql 2>/dev/null || sudo service mysql start 2>/dev/null || brew services start mysql@8.0 2>/dev/null || true

echo -e "${BLUE}Lancement de EduFST...${NC}"
cd "$PROJECT_DIR"

# Build si le JAR n'existe pas
if [ ! -f "target/elearning-platform-1.0.0.jar" ]; then
    echo "Construction en cours..."
    mvn clean package -DskipTests -q
fi

echo -e "${GREEN}Application démarrée → http://localhost:8080${NC}"
echo ""
echo "  admin@fst.tn       / password123"
echo "  instructor@fst.tn  / password123"
echo "  student@fst.tn     / password123"
echo ""
mvn spring-boot:run
