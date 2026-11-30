INSERT INTO Tietovisat (VisaNimi, Kysymys, kategoriaID, Vastaus1, Vastaus2, Vastaus3, Vastaus4, OikeaVastaus, OmistajaID, VisaTunniste)
SELECT 'Matematiikan perusteet I', q.Kysymys, 1, q.Vastaus1, q.Vastaus2, q.Vastaus3, q.Vastaus4, q.OikeaVastaus, j.UserID, MD5('seed-math-01')
FROM (
    SELECT 'Laske 7 + 5.' AS Kysymys, '10' AS Vastaus1, '11' AS Vastaus2, '12' AS Vastaus3, '13' AS Vastaus4, 3 AS OikeaVastaus
    UNION ALL SELECT 'Mikä on 9 × 4?', '32', '36', '40', '45', 2
    UNION ALL SELECT 'Laske 24 ÷ 6.', '3', '4', '5', '6', 2
) q
JOIN kayttajat j ON j.Nimi = 'jussi'
WHERE NOT EXISTS (SELECT 1 FROM Tietovisat t WHERE t.VisaTunniste = MD5('seed-math-01'));

INSERT INTO Tietovisat (VisaNimi, Kysymys, kategoriaID, Vastaus1, Vastaus2, Vastaus3, Vastaus4, OikeaVastaus, OmistajaID, VisaTunniste)
SELECT 'Matematiikan perusteet II', q.Kysymys, 1, q.Vastaus1, q.Vastaus2, q.Vastaus3, q.Vastaus4, q.OikeaVastaus, j.UserID, MD5('seed-math-02')
FROM (
    SELECT 'Mikä desimaaliluku vastaa murtolukua 3/4?' AS Kysymys, '0,25' AS Vastaus1, '0,5' AS Vastaus2, '0,75' AS Vastaus3, '1' AS Vastaus4, 3 AS OikeaVastaus
    UNION ALL SELECT 'Neliön sivu on 5 cm. Mikä on sen piiri?', '10 cm', '15 cm', '20 cm', '25 cm', 3
    UNION ALL SELECT 'Mikä on 2 potenssiin 3?', '6', '8', '9', '12', 2
) q
JOIN kayttajat j ON j.Nimi = 'jussi'
WHERE NOT EXISTS (SELECT 1 FROM Tietovisat t WHERE t.VisaTunniste = MD5('seed-math-02'));

INSERT INTO Tietovisat (VisaNimi, Kysymys, kategoriaID, Vastaus1, Vastaus2, Vastaus3, Vastaus4, OikeaVastaus, OmistajaID, VisaTunniste)
SELECT 'Historian perusteet I', q.Kysymys, 2, q.Vastaus1, q.Vastaus2, q.Vastaus3, q.Vastaus4, q.OikeaVastaus, j.UserID, MD5('seed-history-01')
FROM (
    SELECT 'Minä vuonna Suomi itsenäistyi?' AS Kysymys, '1917' AS Vastaus1, '1918' AS Vastaus2, '1920' AS Vastaus3, '1905' AS Vastaus4, 1 AS OikeaVastaus
    UNION ALL SELECT 'Minkä joen varrella muinainen Egypti kehittyi?', 'Niili', 'Tigris', 'Tonava', 'Seine', 1
    UNION ALL SELECT 'Minä vuonna toinen maailmansota päättyi?', '1943', '1944', '1945', '1946', 3
) q
JOIN kayttajat j ON j.Nimi = 'jussi'
WHERE NOT EXISTS (SELECT 1 FROM Tietovisat t WHERE t.VisaTunniste = MD5('seed-history-01'));

INSERT INTO Tietovisat (VisaNimi, Kysymys, kategoriaID, Vastaus1, Vastaus2, Vastaus3, Vastaus4, OikeaVastaus, OmistajaID, VisaTunniste)
SELECT 'Historian perusteet II', q.Kysymys, 2, q.Vastaus1, q.Vastaus2, q.Vastaus3, q.Vastaus4, q.OikeaVastaus, j.UserID, MD5('seed-history-02')
FROM (
    SELECT 'Kuka oli Suomen ensimmäinen presidentti?' AS Kysymys, 'K. J. Ståhlberg' AS Vastaus1, 'C. G. E. Mannerheim' AS Vastaus2, 'Urho Kekkonen' AS Vastaus3, 'Risto Ryti' AS Vastaus4, 1 AS OikeaVastaus
    UNION ALL SELECT 'Minä vuonna Ranskan vallankumous alkoi?', '1776', '1789', '1812', '1848', 2
    UNION ALL SELECT 'Mikä kaupunki oli Rooman valtakunnan keskus?', 'Rooma', 'Ateena', 'Aleksandria', 'Karthago', 1
) q
JOIN kayttajat j ON j.Nimi = 'jussi'
WHERE NOT EXISTS (SELECT 1 FROM Tietovisat t WHERE t.VisaTunniste = MD5('seed-history-02'));

