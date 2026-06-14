-- phpMyAdmin SQL Dump
-- version 4.7.0
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le :  jeu. 17 avr. 2025 à 18:21
-- Version du serveur :  5.7.17
-- Version de PHP :  5.6.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données :  `selmarinmds`
--

-- --------------------------------------------------------

--
-- Structure de la table `annee`
--

CREATE TABLE `annee` (
  `annee` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `annee`
--

INSERT INTO `annee` (`annee`) VALUES
(2023),
(2024),
(2025);

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `numCli` int(11) NOT NULL,
  `nomCli` varchar(50) NOT NULL,
  `precisionCli` varchar(50) NOT NULL,
  `villeCli` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`numCli`, `nomCli`, `precisionCli`, `villeCli`) VALUES
(1, 'CAVANA', 'Marie', 'LA ROCHELLE'),
(2, 'BURLET', 'Michel', 'ROCHEFORT'),
(3, 'PEUTOT', 'Maurice', 'LAGORD'),
(4, 'ORGEVAL', 'Centrale d’Achats', 'SURGERES'),
(5, 'SICAAP', 'Centrale d\'Achats', 'FONTCOUVERTE'),
(6, 'GIE DE L\'AUNIS', 'Centrale d\'Achats', 'VOUHE'),
(7, 'EVEILLE', 'Johann', 'LA ROCHELLE'),
(8, 'BARBOTTIN', 'Olivier', 'MEURSAC'),
(9, 'UNION DES PRODUCTEURS DE LA MER', 'Centrale d\'Achats', 'RIVEDOUX'),
(10, 'LIDL', 'Centrale d\'Achats', 'PUILBOREAU'),
(11, 'CARREFOUR', 'Centrale d\'Achats', 'LA ROCHELLE');

-- --------------------------------------------------------

--
-- Structure de la table `concerner`
--

