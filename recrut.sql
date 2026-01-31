-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : ven. 05 sep. 2025 à 06:57
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `recrut`
--
CREATE DATABASE IF NOT EXISTS `recrut` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `recrut`;

-- --------------------------------------------------------

--
-- Structure de la table `application_post`
--

CREATE TABLE `application_post` (
  `id_application` int(11) NOT NULL,
  `status` enum('new','interview','finished','canceled by hr','canceled by user','proposed','accepted','refused') DEFAULT 'new',
  `ai_score` decimal(4,2) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `user_id` int(11) NOT NULL,
  `JobOffer_id` int(11) NOT NULL,
  `cv_url` varchar(500) DEFAULT NULL,
  `Interview_date` datetime DEFAULT NULL,
  `meeting_link` varchar(10) DEFAULT NULL,
  `note` varchar(100) DEFAULT NULL,
  `activer` enum('active','inactive') DEFAULT 'inactive',
  `ai_evaluation` varchar(3000) DEFAULT NULL,
  `proposed_times` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`proposed_times`))
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `application_post`
--

INSERT INTO `application_post` (`id_application`, `status`, `ai_score`, `created_at`, `updated_at`, `user_id`, `JobOffer_id`, `cv_url`, `Interview_date`, `meeting_link`, `note`, `activer`, `ai_evaluation`, `proposed_times`) VALUES
(13, 'new', 95.00, '2025-05-12 19:04:31', '2025-05-13 10:50:59', 23, 32, 'https://www.dropbox.com/scl/fi/9rw5ud9kvgxgqwsshy1wb/1747069467946-CV-Gabriel-Brun-d-veloppeur-React.pdf?rlkey=8s7h4v1ixk1osxvon6sk2s3go&dl=0', NULL, NULL, '', '', '1. Titre : Skills (Poids : 50)\n   - Note : 45/50\n   - Explication : Le candidat possède une solide expérience dans le développement JS et dispose de compétences avancées en React, TypeScript, Cypress, Jest & Testing Library, Node & Express. Cependant, ses compétences en MongoDB, MySQL/PostgreSQL pourraient être renforcées. Il a également travaillé sur des projets personnels et professionnels diversifiés, démontrant ainsi sa polyvalence. Sa maîtrise des outils frontend et backend est solide, lui permettant d\'être opérationnel dans un large éventail de projets.\n\n2. Titre : Experience (Poids : 50)\n   - Note : 50/50\n   - Explication : Le candidat dispose de plus d\'un an d\'expérience confirmée dans le domaine du développement web, avec des missions variées en tant que développeur freelance et en entreprise. Ses projets incluent des applications variées en React, Node, Express, et des collaborations avec diverses équipes. Les expériences mentionnées dans le CV montrent sa capacité à s\'adapter à des environnements techniques différents et à livrer des solutions conformes aux attentes des clients.\n\n3. Score total : 95/100\n4. Justification finale : Le candidat a une solide expérience dans le domaine du développement web, avec des compétences approfondies en technologies frontend et backend. Sa diversité de projets et son expérience en tant que freelance et en entreprise démontrent sa capacité à s\'impliquer dans des projets variés et à livrer des solutions de qualité. Il serait un atout précieux pour des projets demandant une expertise JS / TS avancée.', '[{\"notes\": \"try\", \"datetime\": \"2025-05-14T10:50:00.000Z\"}, {\"notes\": \"try\", \"datetime\": \"2025-05-15T10:50:00.000Z\"}, {\"notes\": \"try\", \"datetime\": \"2025-05-16T10:50:00.000Z\"}]'),
(14, 'new', 85.00, '2025-05-12 19:04:44', '2025-05-12 19:04:44', 23, 61, 'https://www.dropbox.com/scl/fi/vslfomxakjhg5eok3vkrn/1747069481733-CV-Gabriel-Brun-d-veloppeur-React.pdf?rlkey=lwfs1ekbgsoz917n8j5ah0z8k&dl=0', NULL, NULL, NULL, '', '1. Titre : Skills (Poids : 50)\n   - Note : 40/50\n   - Explication : Le candidat possède un large éventail de compétences dans le domaine du développement web, avec une expertise affirmée dans les technologies frontend et backend telles que React, TypeScript, Cypress, Jest, Node, Express, MongoDB, MySQL, et PostgreSQL. Les compétences en CSS et HTML sont également solides. Cependant, bien que le candidat ait une bonne maîtrise des outils backend, il n\'est pas aussi détaillé dans ce domaine par rapport aux compétences frontend, ce qui justifie une note légèrement inférieure.\n\n2. Titre : Experience (Poids : 50)\n   - Note : 45/50\n   - Explication : Le candidat dispose d\'une expérience significative en développement, justifiant une note élevée. Ses expériences passées en tant que développeur dans divers projets et entreprises mettent en avant ses compétences techniques et son adaptation à des environnements variés. De plus, le fait d\'avoir travaillé sur des projets variés lui a permis d\'acquérir une expertise solide en codage, en maintenance et en résolution de problèmes dans le domaine du développement web.\n\n3. Score total : 85/100\n4. Justification finale : Le candidat présente un CV solide démontrant un engagement et des compétences évidentes dans le développement web. Ses expériences antérieures et sa maîtrise d\'un large éventail de technologies font de lui un candidat compétent et qualifié pour des rôles de développement web frontend. Cependant, il pourrait encore améliorer sa compétence dans les outils backend pour être plus complet dans ce domaine.', NULL),
(15, 'new', 75.00, '2025-05-12 19:05:07', '2025-05-12 19:05:07', 23, 64, 'https://www.dropbox.com/scl/fi/faizp1zdmby7ct2sn1dlr/1747069504793-Nesrine-AYADI-CV.pdf?rlkey=eyhvjja4xo46qemipdg9tqu2v&dl=0', NULL, NULL, NULL, '', '1. Titre : Skills (Poids : 50)\n   - Note : 35/50\n   - Explication : En tant que développeur web, le candidat mentionne une variété de compétences techniques telles que HTML, CSS, JavaScript, React JS, Node JS, MongoDB, et l\'utilisation d\'outils comme Photoshop et GitHub. Cependant, il manque des détails spécifiques sur ses compétences backend, ce qui est crucial pour le poste. Bien qu\'il ait une solide base de compétences en développement web, l\'absence de détails sur ses compétences spécifiques en backend entraîne une note légèrement inférieure.\n\n2. Titre : Experience (Poids : 50)\n   - Note : 40/50\n   - Explication : Le candidat présente une expérience variée en tant qu\'intégratrice web et développeuse front-end dans différentes entreprises. Son parcours professionnel montre une progression dans ses responsabilités et ses compétences au fil des années, ce qui est positif. Cependant, il n\'a qu\'un peu plus d\'un an d\'expérience dans le domaine, ce qui peut être considéré comme relativement limité pour certains postes exigeant une expérience plus substantielle. Malgré cela, il a accumulé une expérience pratique dans des domaines clés du développement web.\n\n3. Score total : 75/100\n4. Justification finale : Le candidat possède des compétences solides en développement web, avec une expérience pratique dans différentes entreprises. Cependant, il pourrait renforcer sa note en détaillant davantage ses compétences en backend et en élargissant son expérience professionnelle pour certains postes clés.', NULL),
(16, 'refused', 70.00, '2025-05-12 19:05:24', '2025-05-15 09:15:01', 23, 32, 'https://www.dropbox.com/scl/fi/rsre6pebxy11jpk8797rl/1747069520775-Nesrine-AYADI-CV.pdf?rlkey=m7km1jpa7b4bvzzrgeywumcce&dl=0', NULL, NULL, NULL, '', '1. Titre : Skills (Poids : 50)\n   - Note : 40/50\n   - Explication : Le CV du candidat montre une gamme de compétences en développement web telles que HTML, CSS, JavaScript, React JS, Node JS, et MongoDB, entre autres. Ces compétences couvrent un large éventail de technologies front-end et back-end. Cependant, il manque des détails spécifiques sur l\'utilisation des outils backend et sur des projets réels impliquant ces compétences, ce qui aurait renforcé sa crédibilité dans ce domaine.\n\n2. Titre : Experience (Poids : 50)\n   - Note : 30/50\n   - Explication : Le candidat a accumulé de l\'expérience dans le domaine du développement web à travers divers postes. Cependant, il n\'est mentionné qu\'une année d\'expérience, ce qui peut être considéré relativement limité pour un poste nécessitant un bon niveau d\'expertise. De plus, il manque des détails sur des projets spécifiques réalisés pendant cette période, ce qui aurait pu démontrer sa capacité à appliquer ses compétences de manière pratique.\n\nScore total : 70/100\nJustification finale : Le candidat possède un solide ensemble de compétences en développement web, mais son manque d\'expérience détaillée et approfondie ainsi que de projets concrets pourraient limiter sa compétitivité par rapport à d\'autres candidats ayant une expérience plus substantielle et documentée.', '[{\"notes\": \"thanks\", \"datetime\": \"2025-05-15T09:12:00.000Z\"}, {\"notes\": \"thanks\", \"datetime\": \"2025-05-16T09:12:00.000Z\"}]'),
(17, 'new', 50.00, '2025-05-19 14:40:34', '2025-05-19 14:40:34', 23, 32, 'https://www.dropbox.com/scl/fi/fmuw10g7s2fu0l22tk4n5/1747658431457-bassem_saidi_CV-16.pdf?rlkey=q6ejy4et26bixxzvwpzk58pqn&dl=0', NULL, NULL, NULL, '', '1. Skills (Poids : 50)\n   - Note : 30/50\n   - Explication : Le CV ne fournit malheureusement pas de détails sur les compétences techniques du candidat en backend tools. Bien que le candidat mentionne ses compétences dans la section \"Skills\", l\'absence de spécificités sur les outils back-end utilisés rend l\'évaluation difficile. Pour une note plus élevée, le candidat aurait dû détailler ses compétences spécifiques en backend tools pour démontrer sa pertinence pour le poste.\n\n2. Experience (Poids : 50)\n   - Note : 20/50\n   - Explication : Le CV ne mentionne pas explicitement l\'expérience de travail du candidat dans le domaine. Il est indiqué qu\'il a de l\'expérience, mais le manque de détails, tels que le nombre d\'années exactes, les postes occupés et les responsabilités assumées, rend difficile l\'évaluation précise de cette expérience. Pour atteindre une note plus élevée, le candidat aurait dû fournir des informations spécifiques sur son expérience pertinente pour le poste.\n\nScore total : 50/100\nJustification finale : Le candidat obtient une note relativement faible car le CV ne fournit pas suffisamment d\'informations détaillées sur ses compétences techniques en backend tools ni sur son expérience spécifique dans le domaine. Des détails supplémentaires sur ses compétences et son expérience auraient renforcé sa candidature.', NULL),
(18, 'new', 0.00, '2025-05-19 14:45:01', '2025-05-19 14:45:01', 23, 32, 'https://www.dropbox.com/scl/fi/7tfzk05mz319ok6cuc33l/1747658698226-bassem_saidi_CV-16.pdf?rlkey=0zq01m5nshztp3kcwiw62iy1w&dl=0', NULL, NULL, NULL, '', '1.  Titre : Skills (Poids : 50)\n    -   Note : 0/50\n    -   Explication : Le CV ne contient aucune information sur les compétences du candidat, en particulier en ce qui concerne les outils backend. Il n\'y a pas de détails ou de mention des compétences techniques pertinentes.\n\n2.  Titre : Experience (Poids : 50)\n    -   Note : 0/50\n    -   Explication : Le CV ne mentionne aucune expérience professionnelle pertinente. Il n\'y a pas de détails sur une quelconque année d\'expérience dans le domaine mentionné.\n\nScore total : 0/100\n\nJustification finale : Le candidat a reçu un score total de 0/100 car le CV est très incomplet et ne fournit aucune information pertinente en ce qui concerne les compétences techniques (backend tools) ou l\'expérience professionnelle dans le domaine. Il est fortement recommandé au candidat de fournir des détails concrets sur ses compétences et son expérience pour améliorer ses chances de réussite dans sa recherche d\'emploi.', NULL),
(19, 'new', 95.00, '2025-05-19 14:46:14', '2025-05-19 14:46:14', 23, 32, 'https://www.dropbox.com/scl/fi/4yy6nqctotb8yzr16250c/1747658770920-CV-Gabriel-Brun-d-veloppeur-React.pdf?rlkey=qnbkqq31r2gw32dzqqci2ioz0&dl=0', NULL, NULL, NULL, '', '1. Skills (Poids : 50)\n-   Note : 45/50\n-   Explication : Le candidat a une solide maîtrise des technologies backend, telles que Node & Express, MongoDB, MySQL / PostgreSQL, et d\'autres outils pertinents comme Cypress. Cependant, malgré des compétences avancées en JavaScript, React et TypeScript, certaines compétences pourraient être améliorées, notamment dans les domaines des tests unitaires (Jest & Testing Library) et de la gestion de l\'État (Redux). De plus, des compétences complémentaires comme la gestion de projet et le travail en équipe sont mentionnées, ce qui souligne une certaine polyvalence.\n\n2. Experience (Poids : 50)\n-   Note : 50/50\n-   Explication : Le candidat possède plus d\'un an d\'expérience dans le domaine du développement, avec des projets variés incluant des missions en entreprise, des réalisations personnelles et des contributions à des applications commerciales significatives. Ces expériences couvrent divers aspects du développement, de la création d\'API REST à la maintenance d\'applications en production.\n\nScore total : 95/100\nJustification finale : Le candidat a une solide base de compétences en backend et une expérience significative dans le domaine du développement, ce qui en fait un candidat qualifié pour des postes exigeant des compétences techniques avancées et une expérience pratique. Cependant, des améliorations pourraient être apportées dans certains domaines spécifiques des compétences techniques.', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `company`
--

CREATE TABLE `company` (
  `id_company` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `logo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `company`
--

INSERT INTO `company` (`id_company`, `name`, `description`, `location`, `created_at`, `updated_at`, `logo`) VALUES
(51, 'labsoft', 'entreprise', 'tunis', '2025-08-26 18:41:50', '0000-00-00 00:00:00', ''),
(52, '2M-Advisory', 'entreprise', 'tunis', '2025-08-29 19:04:04', '0000-00-00 00:00:00', 'ac138b9ad4f5cf5285ba2ea9404a15cf');

-- --------------------------------------------------------

--
-- Structure de la table `education`
--

CREATE TABLE `education` (
  `id_education` int(11) NOT NULL,
  `degree` varchar(40) NOT NULL,
  `institution` varchar(50) NOT NULL,
  `id_profil` int(11) NOT NULL,
  `field_of_study` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `education`
--

INSERT INTO `education` (`id_education`, `degree`, `institution`, `id_profil`, `field_of_study`, `start_date`, `end_date`) VALUES
(3, 'mention trés bien', 'isetbz', 9, 'developpent web', '2025-04-26', '2025-11-28');

-- --------------------------------------------------------

--
-- Structure de la table `experiences`
--

CREATE TABLE `experiences` (
  `id_experience` int(11) NOT NULL,
  `company` varchar(50) NOT NULL,
  `title` varchar(30) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `description` varchar(300) NOT NULL,
  `id_profil` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `experiences`
--

INSERT INTO `experiences` (`id_experience`, `company`, `title`, `start_date`, `end_date`, `description`, `id_profil`) VALUES
(2, 'labsoft', 'chef du projet', '2019-04-30', '2025-04-30', 'frontend developper', 9);

-- --------------------------------------------------------

--
-- Structure de la table `interview`
--

CREATE TABLE `interview` (
  `id` int(11) NOT NULL,
  `id_JobOffer` int(11) NOT NULL,
  `id_hr` int(11) DEFAULT NULL,
  `id_user` int(11) NOT NULL,
  `Interview_date` datetime NOT NULL,
  `meeting_link` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `note` varchar(300) DEFAULT NULL,
  `id_application` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Structure de la table `joboffer`
--

CREATE TABLE `joboffer` (
  `id_JobOffer` int(11) NOT NULL,
  `title` varchar(45) NOT NULL,
  `description` longtext NOT NULL,
  `contract_type` varchar(45) DEFAULT NULL,
  `experience` longtext DEFAULT NULL,
  `responsibilities` longtext DEFAULT NULL,
  `benefits` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`benefits`)),
  `pipeline` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`pipeline`)),
  `status` enum('activer','annuler','terminer') DEFAULT 'activer',
  `evaluation_criteria` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`evaluation_criteria`)),
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `user_id` int(11) NOT NULL,
  `image` varchar(500) DEFAULT NULL,
  `localisation` varchar(100) DEFAULT NULL,
  `company_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `joboffer`
--

INSERT INTO `joboffer` (`id_JobOffer`, `title`, `description`, `contract_type`, `experience`, `responsibilities`, `benefits`, `pipeline`, `status`, `evaluation_criteria`, `created_at`, `updated_at`, `user_id`, `image`, `localisation`, `company_id`) VALUES
(32, 'backend developer', 'We are seeking a talented and experienced Backend Developer to join our growing development team. You will be responsible for designing, implementing, and maintaining robust server-side logic, APIs, and database architectures. The ideal candidate is proficient in modern backend technologies and has a passion for clean, efficient code and scalable systems.\r\n\r\nAs a Backend Developer, you will collaborate closely with frontend developers, DevOps engineers, and product managers to build reliable and secure applications that power our core services.', 'CDD', 'Intermédiaire (2-5 ans)', '[\"Develop ML models\", \"Clean and analyze data\", \"Deploy solutions\"]', '\"[\\\"Rémunération compétitive et primes de performance.\\\",\\\"Formation continue et développement professionnel.\\\",\\\"Accès à des outils de pointe pour optimiser la productivité.\\\"]\"', '\"[]\"', 'activer', '\"[{\\\"titre\\\":\\\"Skills\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"backend tools\\\"},{\\\"titre\\\":\\\"Experience\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"+1 ans experence au domaine\\\"}]\"', '2025-05-12 17:58:51', '2025-05-12 17:58:51', 22, 'https://res.cloudinary.com/df9mm4xlq/image/upload/v1747065528/offers/offer_1747065528626.jpg', 'Tunis, Gouvernorat Tunis, Tunisie', NULL),
(60, 'Data Scientist', 'Join our AI team to build cutting-edge machine learning models', 'CDI', '3+ years', '[\"Develop ML models\", \"Clean and analyze data\", \"Deploy solutions\"]', '\"[\\\"Rémunération compétitive et primes de performance.\\\",\\\"Formation continue et développement professionnel.\\\",\\\"Accès à des outils de pointe pour optimiser la productivité.\\\"]\"', '\"[]\"', 'activer', '\"[{\\\"titre\\\":\\\"Skills\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"backend tools\\\"},{\\\"titre\\\":\\\"Experience\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"+1 ans experence au domaine\\\"}]\"', '2025-05-12 16:20:49', '2025-05-12 16:20:49', 22, 'https://res.cloudinary.com/df9mm4xlq/image/upload/v1746882467/offers/meet_1746882465429.png', 'Paris, France', NULL),
(61, 'Frontend Developer', 'We need a React expert to build beautiful user interfaces', 'CDI', '2-4 ans', '[\"Développer des interfaces utilisateur réactives avec React\", \"Optimiser les performances frontend\", \"Collaborer avec les designers UX/UI\"]', '\"[\\\"Rémunération compétitive et primes de performance.\\\",\\\"Formation continue et développement professionnel.\\\",\\\"Accès à des outils de pointe pour optimiser la productivité.\\\"]\"', '\"[]\"', 'activer', '\"[{\\\"titre\\\":\\\"Skills\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"backend tools\\\"},{\\\"titre\\\":\\\"Experience\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"+1 ans experence au domaine\\\"}]\"', '2025-05-12 16:24:45', '2025-05-12 16:24:45', 22, 'https://res.cloudinary.com/df9mm4xlq/image/upload/v1746780810/offers/offer_1746780810183.jpg', 'Lyon, France', NULL),
(62, 'DevOps Engineer', 'Cloud infrastructure specialist needed for scaling our platform', 'CDI', '3-5 ans', '[\"Gérer l\'infrastructure AWS/GCP\", \"Automatiser les déploiements CI/CD\", \"Surveiller les performances systèmes\"]', '\"[\\\"Rémunération compétitive et primes de performance.\\\",\\\"Formation continue et développement professionnel.\\\",\\\"Accès à des outils de pointe pour optimiser la productivité.\\\"]\"', '\"[]\"', 'activer', '\"[{\\\"titre\\\":\\\"Skills\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"backend tools\\\"},{\\\"titre\\\":\\\"Experience\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"+1 ans experence au domaine\\\"}]\"', '2025-05-12 16:24:45', '2025-05-12 16:24:45', 22, 'https://res.cloudinary.com/df9mm4xlq/image/upload/v1746882467/offers/meet_1746882465429.png', 'Remote', NULL),
(63, 'Data Analyst', 'Turn data into insights for our product team', 'CDD', '1-3 ans', '[\"Analyser les données utilisateurs\", \"Créer des dashboards Tableau\", \"Automatiser des rapports SQL\"]', '\"[\\\"Rémunération compétitive et primes de performance.\\\",\\\"Formation continue et développement professionnel.\\\",\\\"Accès à des outils de pointe pour optimiser la productivité.\\\"]\"', '\"[]\"', 'activer', '\"[{\\\"titre\\\":\\\"Skills\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"backend tools\\\"},{\\\"titre\\\":\\\"Experience\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"+1 ans experence au domaine\\\"}]\"', '2025-05-12 16:24:45', '2025-05-12 16:24:45', 22, 'https://res.cloudinary.com/df9mm4xlq/image/upload/v1746780810/offers/offer_1746780810183.jpg', 'Paris, France', NULL),
(64, 'Mobile Team Lead', 'Lead our iOS/Android development team', 'CDI', '5+ ans', '[\"Manager une équipe de 5 devs mobiles\", \"Définir l\'architecture technique\", \"Garantir la qualité des livrables\"]', '\"[\\\"Rémunération compétitive et primes de performance.\\\",\\\"Formation continue et développement professionnel.\\\",\\\"Accès à des outils de pointe pour optimiser la productivité.\\\"]\"', '\"[]\"', 'activer', '\"[{\\\"titre\\\":\\\"Skills\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"backend tools\\\"},{\\\"titre\\\":\\\"Experience\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"+1 ans experence au domaine\\\"}]\"', '2025-05-12 16:24:45', '2025-05-12 16:24:45', 5, 'https://res.cloudinary.com/df9mm4xlq/image/upload/v1746780810/offers/offer_1746780810183.jpg', 'Bordeaux, France', NULL),
(65, 'QA Automation Engineer', 'Build our testing infrastructure from scratch', 'CDI', '2-4 ans', '[\"Mettre en place des tests automatisés\", \"Définir la stratégie de test\", \"Superviser les tests manuels\"]', '\"[\\\"Rémunération compétitive et primes de performance.\\\",\\\"Formation continue et développement professionnel.\\\",\\\"Accès à des outils de pointe pour optimiser la productivité.\\\"]\"', '\"[]\"', 'terminer', '\"[{\\\"titre\\\":\\\"Skills\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"backend tools\\\"},{\\\"titre\\\":\\\"Experience\\\",\\\"score\\\":\\\"50\\\",\\\"details\\\":\\\"+1 ans experence au domaine\\\"}]\"', '2025-05-12 16:24:45', '2025-05-12 16:24:45', 22, 'https://res.cloudinary.com/df9mm4xlq/image/upload/v1746780810/offers/offer_1746780810183.jpg', 'Toulouse, France', NULL),
(66, 'touskiyé', 'eeeeeeeeeeeeeeeeeeeeeeeee', 'CDD', 'Débutant (0-2 ans)', '\"[\\\"test1 \\\",\\\"test2\\\",\\\"test3\\\"]\"', '\"[\\\"test1\\\",\\\"test2\\\"]\"', '\"[]\"', 'annuler', '\"[{\\\"titre\\\":\\\"Skills\\\",\\\"score\\\":\\\"100\\\",\\\"details\\\":\\\"\\\"},{\\\"titre\\\":\\\"Experience\\\",\\\"score\\\":0,\\\"details\\\":\\\"\\\"},{\\\"titre\\\":\\\"Education\\\",\\\"score\\\":0,\\\"details\\\":\\\"\\\"}]\"', '2025-05-15 15:31:50', '2025-05-15 15:31:50', 22, 'https://res.cloudinary.com/df9mm4xlq/image/upload/v1747315908/offers/offer_1747315908869.jpg', 'Aéroport international de Tunis–Carthage,  Impasse du Lac Windermere,  Tunisie', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `languages`
--

CREATE TABLE `languages` (
  `id_language` int(11) NOT NULL,
  `name` varchar(40) NOT NULL,
  `proficiency` varchar(20) NOT NULL,
  `id_profil` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `languages`
--

INSERT INTO `languages` (`id_language`, `name`, `proficiency`, `id_profil`) VALUES
(1, 'francais', 'Intermediate', 9);

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

CREATE TABLE `notifications` (
  `id_notification` int(11) NOT NULL,
  `title` varchar(50) NOT NULL,
  `description` varchar(500) NOT NULL,
  `id_sender` int(11) NOT NULL,
  `id_receiver` int(11) NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `notifications`
--

INSERT INTO `notifications` (`id_notification`, `title`, `description`, `id_sender`, `id_receiver`, `status`, `created_at`) VALUES
(1, 'New Application Received', 'A new application has been submitted for your job post: test', 11, 22, '', '2025-05-10 14:10:45'),
(2, 'New Application Received', 'A new application has been submitted for your job post: test', 11, 22, '', '2025-05-10 14:44:44'),
(3, 'New Application Received', 'A new application has been submitted for your job post: test', 11, 22, '', '2025-05-10 14:45:11'),
(4, 'New Application Received', 'A new application has been submitted for your job post: test', 23, 22, '', '2025-05-10 14:47:49'),
(5, 'Interview Time Selected', 'Candidate has selected an interview time for meeting xBf8JHAg', 23, 22, '', '2025-05-10 14:49:31'),
(6, 'Interview Time Selected', 'Candidate has selected an interview time for meeting xBf8JHAg', 23, 22, '', '2025-05-10 14:57:31'),
(7, 'New Application Received', 'A new application has been submitted for your job post: test', 23, 22, '', '2025-05-10 15:02:25'),
(8, 'Interview Time Selected', 'Candidate has selected an interview time for meeting dtZPvjvR', 23, 22, '', '2025-05-10 15:03:22'),
(9, 'New Application Received', 'A new application has been submitted for your job post: test', 23, 22, '', '2025-05-12 15:14:10'),
(10, 'New Application Received', 'A new application has been submitted for your job post: backend developer', 23, 22, '', '2025-05-12 17:04:30'),
(11, 'New Application Received', 'A new application has been submitted for your job post: Frontend Developer', 23, 22, '', '2025-05-12 17:04:44'),
(12, 'New Application Received', 'A new application has been submitted for your job post: Mobile Team Lead', 23, 22, '', '2025-05-12 17:05:07'),
(13, 'New Application Received', 'A new application has been submitted for your job post: backend developer', 23, 22, '', '2025-05-12 17:05:22'),
(14, 'Interview Time Selected', 'Candidate has selected an interview time for meeting j58VlasU', 23, 22, '', '2025-05-13 10:50:59'),
(15, 'Interview Time Selected', 'Candidate has selected an interview time for meeting T8aznMf9', 23, 22, '', '2025-05-15 09:15:01'),
(16, 'New Application Received', 'A new application has been submitted for your job post: backend developer', 23, 22, '', '2025-05-19 12:40:33'),
(17, 'New Application Received', 'A new application has been submitted for your job post: backend developer', 23, 22, '', '2025-05-19 12:45:02'),
(18, 'New Application Received', 'A new application has been submitted for your job post: backend developer', 23, 22, '', '2025-05-19 12:46:14');

-- --------------------------------------------------------

--
-- Structure de la table `passwordresettokens`
--

CREATE TABLE `passwordresettokens` (
  `id` int(11) NOT NULL,
  `user_email` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `expires` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `passwordresettokens`
--

INSERT INTO `passwordresettokens` (`id`, `user_email`, `token`, `expires`) VALUES
(1, 'asmaakremi2018@gmail.com', '8425d4ad8eb348500b20f59d3923f543941f93fb5ca73fc0c93d4f27d83a087f', 1745931259342),
(2, 'mayssenkaabi@gmail.com', '313ab102f912f60f25d1cc72c10524df861f32863cea5995dd611d85880bc774', 1753190976826),
(3, 'bassem.said03@gmail.com', 'b8417f8b99d2765fe3bbd927a49c82e3fe9c46ed060042dc4fda9c55bf87501c', 1753191004999),
(4, 'rh@gmail.com', 'e99f244153132b43ff20ca7f0c4b51513289e6d5fca125499a3a4d5a6721f767', 1753191085458),
(6, 'kaabimayssen1@gmail.com', 'd908ed05ba6ac9946ec32a3e81a44a863764a987603e3f0cdcdabe31422fc98b', 1753191911099),
(7, 'kaabimayssen@gmail.com', 'b801afd57385f1c9f285b56d1fa6e8b90d3a586fe1ea04c96ecfe7ad07bb2f65', 1753192388093);

-- --------------------------------------------------------

--
-- Structure de la table `profile`
--

CREATE TABLE `profile` (
  `id_Profile` int(11) NOT NULL,
  `birth_date` date DEFAULT NULL,
  `gender` varchar(45) DEFAULT NULL,
  `image_profile` varchar(500) DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  `updated_at` date DEFAULT NULL,
  `User_id` int(11) NOT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `title_job` varchar(20) DEFAULT NULL,
  `location` varchar(30) DEFAULT NULL,
  `about` varchar(300) DEFAULT NULL,
  `CV_pdf` varchar(500) DEFAULT NULL,
  `CV_pdf_hash` varchar(500) DEFAULT NULL,
  `id_cv` varchar(4) DEFAULT NULL,
  `mot_cles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`mot_cles`))
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `profile`
--

INSERT INTO `profile` (`id_Profile`, `birth_date`, `gender`, `image_profile`, `created_at`, `updated_at`, `User_id`, `phone_number`, `title_job`, `location`, `about`, `CV_pdf`, `CV_pdf_hash`, `id_cv`, `mot_cles`) VALUES
(5, NULL, 'undefined', NULL, NULL, NULL, 5, '', '', '', '', NULL, NULL, NULL, NULL),
(9, NULL, 'femme', NULL, NULL, NULL, 11, '12345678', 'developpeur frontend', 'tunis', 'developpeur frontend', NULL, NULL, NULL, NULL),
(12, NULL, NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(20, NULL, 'undefined', NULL, NULL, NULL, 22, '', '', '', '', 'https://www.dropbox.com/scl/fi/uaeip0zvbsvz3bwbc55n2/1747739381200-1747739381200_CV.pdf?rlkey=dnb1yznmv8n6753shpipgr100&dl=0', 'https://www.dropbox.com/scl/fi/2im0lnfcmh4l3zfke89kf/1747738904655-anonymous_cv_unknown.pdf?rlkey=iuu6j95exaql6ose85fx58qai&dl=0', NULL, '[]'),
(21, NULL, 'undefined', NULL, NULL, NULL, 23, '', '', '', '', NULL, NULL, NULL, '[\"backend\", \"frontend\", \"\"]'),
(22, NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(23, NULL, NULL, NULL, NULL, NULL, 25, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(24, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(25, NULL, NULL, NULL, NULL, NULL, 27, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(29, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(30, NULL, NULL, NULL, NULL, NULL, 32, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(31, NULL, NULL, NULL, NULL, NULL, 33, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(32, NULL, NULL, NULL, NULL, NULL, 34, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `projects`
--

CREATE TABLE `projects` (
  `id_project` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `role` varchar(50) NOT NULL,
  `description` varchar(300) NOT NULL,
  `technologies` varchar(300) NOT NULL,
  `id_profil` int(11) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Structure de la table `skills`
--

CREATE TABLE `skills` (
  `id_skills` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `level` varchar(20) NOT NULL,
  `id_profil` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `skills`
--

INSERT INTO `skills` (`id_skills`, `name`, `level`, `id_profil`) VALUES
(2, 'react', 'Advanced', 9),
(3, 'java', 'Intermediate', 9),
(4, 'tailwind', 'Advanced', 9);

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `mail` varchar(60) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('rh','user','admin','') NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `company_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`id`, `name`, `last_name`, `mail`, `password`, `role`, `created_at`, `updated_at`, `company_id`) VALUES
(5, 'bassem', 'saidi', 'bassem.saidi@gmail.com', '$2b$10$Mt5g5fR89lvHotIeXaiVUOCvq10dGTU/uIWyrxtc8wjQoj1gQrJFi', 'admin', '2025-04-24 14:19:28', '2025-04-24 14:19:28', NULL),
(11, 'tayssir', 'lahbib', 'tayssirlahbib@gmail.com', '$2b$10$kj2/mklO3WURMcpWHKLuQuKymwj1c9a9DfQEy7bICC.ByrCsF2s5G', 'user', '2025-04-28 01:26:38', '2025-04-28 01:26:38', NULL),
(14, 'fake', 'fake', 'fake@gmail.com', '$2b$10$XHyddJT2bWZs25zWeu2OyOTn/DrKNbXbAz8CDBczdltp0nHrtvx.e', 'user', '2025-05-05 12:06:00', '2025-05-05 12:06:00', NULL),
(22, 'bassem', 'saidiRH', 'bassem.saidi03@gmail.com', '$2b$10$f4AvwS/twFP8csg99etMIuTeOC/ysyX3emuW.Ge2EFSmd1NApqFSi', 'rh', '2025-05-09 11:32:09', '2025-05-09 11:32:09', NULL),
(23, 'bassem', 'saidi', 'bassem.saidi003@gmail.com', '$2b$10$/zzh1xLceDZH9o7YfhdVFOtyUo4W0xRB0KckR0fmJkkCJQfejCtY.', 'user', '2025-05-10 16:47:24', '2025-05-10 16:47:24', NULL),
(24, 'tayssirrh', 'rhrh', 'tayssirlahbib0@gmail.com', '$2b$10$EimI48ZVV/te6WIhvkbyVOwMHAICfnBiX8O5P40f8uYR/kVcCIgh.', 'rh', '2025-05-14 11:46:53', '2025-05-14 11:46:53', NULL),
(25, NULL, NULL, 'mayssenkaabi@gmail.com', '', 'rh', '2025-07-22 14:29:36', '2025-07-22 14:29:36', NULL),
(26, NULL, NULL, 'bassem.said03@gmail.com', '', 'rh', '2025-07-22 14:30:04', '2025-07-22 14:30:04', NULL),
(27, NULL, NULL, 'rh@gmail.com', '', 'rh', '2025-07-22 14:31:25', '2025-07-22 14:31:25', NULL),
(31, 'kaabi', 'mayssen', 'kaabimayssen@gmail.com', '$2b$10$SkYBsR2cvIX3MSMjdCq1eOeoWfE.rRoncSrmwtJus0Y0AskbIzt2i', 'user', '2025-07-22 16:58:19', '2025-07-22 16:58:19', NULL),
(32, 'kaabi', 'mayssen', 'mayssenkaabi@gmail.com', '$2b$10$mhCgT3EFrqH7Tt7YXaGhku5k1OhwXTY6yawZK7DRh4XyCGSeG10GK', 'user', '2025-07-23 13:41:04', '2025-07-23 13:41:04', NULL),
(33, 'chtioui', 'rihab', 'kaabimayssen@gmail.com', '$2b$10$zbQJ6LJ9mqH5pUzxWAMCnOQ4zQO.sGfwfYbJsucK3yQmt2WHUUd5O', 'user', '2025-07-23 13:46:42', '2025-07-23 13:46:42', NULL),
(34, 'benwahada', 'amal', 'kaabimayssen@gmail.com', '$2b$10$.O7BZxrzxbXSMyjkQRd56O2BHn/FO4vdFfd84Fr03QHlPxW84qoy6', 'user', '2025-07-31 19:33:17', '2025-07-31 19:33:17', NULL),
(68, NULL, NULL, 'labsoft@gmail.com', '$2b$10$3Vu.eWYVk/d8TrNotf5e6OWlgyKJYXqLZWP/7pBgN1ehtiNjQLb5S', 'rh', '2025-08-26 18:41:50', '0000-00-00 00:00:00', 51),
(69, NULL, NULL, '2M@gmail.com', '$2b$10$HeygZABXul.OT3lj5lOlw.vgbMPCJOnT87MOHbKxL3sC6Yxt3HTz.', 'rh', '2025-08-29 19:04:05', '0000-00-00 00:00:00', 52);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `application_post`
--
ALTER TABLE `application_post`
  ADD PRIMARY KEY (`id_application`),
  ADD KEY `fk_user` (`user_id`),
  ADD KEY `fk_offer` (`JobOffer_id`);

--
-- Index pour la table `company`
--
ALTER TABLE `company`
  ADD PRIMARY KEY (`id_company`);

--
-- Index pour la table `education`
--
ALTER TABLE `education`
  ADD PRIMARY KEY (`id_education`),
  ADD KEY `fk_user9` (`id_profil`);

--
-- Index pour la table `experiences`
--
ALTER TABLE `experiences`
  ADD PRIMARY KEY (`id_experience`),
  ADD KEY `fk_user10` (`id_profil`);

--
-- Index pour la table `interview`
--
ALTER TABLE `interview`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_JobOffer` (`id_JobOffer`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_hr` (`id_hr`),
  ADD KEY `Interview_ibfk_4` (`id_application`);

--
-- Index pour la table `joboffer`
--
ALTER TABLE `joboffer`
  ADD PRIMARY KEY (`id_JobOffer`,`user_id`),
  ADD KEY `fk_JobOffer_user_idx` (`user_id`),
  ADD KEY `fk_joboffer_company` (`company_id`);

--
-- Index pour la table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id_language`),
  ADD KEY `fk_user14` (`id_profil`);

--
-- Index pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id_notification`),
  ADD KEY `fk_user15` (`id_receiver`),
  ADD KEY `fk_offer16` (`id_sender`);

--
-- Index pour la table `passwordresettokens`
--
ALTER TABLE `passwordresettokens`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `profile`
--
ALTER TABLE `profile`
  ADD PRIMARY KEY (`id_Profile`),
  ADD KEY `fk_user1` (`User_id`);

--
-- Index pour la table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id_project`),
  ADD KEY `fk_user50` (`id_profil`);

--
-- Index pour la table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`id_skills`),
  ADD KEY `fk_user11` (`id_profil`);

--
-- Index pour la table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user_company` (`company_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `application_post`
--
ALTER TABLE `application_post`
  MODIFY `id_application` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT pour la table `company`
--
ALTER TABLE `company`
  MODIFY `id_company` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT pour la table `education`
--
ALTER TABLE `education`
  MODIFY `id_education` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `experiences`
--
ALTER TABLE `experiences`
  MODIFY `id_experience` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `interview`
--
ALTER TABLE `interview`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `joboffer`
--
ALTER TABLE `joboffer`
  MODIFY `id_JobOffer` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT pour la table `languages`
--
ALTER TABLE `languages`
  MODIFY `id_language` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id_notification` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT pour la table `passwordresettokens`
--
ALTER TABLE `passwordresettokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `profile`
--
ALTER TABLE `profile`
  MODIFY `id_Profile` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT pour la table `projects`
--
ALTER TABLE `projects`
  MODIFY `id_project` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `skills`
--
ALTER TABLE `skills`
  MODIFY `id_skills` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `application_post`
--
ALTER TABLE `application_post`
  ADD CONSTRAINT `fk_offer` FOREIGN KEY (`JobOffer_id`) REFERENCES `joboffer` (`id_JobOffer`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `education`
--
ALTER TABLE `education`
  ADD CONSTRAINT `fk_user9` FOREIGN KEY (`id_profil`) REFERENCES `profile` (`id_Profile`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `experiences`
--
ALTER TABLE `experiences`
  ADD CONSTRAINT `fk_user10` FOREIGN KEY (`id_profil`) REFERENCES `profile` (`id_Profile`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `interview`
--
ALTER TABLE `interview`
  ADD CONSTRAINT `Interview_ibfk_1` FOREIGN KEY (`id_JobOffer`) REFERENCES `joboffer` (`id_JobOffer`),
  ADD CONSTRAINT `Interview_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `Interview_ibfk_3` FOREIGN KEY (`id_hr`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `Interview_ibfk_4` FOREIGN KEY (`id_application`) REFERENCES `application_post` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `joboffer`
--
ALTER TABLE `joboffer`
  ADD CONSTRAINT `fk_JobOffer_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_joboffer_company` FOREIGN KEY (`company_id`) REFERENCES `company` (`id_company`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Contraintes pour la table `languages`
--
ALTER TABLE `languages`
  ADD CONSTRAINT `fk_user14` FOREIGN KEY (`id_profil`) REFERENCES `profile` (`id_Profile`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_offer16` FOREIGN KEY (`id_sender`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user15` FOREIGN KEY (`id_receiver`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `profile`
--
ALTER TABLE `profile`
  ADD CONSTRAINT `fk_user1` FOREIGN KEY (`User_id`) REFERENCES `user` (`id`);

--
-- Contraintes pour la table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `fk_user50` FOREIGN KEY (`id_profil`) REFERENCES `profile` (`id_Profile`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `skills`
--
ALTER TABLE `skills`
  ADD CONSTRAINT `fk_user11` FOREIGN KEY (`id_profil`) REFERENCES `profile` (`id_Profile`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `fk_user_company` FOREIGN KEY (`company_id`) REFERENCES `company` (`id_company`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