INSERT INTO Tietovisat (VisaNimi, Kysymys, kategoriaID, Vastaus1, Vastaus2, Vastaus3, Vastaus4, OikeaVastaus, OmistajaID, VisaTunniste)
SELECT 'Englannin perusteet I', q.Kysymys, 3, q.Vastaus1, q.Vastaus2, q.Vastaus3, q.Vastaus4, q.OikeaVastaus, j.UserID, MD5('seed-english-01')
FROM (
    SELECT 'Mikä on verbin go mennyt aikamuoto?' AS Kysymys, 'goed' AS Vastaus1, 'went' AS Vastaus2, 'gone' AS Vastaus3, 'goes' AS Vastaus4, 2 AS OikeaVastaus
    UNION ALL SELECT 'Mikä on sanan child monikko?', 'childs', 'childes', 'children', 'childrens', 3
    UNION ALL SELECT 'Mikä on sanan early vastakohta?', 'fast', 'late', 'soon', 'short', 2
) q
JOIN kayttajat j ON j.Nimi = 'jussi'
WHERE NOT EXISTS (SELECT 1 FROM Tietovisat t WHERE t.VisaTunniste = MD5('seed-english-01'));

INSERT INTO Tietovisat (VisaNimi, Kysymys, kategoriaID, Vastaus1, Vastaus2, Vastaus3, Vastaus4, OikeaVastaus, OmistajaID, VisaTunniste)
SELECT 'Englannin perusteet II', q.Kysymys, 3, q.Vastaus1, q.Vastaus2, q.Vastaus3, q.Vastaus4, q.OikeaVastaus, j.UserID, MD5('seed-english-02')
FROM (
    SELECT 'Täydennä lause: She ___ a student.' AS Kysymys, 'am' AS Vastaus1, 'is' AS Vastaus2, 'are' AS Vastaus3, 'be' AS Vastaus4, 2 AS OikeaVastaus
    UNION ALL SELECT 'Mitä apple tarkoittaa suomeksi?', 'päärynä', 'omena', 'luumu', 'kirsikka', 2
    UNION ALL SELECT 'Mikä on sanan tall komparatiivi?', 'tallest', 'taller', 'more tall', 'tallier', 2
) q
JOIN kayttajat j ON j.Nimi = 'jussi'
WHERE NOT EXISTS (SELECT 1 FROM Tietovisat t WHERE t.VisaTunniste = MD5('seed-english-02'));

INSERT INTO Tietovisat (VisaNimi, Kysymys, kategoriaID, Vastaus1, Vastaus2, Vastaus3, Vastaus4, OikeaVastaus, OmistajaID, VisaTunniste)
SELECT 'Biologian perusteet I', q.Kysymys, 4, q.Vastaus1, q.Vastaus2, q.Vastaus3, q.Vastaus4, q.OikeaVastaus, j.UserID, MD5('seed-biology-01')
FROM (
    SELECT 'Millä nimellä kutsutaan kasvien sokerin tuottamista valon avulla?' AS Kysymys, 'Fotosynteesi' AS Vastaus1, 'Soluhengitys' AS Vastaus2, 'Haihtuminen' AS Vastaus3, 'Käyminen' AS Vastaus4, 1 AS OikeaVastaus
    UNION ALL SELECT 'Mikä elin pumppaa verta kehossa?', 'keuhkot', 'maksa', 'sydän', 'munuaiset', 3
    UNION ALL SELECT 'Mikä näistä on nisäkäs?', 'sammakko', 'hauki', 'varpunen', 'lepakko', 4
) q
JOIN kayttajat j ON j.Nimi = 'jussi'
WHERE NOT EXISTS (SELECT 1 FROM Tietovisat t WHERE t.VisaTunniste = MD5('seed-biology-01'));

