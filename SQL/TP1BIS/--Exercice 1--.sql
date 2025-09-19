--Exercice 1--

--insert into ACCUEILLIR (nomSalle,typeO) values (SalleB,Entreprise)--

--insert into OCCUPANT (idO,nom,carac,typeo) values (1,Rolland,Etudiant,Entreprise)--

--insert into TYPE (typeO) values ("type existant")--

--même chose--

--insert une réservation en mettant un idO qui n'existe pas--

--pareil--

--check reserver check(duree + heuredebut <= 24) on le rajoute dans reserver (duree)--

--tester avc un insert -> la contrainte ne marche pas donc on fait un trigger--

--tester d'inserer une heure qui n'est pas entière et ça arrondie--

--ça fonctionne par défaut, il y a un null donc on rajoute "nbPers NOT NULL" on peut l'ajouter pour capacité aussi--

--insert dans reserver et on dépasse la capacite et on peut pas faire de check, alors on fait un trigger--

