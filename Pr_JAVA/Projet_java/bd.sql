-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : mar. 10 déc. 2024 à 09:03
-- Version du serveur : 8.0.31
-- Version de PHP : 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `bd`
--

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

DROP TABLE IF EXISTS `client`;
CREATE TABLE IF NOT EXISTS `client` (
  `date_naissance` date NOT NULL,
  `nom` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `prenom` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `telephone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `clientID` int NOT NULL AUTO_INCREMENT,
  `adresse` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `mdp` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`clientID`)
) ENGINE=InnoDB AUTO_INCREMENT=72 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`date_naissance`, `nom`, `prenom`, `email`, `telephone`, `clientID`, `adresse`, `mdp`) VALUES
('1985-05-12', 'Dupont', 'Jean', 'jean.dupont@example.com', '0123456789', 1, '12 Rue de Paris, 75001 Paris', 'pass123'),
('1990-08-22', 'Martin', 'Marie', 'marie.martin@example.com', '0654321098', 2, '45 Avenue de Lyon, 69003 Lyon', 'pass456'),
('1975-03-15', 'Durand', 'Luc', 'luc.durand@example.com', '0755467890', 3, '89 Boulevard de Marseille, 13008 Marseille', 'pass789'),
('1992-07-09', 'Moreau', 'Claire', 'claire.moreau@example.com', '0678995543', 4, '10 Rue des Fleurs, 34000 Montpellier', 'pass1234'),
('1980-11-30', 'Lefevre', 'Paul', 'paul.lefevre@example.com', '0711223344', 5, '25 Rue des Lilas, 31000 Toulouse', 'pass5678'),
('1988-12-01', 'Simon', 'Julie', 'julie.simon@example.com', '0622334455', 6, '60 Rue Saint-Michel, 44000 Nantes', 'pass9012'),
('1995-02-19', 'Bertrand', 'Lucie', 'lucie.bertrand@example.com', '0767892345', 7, '8 Avenue de Strasbourg, 67000 Strasbourg', 'pass3456'),
('1978-10-10', 'Rousseau', 'Pierre', 'pierre.rousseau@example.com', '0687654321', 8, '33 Place Bellecour, 69002 Lyon', 'pass7890'),
('1993-05-06', 'Girard', 'Sophie', 'sophie.girard@example.com', '0776543219', 9, '15 Rue de la République, 75011 Paris', 'pass2345'),
('1982-06-24', 'Blanc', 'Maxime', 'maxime.blanc@example.com', '0625678432', 10, '7 Rue Lafayette, 75010 Paris', 'pass5670'),
('1991-09-15', 'Perrin', 'Emma', 'emma.perrin@example.com', '0789456123', 11, '50 Rue de Lille, 59000 Lille', 'pass8901'),
('1987-01-08', 'Fabre', 'Nathan', 'nathan.fabre@example.com', '0698765432', 12, '90 Avenue Clemenceau, 54000 Nancy', 'pass1235'),
('1989-03-12', 'Mercier', 'Chloé', 'chloe.mercier@example.com', '0754321987', 13, '5 Rue des Alpes, 38000 Grenoble', 'pass3451'),
('1984-04-04', 'Lambert', 'Lucas', 'lucas.lambert@example.com', '0632145678', 14, '40 Rue du Faubourg, 75009 Paris', 'pass6782'),
('1994-07-18', 'Renaud', 'Alice', 'alice.renaud@example.com', '0723456789', 15, '27 Rue des Pyramides, 75003 Paris', 'pass9103'),
('1983-11-27', 'Bonnet', 'Thomas', 'thomas.bonnet@example.com', '0612349876', 16, '34 Rue des Beaux-Arts, 33000 Bordeaux', 'pass1214'),
('1986-02-22', 'Francois', 'Elise', 'elise.francois@example.com', '0671239876', 17, '55 Boulevard Haussmann, 75008 Paris', 'pass3435'),
('1979-12-17', 'Legrand', 'Hugo', 'hugo.legrand@example.com', '0691236547', 18, '60 Place Saint-Pierre, 31000 Toulouse', 'pass5656'),
('1996-08-25', 'Gauthier', 'Camille', 'camille.gauthier@example.com', '0709876543', 19, '100 Rue Nationale, 59800 Lille', 'pass7878'),
('1981-09-30', 'Chevalier', 'Victor', 'victor.chevalier@example.com', '0654789632', 20, '18 Rue Saint-Jean, 69005 Lyon', 'pass9901'),
('2002-09-20', 'LARIANE', 'Ali', 'ali.lariane@hotmail.com', '0765840846', 71, '26 rue Nobel Nimes 30000', '1234');

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

DROP TABLE IF EXISTS `commande`;
CREATE TABLE IF NOT EXISTS `commande` (
  `id` int NOT NULL AUTO_INCREMENT,
  `client_id` int NOT NULL,
  `date_commande` datetime DEFAULT CURRENT_TIMESTAMP,
  `statut` enum('en cours','validée') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `total_commande` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`)
) ENGINE=MyISAM AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `commande`
--