INSERT INTO Tietovisat (VisaNimi, Kysymys, kategoriaID, Vastaus1, Vastaus2, Vastaus3, Vastaus4, OikeaVastaus, OmistajaID, VisaTunniste)
SELECT 'Biologian perusteet II', q.Kysymys, 4, q.Vastaus1, q.Vastaus2, q.Vastaus3, q.Vastaus4, q.OikeaVastaus, j.UserID, MD5('seed-biology-02')
FROM (
    SELECT 'Missä tumallisen solun perintöaineksesta sijaitsee suurin osa?' AS Kysymys, 'tumassa' AS Vastaus1, 'solukalvossa' AS Vastaus2, 'ribosomissa' AS Vastaus3, 'solulimassa' AS Vastaus4, 1 AS OikeaVastaus
    UNION ALL SELECT 'Mikä on keuhkojen tärkein tehtävä?', 'kaasujen vaihto', 'ruoansulatus', 'veren tuotanto', 'hormonien tuotanto', 1
    UNION ALL SELECT 'Mikä aine antaa kasveille vihreän värin?', 'klorofylli', 'hemoglobiini', 'melaniini', 'keratiini', 1
) q
JOIN kayttajat j ON j.Nimi = 'jussi'
WHERE NOT EXISTS (SELECT 1 FROM Tietovisat t WHERE t.VisaTunniste = MD5('seed-biology-02'));

INSERT INTO Tietovisat (VisaNimi, Kysymys, kategoriaID, Vastaus1, Vastaus2, Vastaus3, Vastaus4, OikeaVastaus, OmistajaID, VisaTunniste)
SELECT 'Äidinkielen perusteet I', q.Kysymys, 5, q.Vastaus1, q.Vastaus2, q.Vastaus3, q.Vastaus4, q.OikeaVastaus, j.UserID, MD5('seed-native-01')
FROM (
    SELECT 'Mikä on lauseen "Koira juoksee pihalla." subjekti?' AS Kysymys, 'Koira' AS Vastaus1, 'juoksee' AS Vastaus2, 'pihalla' AS Vastaus3, 'lause' AS Vastaus4, 1 AS OikeaVastaus
    UNION ALL SELECT 'Mikä on sanan iloinen synonyymi?', 'riemuisa', 'vihainen', 'väsynyt', 'hiljainen', 1
    UNION ALL SELECT 'Mikä merkki päättää tavallisen väitelauseen?', 'piste', 'pilkku', 'kysymysmerkki', 'kaksoispiste', 1
) q
JOIN kayttajat j ON j.Nimi = 'jussi'
WHERE NOT EXISTS (SELECT 1 FROM Tietovisat t WHERE t.VisaTunniste = MD5('seed-native-01'));

INSERT INTO Tietovisat (VisaNimi, Kysymys, kategoriaID, Vastaus1, Vastaus2, Vastaus3, Vastaus4, OikeaVastaus, OmistajaID, VisaTunniste)
SELECT 'Äidinkielen perusteet II', q.Kysymys, 5, q.Vastaus1, q.Vastaus2, q.Vastaus3, q.Vastaus4, q.OikeaVastaus, j.UserID, MD5('seed-native-02')
FROM (
    SELECT 'Mitä adjektiivi ilmaisee?' AS Kysymys, 'ominaisuutta' AS Vastaus1, 'tekemistä' AS Vastaus2, 'paikkaa' AS Vastaus3, 'lukumäärää' AS Vastaus4, 1 AS OikeaVastaus
    UNION ALL SELECT 'Mikä näistä on pronomini?', 'hän', 'pöytä', 'juosta', 'vihreä', 1
    UNION ALL SELECT 'Mikä virke alkaa oikein isolla alkukirjaimella?', 'Helsinki on Suomen pääkaupunki.', 'helsinki on Suomen pääkaupunki.', 'Helsinki on suomen pääkaupunki.', 'helsinki on suomen pääkaupunki.', 1
) q
JOIN kayttajat j ON j.Nimi = 'jussi'
WHERE NOT EXISTS (SELECT 1 FROM Tietovisat t WHERE t.VisaTunniste = MD5('seed-native-02'));