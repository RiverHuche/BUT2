import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EntrepotBD{
    Connection co;

    public EntrepotBD(Connection co){
        this.co = co;
    }

    public int getRefMax() throws SQLException{
        int maxRef = 0;
        Statement s = co.createStatement();
        ResultSet rs = s.executeQuery("select max(reference) from ARTICLE;");
        if (rs.next()){
            maxRef = rs.getInt(1);
        }
        rs.close();
        return maxRef;
    }

    public Article getRef(int ref) throws SQLException{
        
        PreparedStatement ps = co.prepareStatement("select reference,libelle,prix from ARTICLE where reference= ?");
        ps.setInt(1,ref);
        ResultSet rs = ps.executeQuery();
        String libelle = null;
        Double prix = null;
        if (rs.next()){
            libelle = rs.getString("libelle");
            prix = rs.getDouble("prix");
        }
        Article res = new Article(ref,libelle,prix);
        rs.close();
        return res;
    }


    public int getArticlemax() throws SQLException{
        int maxRef = 0;
        Statement s = co.createStatement();
        ResultSet rs = s.executeQuery("select max(reference) from ARTICLE;");
        if (rs.next()){
            maxRef = rs.getInt(1);
        }
        rs.close();
        return maxRef;
    }

    public List<Article> listeArticle() throws SQLException{
        Statement s = co.createStatement();
        ResultSet rs = s.executeQuery("select reference, libelle, prix from ARTICLE");
        List<Article> res = new ArrayList<>();
        while(rs.next()){
            Article a = new Article(rs.getInt("reference"),rs.getString("libelle"),rs.getDouble("prix"));
            res.add(a);
        }
        rs.close();
        return res;
    }


    public List<Entrepot> listeEntrepot() throws SQLException{
        Statement s = co.createStatement();
        ResultSet rs = s.executeQuery("select code, nom, departement from Entrepot");
        List<Entrepot> lesEntrepots = new ArrayList<>();
        while (rs.next()){
            Entrepot e = new Entrepot(rs.getInt("code"),rs.getString("nom"),rs.getString("department"));
            lesEntrepots.add(e);
        }
        rs.close();
        return lesEntrepots;
    } 

    public void afficherEntrepot() throws SQLException{
        int code;
        String nom;
        String departementPrec ="";
        String departementCourant;
        int compteur = 0;
        Statement statement = co.createStatement();
        ResultSet rs = statement.executeQuery("select * from ENTREPOT order by departement");
        while (rs.next());
            departementCourant = rs.getString("departement");
            code = rs.getInt("code");
            nom = rs.getString("nom");
            if (!departementPrec.equals(departementCourant)){


            }

    



    }

    public void majArticle(Article a) throws SQLException{
        int ref = a.getReference();
        String lib = a.getLibelle();
        String 
    }
        
    



}