import java.util.ArrayList;
import java.util.List;

public class Repertoire {

    private List<Employe> employes;

    private int index;

    public Repertoire(String nomFic){
        this.employes = new ArrayList<>();
    }

    public Object getEmployeCourant() {
        return this.employes;
    }

    public Object getIndex() {
        return this.index;
    }
    
    public void remove(int index) {
        this.employes.remove(index);
    }

    public void init() {
        this.index = -1;
    }

    public void add(Employe emp) {
        this.employes.add(emp);
    }

    

}
