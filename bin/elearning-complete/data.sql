-- ======================================
-- EduFST — Données de test
-- ======================================

-- Users (password = BCrypt of "password123")
INSERT IGNORE INTO users (id, first_name, last_name, email, password, role, is_active, created_at, updated_at) VALUES
(1, 'Admin', 'FST', 'admin@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'ADMIN', true, NOW(), NOW()),
(2, 'Ahmed', 'Ben Salah', 'instructor@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'INSTRUCTOR', true, NOW(), NOW()),
(3, 'Sarra', 'Mansour', 'instructor2@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'INSTRUCTOR', true, NOW(), NOW()),
(4, 'Mohamed', 'Trabelsi', 'student@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'STUDENT', true, NOW(), NOW()),
(5, 'Fatma', 'Chaari', 'student2@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'STUDENT', true, NOW(), NOW()),
(6, 'Omar', 'Khlifi', 'student3@fst.tn', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh', 'STUDENT', true, NOW(), NOW());

-- Courses
INSERT IGNORE INTO courses (id, title, description, course_code, category, level, duration_hours, price, instructor_id, is_published, created_at, updated_at) VALUES
(1, 'Introduction au Machine Learning', 'Découvrez les fondamentaux du Machine Learning : algorithmes supervisés, non supervisés et par renforcement. Apprenez à construire vos premiers modèles avec Python et scikit-learn.', 'ML-101', 'IA', 'BEGINNER', 40, 0.0, 2, true, NOW(), NOW()),
(2, 'Développement Web avec Spring Boot', 'Maîtrisez le développement backend moderne avec Spring Boot 3, Spring MVC, Spring Data JPA et Spring Security. Créez des APIs REST robustes et sécurisées.', 'SPRING-201', 'Informatique', 'INTERMEDIATE', 60, 150.0, 2, true, NOW(), NOW()),
(3, 'Sécurité des Systèmes Informatiques', 'Explorez les menaces actuelles et les techniques de défense : cryptographie, gestion des vulnérabilités, tests de pénétration et bonnes pratiques de sécurité.', 'SEC-301', 'Sécurité', 'ADVANCED', 50, 200.0, 3, true, NOW(), NOW()),
(4, 'Réseaux et Protocoles TCP/IP', 'Comprenez en profondeur l''architecture réseau, les protocoles TCP/IP, le routage, les VLANs et la configuration des équipements réseau Cisco.', 'NET-101', 'Réseaux', 'BEGINNER', 35, 0.0, 3, true, NOW(), NOW()),
(5, 'Base de Données Avancée avec MySQL', 'Approfondissez MySQL 8 : optimisation des requêtes, indexation avancée, transactions, réplication et haute disponibilité pour des applications critiques.', 'DB-201', 'Base de données', 'INTERMEDIATE', 45, 100.0, 2, true, NOW(), NOW());

-- Lessons for Course 1 (ML)
INSERT IGNORE INTO lessons (id, title, content, lesson_number, duration_minutes, course_id, created_at, updated_at) VALUES
(1, 'Introduction au Machine Learning', '<h3>Qu''est-ce que le Machine Learning ?</h3><p>Le Machine Learning (apprentissage automatique) est une branche de l''intelligence artificielle qui permet aux ordinateurs d''apprendre à partir de données sans être explicitement programmés.</p><h4>Les trois types principaux :</h4><ul><li><strong>Apprentissage supervisé</strong> : L''algorithme apprend à partir de données étiquetées</li><li><strong>Apprentissage non supervisé</strong> : L''algorithme découvre des patterns dans des données non étiquetées</li><li><strong>Apprentissage par renforcement</strong> : L''agent apprend par essai-erreur avec des récompenses</li></ul><p>Le ML est utilisé dans de nombreux domaines : reconnaissance d''images, traitement du langage naturel, recommandations, etc.</p>', 1, 45, 1, NOW(), NOW()),
(2, 'Environnement Python pour le ML', '<h3>Installation et configuration</h3><p>Pour commencer avec le Machine Learning en Python, vous aurez besoin des bibliothèques suivantes :</p><pre><code>pip install numpy pandas scikit-learn matplotlib jupyter</code></pre><h4>Les bibliothèques essentielles :</h4><ul><li><strong>NumPy</strong> : Calcul numérique et tableaux multidimensionnels</li><li><strong>Pandas</strong> : Manipulation et analyse de données</li><li><strong>Scikit-learn</strong> : Algorithmes ML prêts à l''emploi</li><li><strong>Matplotlib</strong> : Visualisation des données</li></ul>', 2, 60, 1, NOW(), NOW()),
(3, 'Régression Linéaire', '<h3>La Régression Linéaire</h3><p>La régression linéaire est l''un des algorithmes ML les plus simples et les plus utilisés. Elle modélise la relation entre une variable dépendante et une ou plusieurs variables indépendantes.</p><h4>Formule :</h4><p>y = β₀ + β₁x₁ + β₂x₂ + ... + ε</p><pre><code>from sklearn.linear_model import LinearRegression\nmodel = LinearRegression()\nmodel.fit(X_train, y_train)\npredictions = model.predict(X_test)</code></pre>', 3, 90, 1, NOW(), NOW()),

-- Lessons for Course 2 (Spring Boot)
(4, 'Architecture Spring Boot', '<h3>Spring Boot 3 Architecture</h3><p>Spring Boot simplifie le développement d''applications Java en fournissant une configuration automatique et une structure de projet opinionnée.</p><h4>Couches principales :</h4><ul><li><strong>Controller</strong> : Gère les requêtes HTTP</li><li><strong>Service</strong> : Contient la logique métier</li><li><strong>Repository</strong> : Accès aux données</li><li><strong>Entity</strong> : Modèle de données JPA</li></ul>', 1, 60, 2, NOW(), NOW()),
(5, 'Spring Data JPA', '<h3>Spring Data JPA</h3><p>Spring Data JPA simplifie l''interaction avec les bases de données relationnelles en utilisant JPA (Java Persistence API).</p><pre><code>@Repository\npublic interface CourseRepository extends JpaRepository&lt;Course, Long&gt; {\n    List&lt;Course&gt; findByCategory(String category);\n    \n    @Query("SELECT c FROM Course c WHERE c.level = :level")\n    List&lt;Course&gt; findByLevel(@Param("level") String level);\n}</code></pre>', 2, 75, 2, NOW(), NOW()),
(6, 'Spring Security et JWT', '<h3>Sécurisation avec JWT</h3><p>JSON Web Tokens (JWT) permettent une authentification stateless pour les APIs REST.</p><p>Flux d''authentification :</p><ol><li>L''utilisateur envoie ses credentials</li><li>Le serveur valide et génère un JWT</li><li>Le client stocke le JWT</li><li>Chaque requête inclut le JWT dans le header Authorization</li></ol><pre><code>Authorization: Bearer eyJhbGciOiJIUzI1NiJ9...</code></pre>', 3, 90, 2, NOW(), NOW()),

-- Lessons for Course 3 (Sécurité)
(7, 'Fondamentaux de la Cryptographie', '<h3>Cryptographie moderne</h3><p>La cryptographie est la science de la protection de l''information par le chiffrement.</p><h4>Types de chiffrement :</h4><ul><li><strong>Symétrique</strong> : AES, DES — même clé pour chiffrer/déchiffrer</li><li><strong>Asymétrique</strong> : RSA, ECC — paire clé publique/privée</li><li><strong>Hachage</strong> : SHA-256, bcrypt — fonction à sens unique</li></ul>', 1, 60, 3, NOW(), NOW()),
(8, 'Gestion des Vulnérabilités', '<h3>OWASP Top 10</h3><p>OWASP (Open Web Application Security Project) publie les 10 risques de sécurité les plus critiques :</p><ol><li>Contrôle d''accès défaillant</li><li>Défaillances cryptographiques</li><li>Injection (SQL, NoSQL, OS)</li><li>Conception non sécurisée</li><li>Mauvaise configuration de sécurité</li></ol>', 2, 75, 3, NOW(), NOW()),
(9, 'Tests de Pénétration', '<h3>Penetration Testing</h3><p>Un test de pénétration simule une attaque pour identifier les vulnérabilités avant les attaquants.</p><h4>Phases :</h4><ol><li>Reconnaissance</li><li>Scan et énumération</li><li>Exploitation</li><li>Post-exploitation</li><li>Rapport</li></ol><p>Outils : Nmap, Metasploit, Burp Suite, Wireshark</p>', 3, 90, 3, NOW(), NOW());

-- Enrollments
INSERT IGNORE INTO enrollments (id, student_id, course_id, enrollment_status, progress_percentage, enrolled_at) VALUES
(1, 4, 1, 'ACTIVE', 66, NOW()),
(2, 4, 2, 'ACTIVE', 33, NOW()),
(3, 5, 1, 'COMPLETED', 100, NOW()),
(4, 5, 3, 'ACTIVE', 50, NOW()),
(5, 6, 2, 'ACTIVE', 0, NOW()),
(6, 6, 4, 'ACTIVE', 33, NOW());

-- Lesson Progress
INSERT IGNORE INTO lesson_progress (id, student_id, lesson_id, is_completed, progress_percentage, completed_at) VALUES
(1, 4, 1, 1, 100, NOW()),
(2, 4, 2, 1, 100, NOW()),
(3, 5, 1, 1, 100, NOW()),
(4, 5, 2, 1, 100, NOW()),
(5, 5, 3, 1, 100, NOW()),
(6, 5, 4, 1, 100, NOW()),
(7, 5, 5, 1, 100, NOW()),
(8, 5, 6, 1, 100, NOW()),
(9, 6, 4, 1, 100, NOW());