INSERT INTO `commande` (`id`, `client_id`, `date_commande`, `statut`, `total_commande`) VALUES
(1, 39, '2024-10-21 00:00:00', 'validée', '1999.98'),
(2, 41, '2024-10-21 00:00:00', 'validée', '1999.98'),
(3, 41, '2024-10-21 00:00:00', 'validée', '1999.98'),
(4, 43, '2024-10-21 00:00:00', 'validée', '1999.98'),
(5, 43, '2024-10-21 00:00:00', 'validée', '1999.98'),
(6, 45, '2024-10-21 00:00:00', 'validée', '1999.98'),
(7, 45, '2024-10-21 00:00:00', 'validée', '1999.98'),
(8, 47, '2024-10-21 00:00:00', 'validée', '1999.98'),
(20, 1, '2024-10-22 00:00:00', 'en cours', '15700.00'),
(19, 1, '2024-10-22 00:00:00', 'en cours', '1400.00'),
(18, 1, '2024-10-22 00:00:00', 'en cours', '15300.00'),
(17, 1, '2024-10-22 00:00:00', 'en cours', '18500.00'),
(16, 1, '2024-10-21 00:00:00', 'en cours', '0.00'),
(15, 1, '2024-10-21 00:00:00', 'en cours', '0.00'),
(21, 1, '2024-10-22 00:00:00', 'en cours', '3300.00'),
(22, 1, '2024-10-22 00:00:00', 'en cours', '1500.00'),
(23, 1, '2024-10-22 00:00:00', 'en cours', '2400.00'),
(24, 1, '2024-10-22 00:00:00', 'en cours', '3200.00'),
(25, 1, '2024-10-22 00:00:00', 'en cours', '27500.00'),
(35, 1, '2024-10-22 00:00:00', 'en cours', '6000.00'),
(27, 1, '2024-10-22 00:00:00', 'en cours', '17200.00'),
(28, 1, '2024-10-22 00:00:00', 'en cours', '30600.00'),
(29, 1, '2024-10-22 00:00:00', 'en cours', '30600.00'),
(36, 1, '2024-10-22 00:00:00', 'en cours', '14350.00'),
(38, 1, '2024-10-29 00:00:00', 'en cours', '1150.00'),
(32, 1, '2024-10-22 00:00:00', 'en cours', '11100.00'),
(37, 1, '2024-10-29 00:00:00', 'en cours', '600.00'),
(34, 1, '2024-10-22 00:00:00', 'en cours', '21450.00'),
(39, 1, '2024-10-29 00:00:00', 'en cours', '600.00'),
(40, 1, '2024-10-29 00:00:00', 'en cours', '650.00'),
(41, 47, '2024-10-30 00:00:00', 'en cours', '2450.00'),
(42, 1, '2024-10-31 00:00:00', 'en cours', '650.00'),
(43, 1, '2024-11-04 00:00:00', 'en cours', '700.00'),
(44, 1, '2024-11-06 00:00:00', 'en cours', '1300.00'),
(45, 1, '2024-11-06 00:00:00', 'en cours', '800.00'),
(46, 49, '2024-11-21 00:00:00', 'en cours', '1200.00'),
(47, 1, '2024-11-22 00:00:00', 'en cours', '650.00'),
(48, 49, '2024-11-23 00:00:00', 'en cours', '2200.00'),
(49, 49, '2024-11-23 00:00:00', 'en cours', '900.00'),
(50, 49, '2024-11-23 00:00:00', 'en cours', '1200.00'),
(51, 49, '2024-11-24 00:00:00', 'en cours', '800.00'),
(52, 49, '2024-11-24 00:00:00', 'en cours', '2000.00'),
(53, 49, '2024-11-24 00:00:00', 'en cours', '1450.00'),
(54, 49, '2024-11-24 00:00:00', 'en cours', '1700.00'),
(55, 49, '2024-11-24 00:00:00', 'en cours', '1450.00'),
(56, 49, '2024-11-27 00:00:00', 'en cours', '1700.00'),
(57, 49, '2024-11-27 00:00:00', 'en cours', '900.00'),
(58, 49, '2024-11-27 00:00:00', 'en cours', '900.00'),
(59, 49, '2024-11-27 00:00:00', 'validée', '2150.00'),
(60, 49, '2024-12-08 00:00:00', 'validée', '1700.00'),
(61, 71, '2024-12-08 00:00:00', 'validée', '1450.00'),
(62, 71, '2024-12-08 00:00:00', 'validée', '1700.00'),
(63, 71, '2024-12-09 00:00:00', 'validée', '3700.00');

