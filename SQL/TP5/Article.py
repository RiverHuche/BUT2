class Article:

    def __init__(self,reference : int, libelle : str, prix : float):
        self.reference = reference
        self.libelle = libelle
        self.prix = prix

    def __str__(self):
        return str(self.reference) +""+self.libelle+""+ str(self.prix)
    
    