CREATE TABLE `concerner` (
  `numSort` int(11) NOT NULL,
  `numPdt` int(11) NOT NULL,
  `qteSort_t_` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `concerner`
--

INSERT INTO `concerner` (`numSort`, `numPdt`, `qteSort_t_`) VALUES
(20241, 1, 300),
(20241, 2, 400),
(20242, 1, 200),
(20243, 1, 100),
(20243, 2, 500);

-- --------------------------------------------------------

--
-- Structure de la table `entree`
--

CREATE TABLE `entree` (
  `numEnt` int(11) NOT NULL,
  `dateEnt` date DEFAULT NULL,
  `qteEnt` int(11) DEFAULT NULL,
  `numSau` int(11) NOT NULL,
  `numPdt` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `entree`
--

INSERT INTO `entree` (`numEnt`, `dateEnt`, `qteEnt`, `numSau`, `numPdt`) VALUES
(20231, '0000-00-00', 2000, 1, 1),
(20232, '0000-00-00', 3000, 2, 1),
(20236, '0000-00-00', 3000, 2, 2),
(20239, '0000-00-00', 3000, 1, 1),
(20241, '2024-06-16', 1000, 1, 1),
(20242, '2024-06-18', 500, 1, 2),
(20243, '2024-07-10', 1500, 2, 2),
(202310, '0000-00-00', 3000, 1, 1),
(202311, '0000-00-00', 3000, 2, 1),
(202313, '0000-00-00', 1000, 2, 2);

-- --------------------------------------------------------

--
-- Structure de la table `produit`
--

CREATE TABLE `produit` (
  `numPdt` int(11) NOT NULL,
  `libPdt` varchar(50) NOT NULL,
  `stockPdt_t_` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `produit`
--

INSERT INTO `produit` (`numPdt`, `libPdt`, `stockPdt_t_`) VALUES
(1, 'Gros sel', 2000),
(2, 'Fleur de sel', 1000);

-- --------------------------------------------------------

--
-- Structure de la table `saunier`
--

CREATE TABLE `saunier` (
  `numSau` int(11) NOT NULL,
  `nomSau` varchar(50) NOT NULL,
  `prenomSau` varchar(50) NOT NULL,
  `villeSau` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `saunier`
--

INSERT INTO `saunier` (`numSau`, `nomSau`, `prenomSau`, `villeSau`) VALUES
(1, 'YVAN', 'Pierre', 'Ars-En-Ré'),
(2, 'PETIT', 'Marc', 'Loix'),
(3, 'CARBRAC', 'Léonie', 'Rivedoux'),
(4, 'TARDIVEL', 'Thierry', 'La Couarde');

-- --------------------------------------------------------

--
-- Structure de la table `sortie`
--

CREATE TABLE `sortie` (
  `numSort` int(11) NOT NULL,
  `dateSort` date NOT NULL,
  `numCli` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `sortie`
--

INSERT INTO `sortie` (`numSort`, `dateSort`, `numCli`) VALUES
(20231, '2024-01-05', 10),
(20232, '2024-01-06', 2),
(20233, '2024-01-06', 5),
(20234, '2024-01-06', 11),
(20235, '2024-01-09', 2),
(20236, '2024-01-09', 3),
(20237, '2024-01-12', 11),
(20238, '2024-01-12', 6),
(20239, '2024-01-23', 1),
(20241, '2024-07-16', 1),
(20242, '2024-07-18', 1),
(20243, '2024-08-10', 2),
(202310, '2024-02-14', 10),
(202311, '2024-02-14', 3),
(202312, '2024-02-16', 10),
(202313, '2024-02-28', 9),
(202314, '2024-03-08', 1),
(202315, '2024-03-09', 2),
(202316, '2024-03-10', 10),
(202317, '2024-03-19', 7),
(202318, '2024-03-22', 1),
(202319, '2024-03-23', 10),
(202320, '2024-03-23', 10),
(202321, '2024-04-04', 11),
(202322, '2024-04-06', 11),
(202323, '2024-04-17', 10),
(202324, '2024-04-20', 1),
(202325, '2024-04-29', 11),
(202326, '2024-05-02', 3),
(202327, '2024-05-04', 7),
(202328, '2024-05-22', 11),
(202329, '2024-06-03', 10),
(202330, '2024-06-03', 1),
(202331, '2024-06-04', 11),
(202332, '2024-06-05', 6),
(202333, '2024-06-06', 7),
(202334, '2024-06-07', 8),
(202335, '2024-06-09', 2),
(202336, '2024-06-30', 5),
(202337, '2024-07-01', 10),
(202338, '2024-07-01', 9),
(202339, '2024-07-02', 11),
(202340, '2024-07-13', 5),
(202341, '2024-07-24', 7),
(202342, '2024-08-05', 10),
(202343, '2024-08-06', 10),
(202344, '2024-08-06', 11),
(202345, '2024-09-02', 5),
(202346, '2024-09-08', 1),
(202347, '2024-09-19', 7),
(202348, '2024-10-10', 11),
(202349, '2024-10-11', 4),
(202350, '2024-11-02', 9),
(202351, '2024-11-13', 11),
(202352, '2024-11-14', 10),
(202353, '2024-11-15', 10),
(202354, '2024-11-15', 4),
(202355, '2024-11-15', 6),
(202356, '2024-12-08', 11),
(202357, '2024-12-11', 4),
(202358, '2024-12-20', 10),
(202359, '2024-12-21', 11),
(202360, '2024-12-22', 6),
(202361, '2024-12-23', 2);

-- --------------------------------------------------------

--
-- Structure de la table `vendre`
--

CREATE TABLE `vendre` (
  `numPdt` int(11) NOT NULL,
  `annee` int(11) NOT NULL,
  `Prix_achat_Tonne` int(11) DEFAULT NULL,
  `Prix_de_vente_Tonne` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `vendre`
--

INSERT INTO `vendre` (`numPdt`, `annee`, `Prix_achat_Tonne`, `Prix_de_vente_Tonne`) VALUES
(1, 2023, 270, 280),
(1, 2024, 270, 290),
(1, 2025, 240, 300),
(2, 2023, 3900, 9500),
(2, 2024, 3800, 10000),
(2, 2025, 3500, 9000);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `ventesparclient`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `ventesparclient` (
`numCli` int(11)
,`total_ventes` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Structure de la vue `ventesparclient`
--
DROP TABLE IF EXISTS `ventesparclient`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `ventesparclient`  AS  select `s`.`numCli` AS `numCli`,sum(`c`.`qteSort_t_`) AS `total_ventes` from (`concerner` `c` join `sortie` `s` on((`s`.`numSort` = `c`.`numSort`))) group by `s`.`numCli` ;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `annee`
--
ALTER TABLE `annee`
  ADD PRIMARY KEY (`annee`);

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`numCli`),
  ADD UNIQUE KEY `nomCli` (`nomCli`,`villeCli`);

--
-- Index pour la table `concerner`
--
ALTER TABLE `concerner`
  ADD PRIMARY KEY (`numSort`,`numPdt`),
  ADD KEY `numPdt` (`numPdt`);

--
-- Index pour la table `entree`
--
ALTER TABLE `entree`
  ADD PRIMARY KEY (`numEnt`),
  ADD KEY `numPdt` (`numPdt`),
  ADD KEY `numSau` (`numSau`);

--
-- Index pour la table `produit`
--
ALTER TABLE `produit`
  ADD PRIMARY KEY (`numPdt`),
  ADD UNIQUE KEY `libPdt` (`libPdt`);

--
-- Index pour la table `saunier`
--
ALTER TABLE `saunier`
  ADD PRIMARY KEY (`numSau`);

--
-- Index pour la table `sortie`
--
ALTER TABLE `sortie`
  ADD PRIMARY KEY (`numSort`),
  ADD KEY `numCli` (`numCli`);

--
-- Index pour la table `vendre`
--
ALTER TABLE `vendre`
  ADD PRIMARY KEY (`numPdt`,`annee`),
  ADD KEY `annee` (`annee`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `concerner`
--
ALTER TABLE `concerner`
  ADD CONSTRAINT `concerner_ibfk_1` FOREIGN KEY (`numPdt`) REFERENCES `produit` (`numPdt`),
  ADD CONSTRAINT `concerner_ibfk_2` FOREIGN KEY (`numSort`) REFERENCES `sortie` (`numSort`);

--
-- Contraintes pour la table `entree`
--
ALTER TABLE `entree`
  ADD CONSTRAINT `entree_ibfk_1` FOREIGN KEY (`numPdt`) REFERENCES `produit` (`numPdt`),
  ADD CONSTRAINT `entree_ibfk_2` FOREIGN KEY (`numSau`) REFERENCES `saunier` (`numSau`);

--
-- Contraintes pour la table `sortie`
--
ALTER TABLE `sortie`
  ADD CONSTRAINT `sortie_ibfk_1` FOREIGN KEY (`numCli`) REFERENCES `client` (`numCli`);

--
-- Contraintes pour la table `vendre`
--
ALTER TABLE `vendre`
  ADD CONSTRAINT `vendre_ibfk_1` FOREIGN KEY (`numPdt`) REFERENCES `produit` (`numPdt`),
  ADD CONSTRAINT `vendre_ibfk_2` FOREIGN KEY (`annee`) REFERENCES `annee` (`annee`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
