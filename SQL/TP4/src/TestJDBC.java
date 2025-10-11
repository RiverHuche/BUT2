import java.sql.*;

public class TestJDBC {
    ConnexionMySQL connexion;

    public static void main(String[] args){
        ConnexionMySQL co;
        String loginMySQL="huche";
        String mdpMySQL="huche";
        String nomServeur = "servinfo-maria";
        String nomBase = "DB" + loginMySQL;
        co = new ConnexionMySQL(nomServeur, nomBase, loginMySQL, mdpMySQL);
        if(co.getConnecte()){
            System.out.println("La connexion c'est bien passée");
            Connection connex = co.getConnexion();
            EntrepotBD entrbd = new EntrepotBD(connex);
            try{
                System.out.println(entrbd.getArticlemax());
                System.out.println(entrbd.listeArticle());
                System.out.println(entrbd.getRef(2));
                System.out.println(entrbd.getRefMax());
            }
            catch(SQLException e){
                System.out.println("il y a une erreur");
            }
        }
        else{
            System.out.println("La connexion à votre BD ne n'est pas faite");
        }
    }
}