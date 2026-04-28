# 🎓 EduFST — Plateforme E-Learning

**Mini-Projet Spring Boot · FST Tunis · Master STR · 2025/2026**  
Encadrant : Nader Belhadj — Software Ing. | Chercheur IA

---

## 🚀 Démarrage rapide

### Prérequis
- Java 17+
- Maven 3.8+
- MySQL 8

### 1. Créer la base de données
```sql
CREATE DATABASE elearning CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'elearning'@'localhost' IDENTIFIED BY 'elearning123';
GRANT ALL PRIVILEGES ON elearning.* TO 'elearning'@'localhost';
FLUSH PRIVILEGES;
```

### 2. Lancer l'application
```bash
mvn spring-boot:run
```

### 3. Accéder à la plateforme
Ouvrez : **http://localhost:8080**

---

## 👥 Comptes de test

| Rôle | Email | Mot de passe |
|------|-------|-------------|
| Admin | admin@fst.tn | password123 |
| Formateur 1 | instructor@fst.tn | password123 |
| Formateur 2 | instructor2@fst.tn | password123 |
| Apprenant 1 | student@fst.tn | password123 |
| Apprenant 2 | student2@fst.tn | password123 |

---

## 📄 Pages disponibles

| URL | Description | Accès |
|-----|-------------|-------|
| `/` | Accueil & présentation | Public |
| `/catalogue` | Catalogue des cours | Public |
| `/course/{id}` | Détail d'un cours | Public |
| `/login` | Connexion | Public |
| `/register` | Inscription | Public |
| `/apprenant/dashboard` | Espace apprenant | STUDENT |
| `/apprenant/learn/{courseId}` | Apprentissage | STUDENT |
| `/apprenant/quiz/{quizId}` | Quiz interactif | STUDENT |
| `/formateur/dashboard` | Espace formateur | INSTRUCTOR |
| `/formateur/course/new` | Créer un cours | INSTRUCTOR |
| `/formateur/course/{id}/manage` | Gérer un cours | INSTRUCTOR |
| `/admin/dashboard` | Administration | ADMIN |

## 🔗 API REST

Base URL : `http://localhost:8080/api/v1`

| Méthode | Endpoint | Description |
|---------|----------|-------------|
| POST | `/auth/register` | Inscription |
| POST | `/auth/login` | Connexion |
| GET | `/courses` | Liste des cours publiés |
| GET | `/courses/{id}` | Détail d'un cours |
| POST | `/courses` | Créer un cours (INSTRUCTOR) |
| GET | `/enrollments/my-courses` | Mes inscriptions (STUDENT) |
| POST | `/enrollments?courseId={id}` | S'inscrire (STUDENT) |
| GET | `/lessons/course/{id}` | Leçons d'un cours |
| POST | `/lesson-progress/complete?lessonId={id}` | Marquer leçon complétée |
| GET | `/progress/course/{id}` | Progression d'un cours |
| GET | `/quizzes/{id}` | Quiz |
| POST | `/quiz-results/submit` | Soumettre un quiz |

## 🏗️ Architecture

```
src/main/java/com/elearning/
├── config/          SecurityConfig, WebConfig
├── controller/      REST Controllers (/api/v1/**) + WebController (HTML)
├── dto/             Data Transfer Objects
├── exception/       Gestion des erreurs globale
├── model/entity/    Entités JPA
├── repository/      Spring Data JPA Repositories
├── security/        JWT Auth Filter, Token Provider
└── service/         Services métier

src/main/resources/
├── templates/       Pages Thymeleaf
│   ├── index.html           Accueil
│   ├── login.html           Connexion
│   ├── register.html        Inscription
│   ├── catalogue.html       Catalogue
│   ├── course-detail.html   Détail cours
│   ├── apprenant/           Espace apprenant
│   ├── formateur/           Espace formateur
│   └── admin/               Administration
├── static/
│   ├── css/main.css         Styles personnalisés
│   └── js/app.js            Utilitaires JS
└── data.sql                 Données de test
```

## 🛡️ Sécurité
- JWT (JSON Web Token) — stateless
- BCrypt password hashing
- Role-based access control (ADMIN, INSTRUCTOR, STUDENT)

## 🔖 Tags Git
```bash
git tag v1.0 -m "Week 1: Setup & Security"
git tag v2.0 -m "Week 2: Catalogue & CRUD"
git tag v3.0 -m "Week 3: Progress & Quiz"
git tag v4.0 -m "Week 4: Dashboards & Final"
```
