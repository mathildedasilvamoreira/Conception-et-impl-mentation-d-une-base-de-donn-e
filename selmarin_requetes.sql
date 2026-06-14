-- 1. Quantité totale produite par produit
SELECT numPdt, SUM(qteEnt) AS total_tonnes
FROM ENTREE
GROUP BY numPdt;

-- 2. Moyenne de production par saunier
SELECT numSau, AVG(qteEnt) AS moyenne_production
FROM ENTREE
GROUP BY numSau;

-- 3. Clients ayant acheté plus de 100 tonnes
SELECT s.numCli, SUM(c.qteSort_t_) AS total_ventes
FROM CONCERNER c
JOIN SORTIE s ON c.numSort = s.numSort
GROUP BY s.numCli
HAVING total_ventes > 100;

-- 4. CLient qui n'a jamais acheter
SELECT numCli FROM CLIENT
WHERE numCli NOT IN (
    SELECT DISTINCT s.numCli
    FROM SORTIE s
    JOIN CONCERNER c ON s.numSort = c.numSort
);

-- 5. Prix moyen de vente par produit en 2023
SELECT numPdt, AVG(Prix_de_vente_Tonne) AS prix_moyen_vente
FROM VENDRE
WHERE annee = 2023
GROUP BY numPdt;

-- 6. Insertion d’un nouveau client
INSERT INTO CLIENT VALUES (12, 'Seletriz', 'MERLIN', 'Poitiers');

-- 7. Mise à jour de la ville d’un client
UPDATE CLIENT
SET villeCli = 'ROCHEFORT'
WHERE numCli = 2;

-- 8. Suppression d’un client test
DELETE FROM CLIENT
WHERE nomCli = 'Seletriz';

-- 9. Création d’une vue des ventes par client
CREATE VIEW VentesParClient AS
SELECT s.numCli, SUM(c.qteSort_t_) AS total_ventes
FROM CONCERNER c
JOIN SORTIE s ON s.numSort = c.numSort
GROUP BY s.numCli;

-- 10. Consultation de la vue des clients ayant acheté plus de 50 tonnes
SELECT * FROM VentesParClient
WHERE total_ventes > 50;
