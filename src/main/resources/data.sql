-- ======================================
-- E-Learning Platform - Données de test
-- ======================================

-- Users (password = BCrypt of "password123")
INSERT IGNORE INTO users (id, first_name, last_name, email, password, role, is_active, created_at, updated_at) VALUES
(1, 'Admin', 'FST', 'admin@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'ADMIN', true, NOW(), NOW()),
(2, 'Ahmed', 'Ben Salah', 'instructor@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'INSTRUCTOR', true, NOW(), NOW()),
(3, 'Sarra', 'Mansour', 'instructor2@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'INSTRUCTOR', true, NOW(), NOW()),
(4, 'Mohamed', 'Trabelsi', 'student@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'STUDENT', true, NOW(), NOW()),
(5, 'Fatma', 'Chaari', 'student2@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'STUDENT', true, NOW(), NOW()),
(6, 'Omar', 'Khlifi', 'student3@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'STUDENT', true, NOW(), NOW());

-- ======================================
-- COURSE 1: Introduction au Machine Learning
-- ======================================
INSERT IGNORE INTO courses (id, title, description, course_code, category, level, duration_hours, price, instructor_id, is_published, created_at, updated_at) VALUES
(1, 'Introduction au Machine Learning', 'Découvrez les fondamentaux du Machine Learning : algorithmes supervisés, non supervisés et par renforcement.', 'ML-101', 'IA', 'BEGINNER', 40, 0.0, 2, true, NOW(), NOW());

-- Modules for Course 1
INSERT IGNORE INTO modules (id, title, description, module_order, is_published, course_id, created_at, updated_at) VALUES
(1, 'Fondamentaux du Machine Learning', 'Les concepts de base du ML', 1, true, 1, NOW(), NOW()),
(2, 'Algorithmes et Modèles Pratiques', 'Mise en pratique avec Python', 2, true, 1, NOW(), NOW());

-- Lessons for Module 1
INSERT IGNORE INTO lessons (id, title, content, lesson_number, duration_minutes, is_published, module_id, created_at, updated_at) VALUES
(1, 'Qu''est-ce que le Machine Learning ?', '<h3>Introduction</h3><p>Découvrez l''apprentissage automatique et ses trois paradigmes : supervisé, non supervisé, et par renforcement.</p>', 1, 45, true, 1, NOW(), NOW()),
(2, 'Environnement Python', '<h3>Setup Python</h3><p>Installez NumPy, Pandas, Scikit-learn et matplotlib.</p>', 2, 60, true, 1, NOW(), NOW()),
(3, 'Préparation des données', '<h3>Data Preprocessing</h3><p>Nettoyage et normalisation des données.</p>', 3, 50, true, 1, NOW(), NOW());

-- Lessons for Module 2
INSERT IGNORE INTO lessons (id, title, content, lesson_number, duration_minutes, is_published, module_id, created_at, updated_at) VALUES
(4, 'Régression Linéaire', '<h3>Linear Regression</h3><p>Modèle y = β₀ + β₁x + ε</p>', 1, 75, true, 2, NOW(), NOW()),
(5, 'Classification', '<h3>Logistic Regression</h3><p>Classification binaire et multiclasse.</p>', 2, 70, true, 2, NOW(), NOW()),
(6, 'Clustering', '<h3>K-Means</h3><p>Apprentissage non supervisé avec clustering.</p>', 3, 65, true, 2, NOW(), NOW());

-- ======================================
-- COURSE 2: Spring Boot Avancé
-- ======================================
INSERT IGNORE INTO courses (id, title, description, course_code, category, level, duration_hours, price, instructor_id, is_published, created_at, updated_at) VALUES
(2, 'Développement Backend avec Spring Boot 3', 'Créez des APIs REST robustes avec Spring Boot, JPA et JWT.', 'SPRING-301', 'Informatique', 'INTERMEDIATE', 50, 150.0, 2, true, NOW(), NOW());

-- Modules for Course 2
INSERT IGNORE INTO modules (id, title, description, module_order, is_published, course_id, created_at, updated_at) VALUES
(3, 'Architecture REST APIs', 'Concevoir une architecture MVC robuste', 1, true, 2, NOW(), NOW()),
(4, 'Persistance et Sécurité', 'Spring Data JPA, JWT et Tests', 2, true, 2, NOW(), NOW());

-- Lessons for Module 3
INSERT IGNORE INTO lessons (id, title, content, lesson_number, duration_minutes, is_published, module_id, created_at, updated_at) VALUES
(7, 'Architecture Spring Boot', '<h3>Pattern MVC</h3><p>Controllers, Services, Repositories.</p>', 1, 60, true, 3, NOW(), NOW()),
(8, 'Créer des APIs REST', '<h3>HTTP Methods</h3><p>GET, POST, PUT, DELETE avec codes de réponse.</p>', 2, 75, true, 3, NOW(), NOW()),
(9, 'Validation et Erreurs', '<h3>Exception Handling</h3><p>Bean Validation et GlobalExceptionHandler.</p>', 3, 55, true, 3, NOW(), NOW());

-- Lessons for Module 4
INSERT IGNORE INTO lessons (id, title, content, lesson_number, duration_minutes, is_published, module_id, created_at, updated_at) VALUES
(10, 'Spring Data JPA', '<h3>Requêtes JPQL</h3><p>@Query, pagination avec Pageable.</p>', 1, 80, true, 4, NOW(), NOW()),
(11, 'Authentification JWT', '<h3>Tokens JWT</h3><p>Authentification stateless pour les APIs.</p>', 2, 70, true, 4, NOW(), NOW()),
(12, 'Tests avec Mockito', '<h3>Testing</h3><p>Tests unitaires et tests d''intégration.</p>', 3, 65, true, 4, NOW(), NOW());

-- ======================================
-- COURSE 3: Sécurité des Systèmes
-- ======================================
INSERT IGNORE INTO courses (id, title, description, course_code, category, level, duration_hours, price, instructor_id, is_published, created_at, updated_at) VALUES
(3, 'Sécurité des Systèmes Informatiques', 'Cryptographie, vulnérabilités et techniques de défense.', 'SEC-401', 'Sécurité', 'ADVANCED', 45, 200.0, 3, true, NOW(), NOW());

-- Modules for Course 3
INSERT IGNORE INTO modules (id, title, description, module_order, is_published, course_id, created_at, updated_at) VALUES
(5, 'Cryptographie et Défense', 'Algorithmes de chiffrement', 1, true, 3, NOW(), NOW()),
(6, 'Vulnérabilités et Pentesting', 'OWASP Top 10 et tests de pénétration', 2, true, 3, NOW(), NOW());

-- Lessons for Module 5
INSERT IGNORE INTO lessons (id, title, content, lesson_number, duration_minutes, is_published, module_id, created_at, updated_at) VALUES
(13, 'Cryptographie', '<h3>Chiffrement</h3><p>Symétrique, asymétrique et hachage.</p>', 1, 75, true, 5, NOW(), NOW()),
(14, 'Digital Signatures', '<h3>PKI</h3><p>Certificats X.509 et validation.</p>', 2, 70, true, 5, NOW(), NOW()),
(15, 'TLS/SSL', '<h3>HTTPS</h3><p>Handshake TLS et sécurisation des connexions.</p>', 3, 65, true, 5, NOW(), NOW());

-- Lessons for Module 6
INSERT IGNORE INTO lessons (id, title, content, lesson_number, duration_minutes, is_published, module_id, created_at, updated_at) VALUES
(16, 'OWASP Top 10', '<h3>Risques</h3><p>Broken Access Control, Injection, XSS.</p>', 1, 80, true, 6, NOW(), NOW()),
(17, 'Penetration Testing', '<h3>Pentesting</h3><p>Techniques et outils : Nmap, Burp Suite.</p>', 2, 90, true, 6, NOW(), NOW()),
(18, 'Défense et Hardening', '<h3>Sécurisation</h3><p>Input validation, WAF, logging.</p>', 3, 75, true, 6, NOW(), NOW());

-- ======================================
-- QUIZ (5 questions par quiz)
-- ======================================

-- QUIZ 1 - Module 1
INSERT IGNORE INTO quizzes (id, title, description, passing_score, is_published, lesson_id, created_at, updated_at) VALUES
(1, 'Quiz : Fondamentaux du ML', 'Testez vos connaissances', 70, true, 1, NOW(), NOW());

-- Questions for Quiz 1
INSERT IGNORE INTO questions (id, question_text, question_number, points, quiz_id, created_at, updated_at) VALUES
(1, 'Quel type d''apprentissage utilise des données étiquetées ?', 1, 1, 1, NOW(), NOW()),
(2, 'Quelle bibliothèque Python pour le ML ?', 2, 1, 1, NOW(), NOW()),
(3, 'Qu''est-ce que le clustering ?', 3, 1, 1, NOW(), NOW()),
(4, 'Quel algorithme pour la classification ?', 4, 1, 1, NOW(), NOW()),
(5, 'Étape la plus critique en ML ?', 5, 1, 1, NOW(), NOW());

INSERT IGNORE INTO question_options (id, option_text, option_letter, is_correct, option_number, question_id) VALUES
(1, 'Supervisé', 'A', true, 1, 1),
(2, 'Non supervisé', 'B', false, 2, 1),
(3, 'Renforcement', 'C', false, 3, 1),
(4, 'Transfer', 'D', false, 4, 1),
(5, 'Scikit-learn', 'A', true, 1, 2),
(6, 'TensorFlow', 'B', false, 2, 2),
(7, 'OpenCV', 'C', false, 3, 2),
(8, 'NLTK', 'D', false, 4, 2),
(9, 'Regrouper des données', 'A', true, 1, 3),
(10, 'Classer des données', 'B', false, 2, 3),
(11, 'Prédire une valeur', 'C', false, 3, 3),
(12, 'Augmenter', 'D', false, 4, 3),
(13, 'Logistic', 'A', true, 1, 4),
(14, 'Linear', 'B', false, 2, 4),
(15, 'K-Means', 'C', false, 3, 4),
(16, 'PCA', 'D', false, 4, 4),
(17, 'Préparation données', 'A', true, 1, 5),
(18, 'Choix du modèle', 'B', false, 2, 5),
(19, 'Évaluation', 'C', false, 3, 5),
(20, 'Déploiement', 'D', false, 4, 5);

-- QUIZ 2-6 (abbreviated for space)
INSERT IGNORE INTO quizzes (id, title, description, passing_score, is_published, lesson_id, created_at, updated_at) VALUES
(2, 'Quiz : Algorithmes', 'Validez algorithmes ML', 70, true, 4, NOW(), NOW()),
(3, 'Quiz : Architecture Spring', 'Spring MVC', 70, true, 7, NOW(), NOW()),
(4, 'Quiz : JPA et JWT', 'Avancé', 70, true, 10, NOW(), NOW()),
(5, 'Quiz : Cryptographie', 'Sécurité', 70, true, 13, NOW(), NOW()),
(6, 'Quiz : OWASP', 'Vulnérabilités', 70, true, 16, NOW(), NOW());

INSERT IGNORE INTO questions (id, question_text, question_number, points, quiz_id, created_at, updated_at) VALUES
(6, 'Formule régression ?', 1, 1, 2, NOW(), NOW()),
(7, 'Curve logistic ?', 2, 1, 2, NOW(), NOW()),
(8, 'K-Means hyperparamètre ?', 3, 1, 2, NOW(), NOW()),
(9, 'Overfitting c''est ?', 4, 1, 2, NOW(), NOW()),
(10, 'Métrique classification ?', 5, 1, 2, NOW(), NOW()),
(11, 'Pattern Spring ?', 1, 1, 3, NOW(), NOW()),
(12, 'Controller rôle ?', 2, 1, 3, NOW(), NOW()),
(13, 'Service c''est ?', 3, 1, 3, NOW(), NOW()),
(14, 'JPA objectif ?', 4, 1, 3, NOW(), NOW()),
(15, 'Route annotation ?', 5, 1, 3, NOW(), NOW()),
(16, '@Query pour quoi ?', 1, 1, 4, NOW(), NOW()),
(17, 'JWT processus ?', 2, 1, 4, NOW(), NOW()),
(18, 'Mockito pour ?', 3, 1, 4, NOW(), NOW()),
(19, 'Test controller ?', 4, 1, 4, NOW(), NOW()),
(20, 'Assertion JUnit ?', 5, 1, 4, NOW(), NOW()),
(21, 'Symétrique vs Asymétrique ?', 1, 1, 5, NOW(), NOW()),
(22, 'AES type ?', 2, 1, 5, NOW(), NOW()),
(23, 'Signature numérique ?', 3, 1, 5, NOW(), NOW()),
(24, 'Certificat X.509 ?', 4, 1, 5, NOW(), NOW()),
(25, 'Clés asymétrique ?', 5, 1, 5, NOW(), NOW()),
(26, 'OWASP #1 ?', 1, 1, 6, NOW(), NOW()),
(27, 'Injection c''est ?', 2, 1, 6, NOW(), NOW()),
(28, 'XSS c''est ?', 3, 1, 6, NOW(), NOW()),
(29, 'Outil Pentesting ?', 4, 1, 6, NOW(), NOW()),
(30, 'SQL Prevention ?', 5, 1, 6, NOW(), NOW());

INSERT IGNORE INTO question_options (id, option_text, option_letter, is_correct, option_number, question_id) VALUES
(21, 'y = β₀ + β₁x', 'A', true, 1, 6),
(22, 'y = e^x', 'B', false, 2, 6),
(23, 'Sigmoid', 'A', true, 1, 7),
(24, 'Droite', 'B', false, 2, 7),
(25, 'k', 'A', true, 1, 8),
(26, 'lr', 'B', false, 2, 8),
(27, 'Bruit', 'A', true, 1, 9),
(28, 'Bon', 'B', false, 2, 9),
(29, 'Accuracy', 'A', true, 1, 10),
(30, 'MSE', 'B', false, 2, 10),
(31, 'MVC', 'A', true, 1, 11),
(32, 'MVT', 'B', false, 2, 11),
(33, 'HTTP', 'A', true, 1, 12),
(34, 'DB', 'B', false, 2, 12),
(35, 'Métier', 'A', true, 1, 13),
(36, 'DB', 'B', false, 2, 13),
(37, 'ORM', 'A', true, 1, 14),
(38, 'API', 'B', false, 2, 14),
(39, '@RequestMapping', 'A', true, 1, 15),
(40, '@Route', 'B', false, 2, 15),
(41, '@Query', 'A', true, 1, 16),
(42, '@Sql', 'B', false, 2, 16),
(43, 'Token flow', 'A', true, 1, 17),
(44, 'Session', 'B', false, 2, 17),
(45, 'Services', 'A', true, 1, 18),
(46, 'Views', 'B', false, 2, 18),
(47, '@WebMvcTest', 'A', true, 1, 19),
(48, '@DataJpaTest', 'B', false, 2, 19),
(49, 'Vérifier', 'A', true, 1, 20),
(50, 'Boucle', 'B', false, 2, 20),
(51, 'Même clé', 'A', true, 1, 21),
(52, 'Pub/privée', 'B', false, 2, 21),
(53, 'Symétrique', 'A', true, 1, 22),
(54, 'Asymétrique', 'B', false, 2, 22),
(55, 'Intégrité', 'A', true, 1, 23),
(56, 'Chiffrement', 'B', false, 2, 23),
(57, 'Clé publique', 'A', true, 1, 24),
(58, 'Algorithme', 'B', false, 2, 24),
(59, 'Deux', 'A', true, 1, 25),
(60, 'Une', 'B', false, 2, 25),
(61, 'Broken Access', 'A', true, 1, 26),
(62, 'XSS', 'B', false, 2, 26),
(63, 'Code malveillant', 'A', true, 1, 27),
(64, 'Voler', 'B', false, 2, 27),
(65, 'HTML/JS', 'A', true, 1, 28),
(66, 'Accès', 'B', false, 2, 28),
(67, 'Burp Suite', 'A', true, 1, 29),
(68, 'VS Code', 'B', false, 2, 29),
(69, 'Paramétrées', 'A', true, 1, 30),
(70, 'Pas validation', 'B', false, 2, 30);

-- ======================================
-- ENROLLMENTS
-- ======================================
INSERT IGNORE INTO enrollments (id, student_id, course_id, enrollment_status, progress_percentage, enrolled_at) VALUES
(1, 4, 1, 'ACTIVE', 33, NOW()),
(2, 4, 2, 'ACTIVE', 50, NOW()),
(3, 5, 1, 'COMPLETED', 100, NOW()),
(4, 5, 3, 'ACTIVE', 66, NOW()),
(5, 6, 2, 'ACTIVE', 25, NOW()),
(6, 6, 3, 'ACTIVE', 0, NOW());

-- ======================================
-- LESSON PROGRESS
-- ======================================
INSERT IGNORE INTO lesson_progress (id, student_id, lesson_id, is_completed, progress_percentage, completed_at) VALUES
(1, 4, 1, 1, 100, NOW()),
(2, 4, 2, 1, 100, NOW()),
(3, 4, 3, 0, 50, NULL),
(4, 5, 1, 1, 100, NOW()),
(5, 5, 2, 1, 100, NOW()),
(6, 5, 3, 1, 100, NOW()),
(7, 5, 4, 1, 100, NOW()),
(8, 5, 5, 1, 100, NOW()),
(9, 5, 6, 1, 100, NOW()),
(10, 6, 7, 1, 100, NOW()),
(11, 6, 8, 0, 50, NULL);

-- ======================================
-- QUIZ RESULTS
-- ======================================
INSERT IGNORE INTO quiz_results (id, student_id, quiz_id, score, total_points, percentage_score, is_passed, attempt_number, completed_at) VALUES
(1, 4, 1, 4, 5, 80.00, 1, 1, NOW()),
(2, 5, 1, 5, 5, 100.00, 1, 1, NOW()),
(3, 5, 2, 4, 5, 80.00, 1, 1, NOW()),
(4, 5, 3, 5, 5, 100.00, 1, 1, NOW()),
(5, 6, 3, 3, 5, 60.00, 0, 1, NOW()),
(6, 6, 4, 4, 5, 80.00, 1, 1, NOW());