-- --------------------------------------------------------

--
-- Structure de la table `facture`
--

DROP TABLE IF EXISTS `facture`;
CREATE TABLE IF NOT EXISTS `facture` (
  `id` int NOT NULL AUTO_INCREMENT,
  `commande_id` int NOT NULL,
  `date_facture` date NOT NULL,
  `montant` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_commande_facture` (`commande_id`)
) ENGINE=MyISAM AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `facture`
--

INSERT INTO `facture` (`id`, `commande_id`, `date_facture`, `montant`) VALUES
(1, 3, '2024-10-21', '1999.98'),
(2, 4, '2024-10-21', '1999.98'),
(3, 5, '2024-10-21', '1999.98'),
(4, 6, '2024-10-21', '1999.98'),
(5, 7, '2024-10-21', '1999.98'),
(6, 8, '2024-10-21', '1999.98'),
(7, 37, '2024-10-29', '600.00'),
(8, 38, '2024-10-29', '1150.00'),
(9, 39, '2024-10-29', '600.00'),
(10, 40, '2024-10-29', '650.00'),
(11, 41, '2024-10-30', '2450.00'),
(12, 42, '2024-10-31', '650.00'),
(13, 43, '2024-11-04', '700.00'),
(14, 44, '2024-11-06', '1300.00'),
(15, 45, '2024-11-06', '800.00'),
(16, 46, '2024-11-21', '1200.00'),
(17, 47, '2024-11-22', '650.00'),
(18, 48, '2024-11-23', '2200.00'),
(19, 49, '2024-11-23', '900.00'),
(20, 50, '2024-11-23', '1200.00'),
(21, 51, '2024-11-24', '800.00'),
(22, 52, '2024-11-24', '2000.00'),
(23, 53, '2024-11-24', '1450.00'),
(24, 54, '2024-11-24', '1700.00'),
(25, 55, '2024-11-24', '1450.00'),
(26, 56, '2024-11-27', '1700.00'),
(27, 57, '2024-11-27', '900.00'),
(28, 58, '2024-11-27', '900.00'),
(29, 59, '2024-11-27', '2150.00'),
(30, 60, '2024-12-08', '1700.00'),
(31, 61, '2024-12-08', '1450.00'),
(32, 62, '2024-12-08', '1700.00'),
(33, 63, '2024-12-09', '3700.00');

-- --------------------------------------------------------

--
-- Structure de la table `lignecommande`
--

DROP TABLE IF EXISTS `lignecommande`;
CREATE TABLE IF NOT EXISTS `lignecommande` (
  `id` int NOT NULL AUTO_INCREMENT,
  `commande_id` int DEFAULT NULL,
  `produit_id` int DEFAULT NULL,
  `quantite` int NOT NULL,
  `prix_unitaire` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_commande` (`commande_id`),
  KEY `fk_produit` (`produit_id`)
) ENGINE=MyISAM AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `lignecommande`
--

