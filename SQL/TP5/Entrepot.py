class Entrepot:

    def __init__(self, code, nom, departement):
        self.code = code
        self.nom= nom
        self.departement = departement

    def __str__(self):
        return str(self.code) +""+self.nom+""+ str(self.departement)
    
    
