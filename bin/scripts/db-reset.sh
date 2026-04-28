#!/bin/bash
# ============================================================
#  EduFST — Réinitialiser la base de données
# ============================================================
RED='\033[0;31m'; GREEN='\033[0;32m'; BLUE='\033[0;34m'; NC='\033[0m'
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

echo -e "${RED}⚠️  Ceci va supprimer et recréer toutes les données !${NC}"
read -p "Confirmer ? (oui/non) : " confirm
[ "$confirm" != "oui" ] && echo "Annulé." && exit 0

echo -e "${BLUE}Réinitialisation de la base de données...${NC}"
sudo mysql -u root << 'SQL'
DROP DATABASE IF EXISTS elearning;
CREATE DATABASE elearning CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
GRANT ALL PRIVILEGES ON elearning.* TO 'elearning'@'localhost';
FLUSH PRIVILEGES;
SQL

mysql -u elearning -pelearning123 elearning < "$PROJECT_DIR/init.sql"
mysql -u elearning -pelearning123 elearning < "$PROJECT_DIR/src/main/resources/data.sql"
echo -e "${GREEN}Base de données réinitialisée avec les données de test !${NC}"
