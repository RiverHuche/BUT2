import sqlalchemy 
from sqlalchemy import create_engine
from sqlalchemy import text
from Article import *
from Entrepot import *

# pour avoir sqlalchemy :
# sudo apt-get update 
# sudo apt-get install python3-sqlalchemy
# pip3 install mysql-connector-python

import getpass  # pour faire la lecture cachée d'un mot de passe

def ouvrir_connexion(user,passwd,host,database):
    """
    ouverture d'une connexion MySQL
    paramètres:
       user     (str) le login MySQL de l'utilsateur
       passwd   (str) le mot de passe MySQL de l'utilisateur
       host     (str) le nom ou l'adresse IP de la machine hébergeant le serveur MySQL
       database (str) le nom de la base de données à utiliser
    résultat: l'objet qui gère le connection MySQL si tout s'est bien passé
    """
    try:
        #creation de l'objet gérant les interactions avec le serveur de BD
        engine=sqlalchemy.create_engine('mysql://'+user+':'+passwd+'@'+host+'/'+database)
        #creation de la connexion
        cnx = engine.connect()
    except Exception as err:
        print(err)
        raise err
    print("connexion réussie")
    return cnx


def max_id_art(cnx):
    res = cnx.execute(text("select max(reference) from ARTICLE"))
    (nb,) = res.first()
    print(nb)
    return nb

def retourne_article(cnx, ref):
    res = cnx.execute(text("select * from ARTICLE where reference = %d" % ref))
    ligne = res.first()
    if ligne is not None:
        reference, libelle, prix = ligne
        article = Article(reference,libelle,prix)
        return article

def obtenir_plus_id(cnx):
    maxId = max_id_art(cnx)
    res = retourne_article(cnx,maxId)
    print(res)
    return res

def lite_articles(cnx):
    res = cnx.execute(text("select * from ARTICLE"))
    listeArticle = []
    for (reference,libelle,prix) in res:
        article = Article(reference,libelle,prix)
        listeArticle.append(article.__str__())
    return listeArticle


def liste_entrepot(cnx):
    depPrec = ""
    compteur = 0
    res = cnx.execute(text("select * from ENTREPOT order by departement"))
    for (code,nom,departement) in res:
        if (depPrec != departement and depPrec != ""):
            print("Il y a %d dans le departement %s" %(compteur, depPrec))
            compteur = 0
        print(Entrepot(code,nom,departement))
        depPrec = departement
        compteur = compteur+1
    if (compteur != 0):
        print("Il y a %d dans le departement %s" %(compteur, depPrec))

def article(cnx,reference):
    res = cnx.execute(text("select code,nom,entrepot,departement,quantite from STOCKER natural join ENTREPOT where reference = %d" % reference))
    print("article %d disponibles dans les entrepots suivants :" % reference)
    for (code, nom, departement, quantite) in res:
        print(str(Entrepot(code,nom,departement)) + "quantite : "+str(quantite))

def articles_dispo_entrepot(cnx,code):
    res = cnx.execute(text("select reference, libelle ,prix ,quantite from STOCKER natural join ARTICLE where code = %d" % code))
    print("Articles disponibles dans l'entrepot %d" % code)
    for(reference, libelle, prix, quantite) in res:
        print(str(Article(reference,libelle,prix))+"quantite:"+str(quantite))
    
def valeur_entrepot(cnx,code):
    


if __name__ == "__main__":
    login="huche"
    passwd="huche"
    serveur="servinfo-maria"
    bd="DBhuche"
    cnx=ouvrir_connexion(login,passwd,serveur,bd)
    # ici l'appel des procédures et fonctions
    lol = max_id_art(cnx)
    ok = retourne_article(cnx,1)
    print(ok)
    oe = obtenir_plus_id(cnx)
    oui = lite_articles(cnx)
    print(oui)
    non = liste_entrepot(cnx)
    cnx.close()



"crire une fonction qui prend en param`etre un num´ero et retourne l’article de la basede donn´ees qui a ce num´ero."

