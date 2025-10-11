-- pour tester les index
-- creation d'une table utilisateurs
DROP TABLE utilisateurs;

CREATE TABLE utilisateurs (
	id INT AUTO_INCREMENT PRIMARY KEY,
	nom VARCHAR(50),
	email VARCHAR(100),
	date_inscription DATETIME
);

-- pour inserer nbmax valeurs dans cette table attention pour 10000 c'est long!
DELIMITER //
CREATE PROCEDURE inserer_utilisateurs(nbmax int)
BEGIN
    DECLARE i INT DEFAULT 0;
    WHILE i < nbmax DO
        INSERT INTO utilisateurs(nom, email, date_inscription)
        VALUES (
            CONCAT('Nom', FLOOR(1 + RAND() * 1000)),
            CONCAT('email', FLOOR(1 + RAND() * 1000), '@exemple.com'),
            DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 365) DAY)
        );
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

-- Exécution
CALL inserer_utilisateurs(5000);

-- pour mesurer le temps 
SET profiling = 1;  -- active le profiling pour la session

-- executer une requete sans index
SELECT * FROM utilisateurs WHERE email = 'email1234@exemple.com';


-- afficher le temps
show profile;
/* +------+---------+-----------------------+---------------------+
| id   | nom     | email                 | date_inscription    |
+------+---------+-----------------------+---------------------+
| 1362 | Nom1234 | email1234@exemple.com | 2024-12-23 15:32:51 |
+------+---------+-----------------------+---------------------+
1 row in set (0,004 sec) */

/* MariaDB [DBchabin]> SHOW PROFILE;
+------------------------+----------+
| Status                 | Duration |
+------------------------+----------+
| Starting               | 0.000110 |
| checking permissions   | 0.000011 |
| Opening tables         | 0.000039 |
| After opening tables   | 0.000016 |
| System lock            | 0.000008 |
| table lock             | 0.000010 |
| init                   | 0.000051 |
| Optimizing             | 0.000041 |
| Statistics             | 0.000051 |
| Preparing              | 0.000039 |
| Executing              | 0.000005 |
| Sending data           | 0.002507 |  <--- c'est ce temps qui est long
| End of update loop     | 0.000009 |
| Query end              | 0.000005 |
| Commit                 | 0.000006 |
| Query end              | 0.000004 |
| closing tables         | 0.000005 |
| Unlocking tables       | 0.000004 |
| closing tables         | 0.000005 |
| Query end              | 0.000006 |
| Starting cleanup       | 0.000004 |
| Freeing items          | 0.000008 |
| Updating status        | 0.000044 |
| Reset for next command | 0.000013 |
+------------------------+----------+
24 rows in set (0,001 sec)
 */
-- a ajoute un index sur email
CREATE INDEX idx_email ON utilisateurs(email);

SELECT * FROM utilisateurs WHERE email = 'email567@exemple.com';
/* +-----+--------+----------------------+---------------------+
| id  | nom    | email                | date_inscription    |
+-----+--------+----------------------+---------------------+
| 695 | Nom567 | email567@exemple.com | 2025-09-10 15:32:30 |
+-----+--------+----------------------+---------------------+
1 row in set (0,002 sec)
 */
/* MariaDB [DBchabin]> SHOW PROFILE;
+------------------------+----------+
| Status                 | Duration |
+------------------------+----------+
| Starting               | 0.000086 |
| checking permissions   | 0.000011 |
| Opening tables         | 0.000373 |
| After opening tables   | 0.000010 |
| System lock            | 0.000006 |
| table lock             | 0.000011 |
| Opening tables         | 0.000027 |
| After opening tables   | 0.000006 |
| System lock            | 0.000006 |
| table lock             | 0.000043 |
| Unlocking tables       | 0.000008 |
| closing tables         | 0.000015 |
| init                   | 0.000041 |
| Optimizing             | 0.000041 |
| Statistics             | 0.000180 |
| Preparing              | 0.000033 |
| Executing              | 0.000006 |
| Sending data           | 0.000054 |  <--- on a gagné bcp de temps
| End of update loop     | 0.000008 |
| Query end              | 0.000005 |
| Commit                 | 0.000006 |
| Query end              | 0.000004 |
| closing tables         | 0.000004 |
| Unlocking tables       | 0.000004 |
| closing tables         | 0.000005 |
| Query end              | 0.000006 |
| Starting cleanup       | 0.000004 |
| Freeing items          | 0.000007 |
| Updating status        | 0.000037 |
| Reset for next command | 0.000006 |
+------------------------+----------+
30 rows in set (0,001 sec)
 */
-- effacer la table utilisateurs
DROP TABLE utilisateurs;

