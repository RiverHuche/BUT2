--(a) Afficher l’ensemble des occupants avec leur type.--
SELECT idO, nom, typeO FROM OCCUPANT;

--(b) Afficher toutes les salles qui ont le type ”Association”.--
SELECT nomSalle 
    from SALLE NATURAL JOIN ACCUEILLIR
    where typeO = "Association";


--(c) Afficher les occupants qui ont r´eserv´e la salle des fˆetes ou la salle info.--
select idO, nom 
    from OCCUPANT NATURAL JOIN RESERVER 
    where nomSalle = 'SalleB' or nomSalle ='SalleC';

--ou alors faire un UNION--

--(d) Afficher les occupants qui ont r´eserv´e la salle des fˆetes et la salle info.--
select idO, nom 
    from OCCUPANT NATURAL JOIN RESERVER 
    where nomSalle = 'SalleB'
    intersect
    select idO, nom 
    from OCCUPANT NATURAL JOIN RESERVER 
    where nomSalle = 'SalleC';

--ou utiliser and in (requete) ou and EXISTS (quand il y a un exists il faut lier les 2 requêtes o1, o2)

--(e) Afficher les occupants qui ont r´eserv´e la salle des fˆetes mais pas la salle info.--
select idO, nom 
    from OCCUPANT NATURAL JOIN RESERVER 
    where nomSalle = 'SalleC'
    except
    select idO, nom 
    from OCCUPANT NATURAL JOIN RESERVER 
    where nomSalle = 'SalleB';

--and ido not in(..)-


--(f) Afficher la salle qui a la plus grande capacit´e.--
select nomSalle from SALLE
    where capacite in (
        SELECT max(capacite) from
        SALLE
    )
group by nomSalle;

--(g) Afficher la dur´ee totale r´eserv´ee pour chaque salle par mois.--
select nomSalle, MONTHNAME(jma) as mois, sum(duree) as totale
    from RESERVER natural join SALLE
    group by nomSalle, MONTHNALE(jma)
--(h) Afficher les occupants qui ont d´ej`a r´eserv´e toutes les salles au moins une fois.--

select * 
from OCCUPANT
where not exists(select idSalle from SALLE
                EXCEPT
                select ids from RESERVER where RESERVER.idO = OCCUPANT.ido);

--la requete entre () va calculer toutes les salles qui n'ont pas étaient réservées par cet occupant.

--ou alors--

select ido, count( distinct idSalle)
from OCCUPANT natural join RESERVER
group by idc
having count(distinct idSalle) = (select count(*) from SALLE);

--having count c'est un peu le where quand ya un group by, on l'applique apres le group by et en combinaison avec les agrégations--