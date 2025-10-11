public class Stocker{

    private int quantite;


    public Stocker(int quantite){
        this.quantite = quantite;
    }
    public int getQuantite(){
        return this.quantite;
    }
    
    @Override
    public String toString(){
        return "Quantité : " + this.quantite;   
    }
}