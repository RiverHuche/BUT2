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

--(d) Afficher les occupants qui ont r´eserv´e la salle des fˆetes et la salle info.--
select idO, nom 
    from OCCUPANT NATURAL JOIN RESERVER 
    where nomSalle = 'SalleB'
    intersect
    select idO, nom 
    from OCCUPANT NATURAL JOIN RESERVER 
    where nomSalle = 'SalleC';

--(e) Afficher les occupants qui ont r´eserv´e la salle des fˆetes mais pas la salle info.--
select idO, nom 
    from OCCUPANT NATURAL JOIN RESERVER 
    where nomSalle = 'SalleC'
    except
    select idO, nom 
    from OCCUPANT NATURAL JOIN RESERVER 
    where nomSalle = 'SalleB';


--(f) Afficher la salle qui a la plus grande capacit´e.--
select nomSalle from SALLE
    where capacite in (
        SELECT max(capacite) from
        SALLE
    )
group by nomSalle;

--(g) Afficher la dur´ee totale r´eserv´ee pour chaque salle par mois.--
with vue as(
    select nomSalle, sum(duree) as dure
)

select nomSalle, dure, MONTH(dateR)
    from RESERVER NATURAL JOIN vue
group by nomSalle;

--(h) Afficher les occupants qui ont d´ej`a r´eserv´e toutes les salles au moins une fois.--

SELECT idO, nom
FROM OCCUPANT 
JOIN RESERVER r ON idO = idO
GROUP BY idO, nom
HAVING COUNT(DISTINCT nomSalle) = (SELECT COUNT(*) FROM SALLE);


delimiter |
create or replace procedure afficherQ5c() 
begin
    declare res varchar(500) default '';
    declare nomE varchar(42);
    declare codeE int;
    declare departementE varchar(42);
    declare deptPrec varchar(42);
    declare nbE int;
    declare fini boolean default false;
    declare lesEntrepots cursor for
        select nom,code,departement
        from ENTREPOT 
        order by departement; 
    declare continue handler for not found set fini = true;
    open lesEntrepots;
    set deptPrec ='';
    set nbE = 0;
    while not fini do 
        fetch lesEntrepots into nomE,codeE,departementE;

        if not fini then
            if (deptPrec !='' and deptPrec!=departementE) then
             set res = concat(res, '****** il y a', nbE, 'entrepots');
             set nbE =0;
            end if;
            set deptPrec = departementE;
            set nbE = nbE +1;
            set res = concat(res,'entrepot code', codeE, 'nom', nomE,'dans',departementE)
        end if;
    end while;
    close lesEntrepots;
    if nbE != 0 then
        set res = concat(res, '***** il y a', nbE,'entrepots dans', departementE)
    end if;
    select res;
end |
delimiter ; 

call afficherQ5c();
