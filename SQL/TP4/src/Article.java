public class Article{
    private int reference;
    
    private String libelle;

    private Double prix; 

    public Article(int reference, String libelle, Double prix){
        this.reference = reference;
        this.libelle = libelle;
        this.prix=prix;
    }

    public int getReference(){
        return this.reference;
    }

    public String getLibelle(){
        return this.libelle;
    }

    public Double getPrix(){
        return this.prix;
    }

    @Override
    public String toString(){
        return "Référence : " + this.reference + " Libellé : " + this.libelle + " Prix : " + this.prix;
    }  

}