INSERT INTO `lignecommande` (`id`, `commande_id`, `produit_id`, `quantite`, `prix_unitaire`) VALUES
(1, 19, 18, 2, '700.00'),
(2, 20, 25, 2, '1100.00'),
(3, 20, 26, 1, '1300.00'),
(4, 20, 27, 2, '750.00'),
(5, 20, 28, 3, '2000.00'),
(6, 20, 29, 2, '950.00'),
(7, 20, 30, 2, '1400.00'),
(8, 21, 25, 3, '1100.00'),
(9, 22, 27, 2, '750.00'),
(10, 23, 24, 2, '1200.00'),
(11, 24, 33, 2, '1600.00'),
(12, 25, 26, 3, '1300.00'),
(13, 25, 27, 2, '750.00'),
(14, 25, 28, 3, '2000.00'),
(15, 25, 29, 2, '950.00'),
(16, 25, 30, 1, '1400.00'),
(17, 25, 31, 2, '1700.00'),
(18, 25, 32, 3, '1000.00'),
(19, 25, 33, 4, '1600.00'),
(20, 26, 25, 2, '1100.00'),
(21, 26, 26, 3, '1300.00'),
(22, 26, 27, 3, '750.00'),
(23, 26, 28, 3, '2000.00'),
(24, 26, 29, 3, '950.00'),
(25, 28, 24, 6, '1200.00'),
(26, 28, 25, 4, '1100.00'),
(27, 28, 26, 3, '1300.00'),
(28, 28, 27, 3, '750.00'),
(29, 28, 28, 5, '2000.00'),
(30, 28, 29, 3, '950.00'),
(31, 30, 27, 3, '750.00'),
(32, 30, 28, 3, '2000.00'),
(33, 30, 29, 3, '950.00'),
(34, 30, 30, 2, '1400.00'),
(35, 32, 25, 4, '1100.00'),
(36, 32, 26, 4, '1300.00'),
(37, 32, 27, 2, '750.00'),
(38, 34, 24, 3, '1200.00'),
(39, 34, 25, 4, '1100.00'),
(40, 34, 26, 4, '1300.00'),
(41, 34, 27, 3, '750.00'),
(42, 34, 28, 3, '2000.00'),
(43, 35, 24, 5, '1200.00'),
(44, 36, 24, 3, '1200.00'),
(45, 36, 25, 3, '1100.00'),
(46, 36, 26, 4, '1300.00'),
(47, 36, 27, 3, '750.00'),
(48, 37, 16, 1, '600.00'),
(49, 38, 16, 1, '600.00'),
(50, 38, 17, 1, '550.00'),
(51, 39, 16, 1, '600.00'),
(52, 40, 19, 1, '650.00'),
(53, 41, 16, 1, '600.00'),
(54, 41, 18, 1, '700.00'),
(55, 41, 19, 1, '650.00'),
(56, 41, 20, 1, '500.00'),
(57, 42, 19, 1, '650.00'),
(58, 43, 18, 1, '700.00'),
(59, 44, 18, 1, '700.00'),
(60, 44, 16, 1, '600.00'),
(61, 45, 21, 1, '800.00'),
(62, 46, 24, 1, '1200.00'),
(63, 47, 19, 1, '650.00'),
(64, 48, 22, 1, '900.00'),
(65, 48, 26, 1, '1300.00'),
(66, 49, 22, 1, '900.00'),
(67, 50, 24, 1, '1200.00'),
(68, 51, 21, 1, '800.00'),
(69, 52, 24, 1, '1200.00'),
(70, 52, 21, 1, '800.00'),
(71, 53, 19, 1, '650.00'),
(72, 53, 21, 1, '800.00'),
(73, 54, 21, 1, '800.00'),
(74, 54, 22, 1, '900.00'),
(75, 55, 21, 1, '800.00'),
(76, 55, 19, 1, '650.00'),
(77, 56, 21, 1, '800.00'),
(78, 56, 22, 1, '900.00'),
(79, 57, 22, 1, '900.00'),
(80, 58, 22, 1, '900.00'),
(81, 59, 23, 1, '950.00'),
(82, 59, 24, 1, '1200.00'),
(83, 60, 21, 1, '800.00'),
(84, 60, 22, 1, '900.00'),
(85, 61, 21, 1, '800.00'),
(86, 61, 19, 1, '650.00'),
(87, 62, 21, 1, '800.00'),
(88, 62, 22, 1, '900.00'),
(89, 63, 28, 1, '2000.00'),
(90, 63, 31, 1, '1700.00');

-- --------------------------------------------------------

--
-- Structure de la table `panier`
--

