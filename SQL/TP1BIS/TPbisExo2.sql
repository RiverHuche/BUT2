select * from RESERVER 
    where heuredeb + duree >= 24;

select * from RESERVER natural join SALLE
    where nbPersonne > capacite;

select * from RESERVER natural join OCCUPANT natural join SALLE S1
    where OCCUPANT.typeO not in(
        select typeO
        from ACCUEILLIR natural join SALLE S2
        where S1.idSalle = S2.idSalle
    );

select *
FROM RESERVER.R1, RESERVER.R2
where R1.idSalle=R2.idSalle and
    R1.idO != R2.idO and
    R1.dateR=R2.dateR and
    R1.heuredeb < R2.heuredeb and
    (R1.heuredeb+R1.duree)>R2.heuredeb;

