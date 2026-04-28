# 🧪 GUIDE DE TEST COMPLET - PROJET E-LEARNING

## 📋 TABLE DES MATIÈRES
1. [Configuration préalable](#configuration-préalable)
2. [Tests des Authentification & Sécurité](#tests-des-authentifications)
3. [Tests des Cours & Modules](#tests-des-cours)
4. [Tests des Leçons](#tests-des-leçons)
5. [Tests des Inscriptions](#tests-des-inscriptions)
6. [Tests des Quiz](#tests-des-quiz)
7. [Tests des Progressions](#tests-des-progressions)
8. [Checklist Complète](#checklist-complète)

---

## 🔧 Configuration préalable

### Prérequis
- MySQL 8.x en cours d'exécution
- Java 17+
- Maven 3.6+
- Port 8080 disponible

### Installation de la BD
```bash
cd elearning-complete
./scripts/setup-linux.sh  # ou setup-macos.sh ou setup-windows.ps1

# Ou manuellement:
mysql -u root -p < init.sql
mysql elearning -u elearning -p < data.sql
```

### Démarrage du serveur
```bash
mvn spring-boot:run
```

Le serveur démarre sur http://localhost:8080

---

## 🔐 Tests des Authentifications

### Test 1: Enregistrement d'un nouvel utilisateur
```bash
POST http://localhost:8080/api/auth/register
Content-Type: application/json

{
  "firstName": "Jean",
  "lastName": "Dupont",
  "email": "jean@example.com",
  "password": "SecurePass123!",
  "role": "STUDENT"
}

# Réponse attendue: 201 Created
```

### Test 2: Connexion avec les comptes existants
```bash
# ADMIN
POST http://localhost:8080/api/auth/login
{
  "email": "admin@fst.tn",
  "password": "password123"
}

# INSTRUCTOR
POST http://localhost:8080/api/auth/login
{
  "email": "instructor@fst.tn",
  "password": "password123"
}

# STUDENT
POST http://localhost:8080/api/auth/login
{
  "email": "student@fst.tn",
  "password": "password123"
}

# Réponse: 
{
  "token": "eyJhbGciOiJIUzI1NiJ9...",
  "tokenType": "Bearer",
  "id": 4,
  "email": "student@fst.tn",
  "firstName": "Mohamed",
  "lastName": "Trabelsi",
  "role": "STUDENT"
}
```

### Test 3: Accès protégé avec JWT
```bash
# Utiliser le token obtenu
GET http://localhost:8080/api/courses
Authorization: Bearer eyJhbGciOiJIUzI1NiJ9...

# Réponse: Liste des cours
```

---

## 📚 Tests des Cours & Modules

### Test 4: Créer un cours (INSTRUCTOR seulement)
```bash
POST http://localhost:8080/api/courses
Authorization: Bearer <INSTRUCTOR_TOKEN>
Content-Type: application/json

{
  "title": "Nouveau Cours Test",
  "description": "Un cours pour tester",
  "courseCode": "TEST-001",
  "category": "Informatique",
  "level": "BEGINNER",
  "durationHours": 30,
  "price": 50.0
}

# Réponse: 201 Created avec le cours
```

### Test 5: Récupérer tous les cours
```bash
GET http://localhost:8080/api/courses

# Réponse: 
[
  {
    "id": 1,
    "title": "Introduction au Machine Learning",
    "description": "...",
    "category": "IA",
    "level": "BEGINNER",
    ...
  },
  ...
]
```

### Test 6: Créer un module pour un cours
```bash
POST http://localhost:8080/api/courses/1/modules
Authorization: Bearer <INSTRUCTOR_TOKEN>
Content-Type: application/json

{
  "title": "Module Test",
  "description": "Description du module test",
  "moduleOrder": 1,
  "isPublished": true
}

# Réponse: 201 Created
{
  "id": 7,
  "title": "Module Test",
  "description": "Description du module test",
  "courseId": 1,
  ...
}
```

### Test 7: Récupérer les modules d'un cours
```bash
GET http://localhost:8080/api/courses/1/modules

# Réponse:
[
  {
    "id": 1,
    "title": "Fondamentaux du Machine Learning",
    "description": "Les concepts de base du ML",
    "moduleOrder": 1,
    "courseId": 1
  },
  {
    "id": 2,
    "title": "Algorithmes et Modèles Pratiques",
    "description": "Mise en pratique avec Python",
    "moduleOrder": 2,
    "courseId": 1
  }
]
```

---

## 📖 Tests des Leçons

### Test 8: Créer une leçon dans un module
```bash
POST http://localhost:8080/api/modules/1/lessons
Authorization: Bearer <INSTRUCTOR_TOKEN>
Content-Type: application/json

{
  "title": "Introduction au ML",
  "content": "<h3>ML Expliqué</h3><p>Le ML c'est...</p>",
  "lessonNumber": 1,
  "durationMinutes": 45,
  "videoUrl": "https://youtube.com/...",
  "isPublished": true
}

# Réponse: 201 Created
```

### Test 9: Récupérer les leçons d'un module
```bash
GET http://localhost:8080/api/modules/1/lessons

# Réponse:
[
  {
    "id": 1,
    "title": "Qu'est-ce que le Machine Learning ?",
    "content": "...",
    "lessonNumber": 1,
    "durationMinutes": 45,
    "moduleId": 1,
    "isPublished": true
  },
  ...
]
```

### Test 10: Mettre à jour une leçon
```bash
PUT http://localhost:8080/api/modules/1/lessons/1
Authorization: Bearer <INSTRUCTOR_TOKEN>
Content-Type: application/json

{
  "title": "Introduction - Mis à jour",
  "content": "Nouveau contenu...",
  "lessonNumber": 1,
  "durationMinutes": 50
}

# Réponse: 200 OK
```

---

## 📝 Tests des Inscriptions

### Test 11: Inscrire un apprenant à un cours
```bash
POST http://localhost:8080/api/enrollments
Authorization: Bearer <STUDENT_TOKEN>
Content-Type: application/json

{
  "courseId": 1
}

# Réponse: 201 Created
{
  "id": 7,
  "studentId": 4,
  "courseId": 1,
  "enrollmentStatus": "ACTIVE",
  "progressPercentage": 0
}
```

### Test 12: Récupérer les inscriptions d'un apprenant
```bash
GET http://localhost:8080/api/enrollments/my-enrollments
Authorization: Bearer <STUDENT_TOKEN>

# Réponse: Liste des cours auxquels l'étudiant est inscrit
```

### Test 13: Changer le statut d'une inscription
```bash
PUT http://localhost:8080/api/enrollments/1
Authorization: Bearer <INSTRUCTOR_TOKEN>
Content-Type: application/json

{
  "enrollmentStatus": "COMPLETED"
}

# Réponse: 200 OK
```

---

## ❓ Tests des Quiz

### Test 14: Créer un quiz pour une leçon
```bash
POST http://localhost:8080/api/quizzes
Authorization: Bearer <INSTRUCTOR_TOKEN>
Content-Type: application/json

{
  "title": "Quiz Module 1",
  "description": "Testez vos connaissances",
  "lessonId": 1,
  "passingScore": 70,
  "isPublished": true
}

# Réponse: 201 Created
```

### Test 15: Créer une question
```bash
POST http://localhost:8080/api/questions
Authorization: Bearer <INSTRUCTOR_TOKEN>
Content-Type: application/json

{
  "questionText": "Quel type d'apprentissage utilise des données étiquetées ?",
  "quizId": 1,
  "questionNumber": 1,
  "points": 1
}

# Réponse: 201 Created
{
  "id": 31,
  "questionText": "Quel type...",
  "quizId": 1,
  "questionNumber": 1
}
```

### Test 16: Créer les options de réponse
```bash
POST http://localhost:8080/api/question-options
Authorization: Bearer <INSTRUCTOR_TOKEN>
Content-Type: application/json

{
  "questionId": 31,
  "optionText": "Apprentissage supervisé",
  "optionLetter": "A",
  "isCorrect": true,
  "optionNumber": 1
}

# Réponse: 201 Created

# Créer 3 autres options avec isCorrect: false
```

### Test 17: Soumettre un quiz
```bash
POST http://localhost:8080/api/quiz-results
Authorization: Bearer <STUDENT_TOKEN>
Content-Type: application/json

{
  "quizId": 1,
  "answers": [
    {
      "questionId": 31,
      "selectedOptionId": 1
    }
  ]
}

# Réponse: 201 Created avec score et is_passed
{
  "id": 7,
  "studentId": 4,
  "quizId": 1,
  "score": 1,
  "totalPoints": 1,
  "percentageScore": 100.00,
  "isPassed": true
}
```

---

## 📊 Tests des Progressions

### Test 18: Marquer une leçon comme complétée
```bash
POST http://localhost:8080/api/lesson-progress
Authorization: Bearer <STUDENT_TOKEN>
Content-Type: application/json

{
  "lessonId": 1,
  "isCompleted": true,
  "progressPercentage": 100
}

# Réponse: 201 Created
```

### Test 19: Récupérer la progression d'une leçon
```bash
GET http://localhost:8080/api/lesson-progress/lessons/1
Authorization: Bearer <STUDENT_TOKEN>

# Réponse: État de progression
```

### Test 20: Calculer le % de progression du cours
```bash
GET http://localhost:8080/api/progress/courses/1
Authorization: Bearer <STUDENT_TOKEN>

# Réponse:
{
  "courseId": 1,
  "totalLessons": 6,
  "completedLessons": 3,
  "progressPercentage": 50,
  "status": "IN_PROGRESS"
}
```

---

## 🌐 Tests des Interfaces Web

### Test 21: Page d'accueil (public)
```
Accéder à: http://localhost:8080/
Résultat attendu: Catalogue de cours avec pagination
```

### Test 22: Inscription (public)
```
Accéder à: http://localhost:8080/register
Résultat attendu: Formulaire d'inscription fonctionnel
```

### Test 23: Connexion
```
Accéder à: http://localhost:8080/login
Entrer: student@fst.tn / password123
Résultat attendu: Redirection vers /apprenant/dashboard
```

### Test 24: Dashboard Apprenant
```
Accéder à: http://localhost:8080/apprenant/dashboard
Résultat attendu:
- Liste des cours inscrits
- Progression de chaque cours
- Boutons "Apprendre" et "Quiz"
```

### Test 25: Dashboard Formateur
```
Accéder à: http://localhost:8080/formateur/dashboard
Résultat attendu:
- Stats: Mes cours, inscrits, progression
- Lien vers "Gérer modules"
- Lien vers "Créer un cours"
```

### Test 26: Gestion des Modules
```
Accéder à: http://localhost:8080/formateur/module-manage
Résultat attendu:
- Sélectionner un cours
- Voir liste des modules
- Bouton "Nouveau Module"
- Lien vers "Gérer leçons"
```

### Test 27: Gestion des Leçons
```
Accéder à: http://localhost:8080/formateur/lesson-manage?moduleId=1
Résultat attendu:
- Liste des leçons du module
- Bouton "Nouvelle Leçon"
- Lien vers "Quiz"
```

---

## 📋 Checklist Complète

### Backend APIs
- [ ] ✅ POST /api/auth/register
- [ ] ✅ POST /api/auth/login
- [ ] ✅ GET /api/courses (pagination)
- [ ] ✅ POST /api/courses (INSTRUCTOR)
- [ ] ✅ GET /api/courses/{id}
- [ ] ✅ PUT /api/courses/{id} (INSTRUCTOR)
- [ ] ✅ DELETE /api/courses/{id} (INSTRUCTOR)
- [ ] ✅ GET /api/courses/{courseId}/modules
- [ ] ✅ POST /api/courses/{courseId}/modules (INSTRUCTOR)
- [ ] ✅ GET /api/modules/{moduleId}/lessons
- [ ] ✅ POST /api/modules/{moduleId}/lessons (INSTRUCTOR)
- [ ] ✅ PUT /api/modules/{moduleId}/lessons/{lessonId}
- [ ] ✅ DELETE /api/modules/{moduleId}/lessons/{lessonId}
- [ ] ✅ POST /api/enrollments
- [ ] ✅ GET /api/enrollments/my-enrollments
- [ ] ✅ GET /api/quizzes/{quizId}
- [ ] ✅ POST /api/quiz-results
- [ ] ✅ POST /api/lesson-progress
- [ ] ✅ GET /api/progress/courses/{courseId}

### Frontend Pages
- [ ] ✅ Index / Catalogue (public)
- [ ] ✅ Login & Register
- [ ] ✅ Apprenant Dashboard
- [ ] ✅ Apprenant Learn Page
- [ ] ✅ Apprenant Quiz Page
- [ ] ✅ Formateur Dashboard
- [ ] ✅ Formateur Module Manage
- [ ] ✅ Formateur Lesson Manage
- [ ] ✅ Admin Dashboard

### Navigation & Liens
- [ ] ✅ Navbar avec menu contextuel (par rôle)
- [ ] ✅ Dashboard → Gérer modules
- [ ] ✅ Module manage → Lesson manage
- [ ] ✅ Lesson manage → Quiz manage
- [ ] ✅ Tous les boutons "Retour" fonctionnels

### Sécurité
- [ ] ✅ JWT validation sur endpoints
- [ ] ✅ Rôles ADMIN/INSTRUCTOR/STUDENT vérifiés
- [ ] ✅ Endpoint /api/auth/logout fonctionnel
- [ ] ✅ CORS configuré

### Données
- [ ] ✅ 3 cours créés
- [ ] ✅ 2 modules par cours (6 total)
- [ ] ✅ 3 leçons par module (18 total)
- [ ] ✅ 5+ questions par quiz
- [ ] ✅ Utilisateurs test créés
- [ ] ✅ Inscriptions test créées

---

## 🚀 Commandes Utiles

### Démarrer l'application
```bash
mvn spring-boot:run
```

### Tester avec curl
```bash
# Login et obtenir le token
TOKEN=$(curl -s -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"student@fst.tn","password":"password123"}' | jq -r '.token')

# Utiliser le token
curl -H "Authorization: Bearer $TOKEN" \
  http://localhost:8080/api/enrollments/my-enrollments
```

### Vérifier les logs
```bash
# Voir les logs Spring
tail -f logs/spring.log
```

### Réinitialiser la BD
```bash
./scripts/db-reset.sh
```

---

## 📝 Rapport de Test

**Date:** [Date du test]
**Testeur:** [Nom]
**Version:** v4.0

### Résumé
- Total Tests: 27
- Réussis: __
- Échoués: __
- % Réussite: __

### Problèmes trouvés
1. ...
2. ...

### Recommandations
1. ...
2. ...

---

**FIN DU GUIDE DE TEST**