DROP TABLE IF EXISTS `panier`;
CREATE TABLE IF NOT EXISTS `panier` (
  `id` int NOT NULL AUTO_INCREMENT,
  `client_id` int NOT NULL,
  `total` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `fk_client_panier` (`client_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `produit`
--

DROP TABLE IF EXISTS `produit`;
CREATE TABLE IF NOT EXISTS `produit` (
  `id` int NOT NULL AUTO_INCREMENT,
  `marque` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `modele` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `prix` decimal(10,2) NOT NULL,
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `quantite_stock` int NOT NULL,
  `adr_img` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `produit`
--

INSERT INTO `produit` (`id`, `marque`, `modele`, `prix`, `type`, `description`, `quantite_stock`, `adr_img`) VALUES
(19, 'Cannondale', 'Trail 7', '650.00', 'VTT', 'Un VTT fiable avec des composants durables pour les sentiers difficiles.', 23, 'https://embed.widencdn.net/img/dorelrl/7vjnj70b6f/2000px@1x/C21_C26751M_Trail_7_GRN_PD.png'),
(21, 'Cube', 'Aim Race', '800.00', 'VTT', 'Un VTT robuste avec une suspension de qualité pour les randonnées techniques.', 35, 'https://www.velobrival.com/app/uploads/2022/11/601400.jpg'),
(22, 'Bianchi', 'Magnum', '900.00', 'VTT', 'Un vélo performant avec des composants haut de gamme pour les amateurs.', 7, 'https://www.bianchi.com/wp-content/uploads/2022/01/YRBR9436K-1200x741.png'),
(23, 'Orbea', 'Alma H30', '950.00', 'VTT', 'VTT en aluminium de haute qualité, conçu pour la compétition.', 23, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRurbG0uFLQDbipG11FYl-FbkxSB72A9uXNdQ&s'),
(24, 'Santa Cruz', 'Chameleon', '1200.00', 'VTT', 'Un VTT adaptable, conçu pour les pistes de montagne les plus difficiles.', 3, 'https://www.bigbike-magazine.com/media/guide_matos/vtt_2021/santa_cruz_2021_chameleon_al_r_29_fog.jpg'),
(26, 'BMC', 'Twostroke', '1300.00', 'VTT', 'Un vélo tout-terrain rigide, parfait pour les amateurs de sensations fortes.', 4, 'https://bmc-switzerland.com/cdn/shop/files/382e921d-42b4-4892-8d9a-c564e71498ca.jpg?v=1708358713'),
(27, 'Lapierre', 'Edge 327', '750.00', 'VTT', 'VTT à suspension avant, idéal pour les randonnées modérées en montagne.', 11, 'https://static.cyclelab.eu/velos/lapierre/2007/highres/EDGE-327-C135.jpg'),
(28, 'Trek', 'Domane SL5', '2000.00', 'Route', 'Un vélo de route performant avec un cadre en carbone pour la vitesse.', 5, 'https://www.veloclic.com/media/catalog/product/cache/1/image/9df78eab33525d08d6e5fb8d27136e95/t/r/trek_domane_sl_5_gris_gen_4_2023.jpg'),
(29, 'Specialized', 'Allez', '950.00', 'Route', 'Un vélo de route d\'entrée de gamme, parfait pour débuter la course.', 14, 'https://ibkbike.vtexassets.com/arquivos/ids/967668/90022-62_ALLEZ-E5-DISC-SPORT-TARBLK_HERO.jpg?v=638285248305770000'),
(30, 'Canyon', 'Endurace AL 7.0', '1400.00', 'Route', 'Vélo de route confortable avec un cadre en aluminium et des composants fiables.', 10, 'https://www.canyon.com/dw/image/v2/BCML_PRD/on/demandware.static/-/Sites-canyon-master/default/dw160900d3/images/full/full_2022_/2022/full_2022_2733_endurace-7_P05_P5.jpg?sw=750&sfrm=png&q=90&bgcolor=F2F2F2'),
(31, 'Giant', 'Defy Advanced', '1700.00', 'Route', 'Vélo de route conçu pour l\'endurance avec un cadre léger en carbone.', 6, 'https://images2.giant-bicycles.com/b_white%2Cc_pad%2Ch_600%2Cq_80%2Cw_800/fnu0n4ex5g83obn40kb8/MY22DefyAdvancedPro3_ColorACarbon.jpg'),
(32, 'Bianchi', 'Via Nirone 7', '1000.00', 'Route', 'Vélo de route classique, idéal pour les longues distances.', 9, 'https://ciclidrigani.it/cdn/shop/files/BIANCHINIRONE7ALU105DISC11SPCK16TITANIUMSILVERFULLGLOSSY.png?v=1723300416&width=1214'),
(33, 'Cannondale', 'Synapse', '1600.00', 'Route', 'Vélo de route performant, conçu pour l\'endurance et la rapidité.', 4, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSymfsw7al9vdjYQmW_OwOwKvbYatRMz0FfaA&s'),
(34, 'Cube', 'Attain GTC', '1800.00', 'Route', 'Vélo de route en carbone, combinant confort et performance.', 3, 'https://contents.mediadecathlon.com/p2616171/k$0327cf7268db06697f7f7ed551d2b41c/sq/velo-vtt-electrique-tout-suspendu-29-e-expl-520-s-rouge-vif.jpg?format=auto&f=800x0'),
(35, 'Scott', 'Speedster 20', '1100.00', 'Route', 'Un vélo de route abordable avec une géométrie sportive et réactive.', 8, 'https://contents.mediadecathlon.com/p2069450/k$00139b7b0d5815cd640db91c3ec5f880/sq/velo-de-voyage-riverside-touring-520.jpg?format=auto&f=800x0');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
