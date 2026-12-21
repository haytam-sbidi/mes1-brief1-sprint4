-- Mise en situation : écrire vos requêtes ci-dessous.

-- Partie 1 

ALTER TABLE tournois 
ADD COLUMN capacite_max INT NOT NULL DEFAULT (32) CHECK (capacite_max >= 0);

SELECT tournois WHERE id = 1
UPDATE tournois SET capacite_max = 64 WHERE id = 1;

-- Partie 2 

INSERT INTO tournois (nom,jeu_id,ville,date_tournoi,prize_pool,statut)
VALUES (valoing,1,Marrakech,2026-10-15,8000,a_venir);

INSERT INTO inscriptions (joueur_id,tournoi_id)
VALUES (3,9),
VALUES (4,9);

SELECT prize_pool FROM tournois 
UPDATE tournois SET prize_pool = (prize_pool * 120 / 100);

SELECT * FROM inscriptions WHERE joueur_id = 3 AND tournoi_id = 9 
DELETE FROM inscriptions WHERE joueur_id = 3 AND tournoi_id = 9;

-- Partie 3 

SELECT * FROM joueurs WHERE pseudo LIKE '%A%';

SELECT * FROM tournois WHERE prize_pool >= 3000 AND prize_pool <= 1000;

SELECT * FROM tournois ORDER BY prize_pool DES LIMIT 3;

SELECT AVG(prize_pool) FROM tournois;

SELECT COUNT(*) FROM tournois WHERE statut = 'a_venir';
SELECT COUNT(*) FROM tournois WHERE statut = 'termine';
SELECT COUNT(*) FROM tournois WHERE statut = 'en_cours';