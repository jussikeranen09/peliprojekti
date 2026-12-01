-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Isäntä: db
-- Luontiaika: 01.12.2026 klo 09:55
-- Palvelimen versio: 8.0.46
-- PHP-versio 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Tietokanta: `peliprojekti`
--

-- --------------------------------------------------------

--
-- Rakenne taululle `Kategoriat`
--

CREATE TABLE `Kategoriat` (
  `kategoriaID` int NOT NULL,
  `aihe` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Vedos taulusta `Kategoriat`
--

INSERT INTO `Kategoriat` (`kategoriaID`, `aihe`) VALUES
(1, 'matematiikka'),
(2, 'historia'),
(3, 'englanti'),
(4, 'biologia'),
(5, 'äidinkieli');

-- --------------------------------------------------------

--
-- Rakenne taululle `kayttajat`
--

CREATE TABLE `kayttajat` (
  `UserID` int NOT NULL,
  `Nimi` varchar(50) NOT NULL,
  `Email` varchar(254) NOT NULL,
  `salasana` varchar(255) NOT NULL,
  `rooli` varchar(50) NOT NULL DEFAULT 'pelaaja',
  `VisaID` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Vedos taulusta `kayttajat`
--

INSERT INTO `kayttajat` (`UserID`, `Nimi`, `Email`, `salasana`, `rooli`, `VisaID`) VALUES
(2, 'jussi', 'jussi@gmail.com', '$2y$10$AGxpeG9srdhdveQBvW4VpemPrKmT9Uev3uvJmhMBy/JuzUA9KLFLa', 'admin', NULL);

-- --------------------------------------------------------

--
-- Rakenne taululle `Tietovisat`
--

CREATE TABLE `Tietovisat` (
  `visaID` int NOT NULL,
  `VisaNimi` varchar(50) NOT NULL,
  `Kysymys` varchar(200) NOT NULL,
  `kategoriaID` int NOT NULL,
  `Vastaus1` varchar(200) NOT NULL DEFAULT '',
  `Vastaus2` varchar(200) NOT NULL DEFAULT '',
  `Vastaus3` varchar(200) NOT NULL DEFAULT '',
  `Vastaus4` varchar(200) NOT NULL DEFAULT '',
  `OikeaVastaus` tinyint UNSIGNED DEFAULT NULL,
  `OmistajaID` int DEFAULT NULL,
  `VisaTunniste` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Vedos taulusta `Tietovisat`
--

INSERT INTO `Tietovisat` (`visaID`, `VisaNimi`, `Kysymys`, `kategoriaID`, `Vastaus1`, `Vastaus2`, `Vastaus3`, `Vastaus4`, `OikeaVastaus`, `OmistajaID`, `VisaTunniste`) VALUES
(7, 'matikka alku', '1+1', 1, '5', '2', '7', '3', 2, 2, '24ea02100269e5cbb181396c3a991948'),
(8, 'matikka alku', '2+2', 1, '18', '22', '4', '1', 3, 2, '24ea02100269e5cbb181396c3a991948'),
(9, 'historia 1', 'milloin suomi itsenäistyi', 2, '1', '2', '1917', '5', 3, 2, '29076d7e7178b5a91b08ad9114742f4f'),
(10, 'historia 1', 'milloin suomi itsenäistyi', 2, '1', '2', '1917', '5', 3, 2, 'b522081d2b50969164cda4d66070ae23'),
(11, 'Matematiikan perusteet I', 'Laske 7 + 5.', 1, '10', '11', '12', '13', 3, 2, '4ca1c966d0dc18bd4af0f7fc9789ced9'),
(12, 'Matematiikan perusteet I', 'Mik? on 9 ? 4?', 1, '32', '36', '40', '45', 2, 2, '4ca1c966d0dc18bd4af0f7fc9789ced9'),
(13, 'Matematiikan perusteet I', 'Laske 24 ? 6.', 1, '3', '4', '5', '6', 2, 2, '4ca1c966d0dc18bd4af0f7fc9789ced9'),
(14, 'Matematiikan perusteet II', 'Mik? desimaaliluku vastaa murtolukua 3/4?', 1, '0,25', '0,5', '0,75', '1', 3, 2, '169ef4c1be98b5dfc5bdfcc467490c90'),
(15, 'Matematiikan perusteet II', 'Neli?n sivu on 5 cm. Mik? on sen piiri?', 1, '10 cm', '15 cm', '20 cm', '25 cm', 3, 2, '169ef4c1be98b5dfc5bdfcc467490c90'),
(16, 'Matematiikan perusteet II', 'Mik? on 2 potenssiin 3?', 1, '6', '8', '9', '12', 2, 2, '169ef4c1be98b5dfc5bdfcc467490c90'),
(17, 'Historian perusteet I', 'Min? vuonna Suomi itsen?istyi?', 2, '1917', '1918', '1920', '1905', 1, 2, '669dc500c7e50ed84f1bc00a751bf79a'),
(18, 'Historian perusteet I', 'Mink? joen varrella muinainen Egypti kehittyi?', 2, 'Niili', 'Tigris', 'Tonava', 'Seine', 1, 2, '669dc500c7e50ed84f1bc00a751bf79a'),
(19, 'Historian perusteet I', 'Min? vuonna toinen maailmansota p??ttyi?', 2, '1943', '1944', '1945', '1946', 3, 2, '669dc500c7e50ed84f1bc00a751bf79a'),
(20, 'Historian perusteet II', 'Kuka oli Suomen ensimm?inen presidentti?', 2, 'K. J. St?hlberg', 'C. G. E. Mannerheim', 'Urho Kekkonen', 'Risto Ryti', 1, 2, '46862712f78986debcf2de47dbeda007'),
(21, 'Historian perusteet II', 'Min? vuonna Ranskan vallankumous alkoi?', 2, '1776', '1789', '1812', '1848', 2, 2, '46862712f78986debcf2de47dbeda007'),
(22, 'Historian perusteet II', 'Mik? kaupunki oli Rooman valtakunnan keskus?', 2, 'Rooma', 'Ateena', 'Aleksandria', 'Karthago', 1, 2, '46862712f78986debcf2de47dbeda007'),
(23, 'Englannin perusteet I', 'Mik? on verbin go mennyt aikamuoto?', 3, 'goed', 'went', 'gone', 'goes', 2, 2, '298dfae520cafc76911da564aac9b2e4'),
(24, 'Englannin perusteet I', 'Mik? on sanan child monikko?', 3, 'childs', 'childes', 'children', 'childrens', 3, 2, '298dfae520cafc76911da564aac9b2e4'),
(25, 'Englannin perusteet I', 'Mik? on sanan early vastakohta?', 3, 'fast', 'late', 'soon', 'short', 2, 2, '298dfae520cafc76911da564aac9b2e4'),
(26, 'Englannin perusteet II', 'T?ydenn? lause: She ___ a student.', 3, 'am', 'is', 'are', 'be', 2, 2, '46159a89da235e21816258f144fe4259'),
(27, 'Englannin perusteet II', 'Mit? apple tarkoittaa suomeksi?', 3, 'p??ryn?', 'omena', 'luumu', 'kirsikka', 2, 2, '46159a89da235e21816258f144fe4259'),
(28, 'Englannin perusteet II', 'Mik? on sanan tall komparatiivi?', 3, 'tallest', 'taller', 'more tall', 'tallier', 2, 2, '46159a89da235e21816258f144fe4259'),
(29, 'Biologian perusteet I', 'Mill? nimell? kutsutaan kasvien sokerin tuottamista valon avulla?', 4, 'Fotosynteesi', 'Soluhengitys', 'Haihtuminen', 'K?yminen', 1, 2, '12233920b89008ca55c3a1de71e34056'),
(30, 'Biologian perusteet I', 'Mik? elin pumppaa verta kehossa?', 4, 'keuhkot', 'maksa', 'syd?n', 'munuaiset', 3, 2, '12233920b89008ca55c3a1de71e34056'),
(31, 'Biologian perusteet I', 'Mik? n?ist? on nis?k?s?', 4, 'sammakko', 'hauki', 'varpunen', 'lepakko', 4, 2, '12233920b89008ca55c3a1de71e34056'),
(32, 'Biologian perusteet II', 'Miss? tumallisen solun perint?aineksesta sijaitsee suurin osa?', 4, 'tumassa', 'solukalvossa', 'ribosomissa', 'solulimassa', 1, 2, '9451b99d314d0c087a5b5544a5bb153e'),
(33, 'Biologian perusteet II', 'Mik? on keuhkojen t?rkein teht?v??', 4, 'kaasujen vaihto', 'ruoansulatus', 'veren tuotanto', 'hormonien tuotanto', 1, 2, '9451b99d314d0c087a5b5544a5bb153e'),
(34, 'Biologian perusteet II', 'Mik? aine antaa kasveille vihre?n v?rin?', 4, 'klorofylli', 'hemoglobiini', 'melaniini', 'keratiini', 1, 2, '9451b99d314d0c087a5b5544a5bb153e'),
(44, 'Äidinkielen perusteet II', 'Mitä adjektiivi ilmaisee?', 5, 'ominaisuutta', 'tekemistä', 'paikkaa', 'lukumäärää', 1, 2, '934e3d597d30495a0b8a221b108dfe31'),
(45, 'Äidinkielen perusteet II', 'Mikä näistä on pronomini?', 5, 'hän', 'pöytä', 'juosta', 'vihreä', 1, 2, '934e3d597d30495a0b8a221b108dfe31'),
(46, 'Äidinkielen perusteet II', 'Mikä virke alkaa oikein isolla alkukirjaimella?', 5, 'Helsinki on Suomen pääkaupunki.', 'helsinki on Suomen pääkaupunki.', 'Helsinki on suomen pääkaupunki.', 'helsinki on suomen pääkaupunki.', 1, 2, '934e3d597d30495a0b8a221b108dfe31'),
(50, 'Äidinkielen perusteet I', 'Mikä on lauseen \"Koira juoksee pihalla.\" subjekti?', 5, 'juoksee', 'koira', 'pihalla', 'lause', 2, 2, '2dbaa076a2d4ca3fc65f87af3db9ef42'),
(51, 'Äidinkielen perusteet I', 'Mikä on sanan iloinen synonyymi?', 5, 'riemuisa', 'vihainen', 'väsynyt', 'hiljainen', 1, 2, '2dbaa076a2d4ca3fc65f87af3db9ef42'),
(52, 'Äidinkielen perusteet I', 'Mikä merkki päättää tavallisen väitelauseen?', 5, 'piste', 'pilkku', 'kysymysmerkki', 'kaksoispiste', 1, 2, '2dbaa076a2d4ca3fc65f87af3db9ef42');

-- --------------------------------------------------------

--
-- Rakenne taululle `VisaTulokset`
--

CREATE TABLE `VisaTulokset` (
  `tulosID` int UNSIGNED NOT NULL,
  `UserID` int NOT NULL,
  `VisaTunniste` char(32) NOT NULL,
  `Oikeita` int UNSIGNED NOT NULL,
  `Kysymyksia` int UNSIGNED NOT NULL,
  `Tehty` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Vedos taulusta `VisaTulokset`
--

INSERT INTO `VisaTulokset` (`tulosID`, `UserID`, `VisaTunniste`, `Oikeita`, `Kysymyksia`, `Tehty`) VALUES
(2, 2, '29076d7e7178b5a91b08ad9114742f4f', 1, 1, '2026-11-30 11:15:13'),
(3, 2, '24ea02100269e5cbb181396c3a991948', 2, 2, '2026-11-30 11:16:38'),
(4, 2, '4ca1c966d0dc18bd4af0f7fc9789ced9', 0, 3, '2026-12-01 06:41:15'),
(5, 2, '2dbaa076a2d4ca3fc65f87af3db9ef42', 3, 3, '2026-12-01 06:41:40'),
(6, 2, '934e3d597d30495a0b8a221b108dfe31', 2, 3, '2026-12-01 08:05:24');

--
-- Indexes for dumped tables
--

--
-- Indeksit taulukolle `Kategoriat`
--
ALTER TABLE `Kategoriat`
  ADD PRIMARY KEY (`kategoriaID`);

--
-- Indeksit taulukolle `kayttajat`
--
ALTER TABLE `kayttajat`
  ADD PRIMARY KEY (`UserID`),
  ADD KEY `VisaID` (`VisaID`);

--
-- Indeksit taulukolle `Tietovisat`
--
ALTER TABLE `Tietovisat`
  ADD PRIMARY KEY (`visaID`),
  ADD KEY `kategoriaID` (`kategoriaID`),
  ADD KEY `idx_tietovisat_omistaja` (`OmistajaID`,`VisaTunniste`);

--
-- Indeksit taulukolle `VisaTulokset`
--
ALTER TABLE `VisaTulokset`
  ADD PRIMARY KEY (`tulosID`),
  ADD KEY `idx_visatulokset_kayttaja_visa` (`UserID`,`VisaTunniste`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Kategoriat`
--
ALTER TABLE `Kategoriat`
  MODIFY `kategoriaID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `kayttajat`
--
ALTER TABLE `kayttajat`
  MODIFY `UserID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `Tietovisat`
--
ALTER TABLE `Tietovisat`
  MODIFY `visaID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `VisaTulokset`
--
ALTER TABLE `VisaTulokset`
  MODIFY `tulosID` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Rajoitteet vedostauluille
--

--
-- Rajoitteet taululle `kayttajat`
--
ALTER TABLE `kayttajat`
  ADD CONSTRAINT `kayttajat_ibfk_1` FOREIGN KEY (`VisaID`) REFERENCES `Tietovisat` (`visaID`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Rajoitteet taululle `Tietovisat`
--
ALTER TABLE `Tietovisat`
  ADD CONSTRAINT `fk_tietovisat_omistaja` FOREIGN KEY (`OmistajaID`) REFERENCES `kayttajat` (`UserID`) ON DELETE SET NULL,
  ADD CONSTRAINT `Tietovisat_ibfk_1` FOREIGN KEY (`kategoriaID`) REFERENCES `Kategoriat` (`kategoriaID`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Rajoitteet taululle `VisaTulokset`
--
ALTER TABLE `VisaTulokset`
  ADD CONSTRAINT `fk_visatulokset_kayttaja` FOREIGN KEY (`UserID`) REFERENCES `kayttajat` (`UserID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
