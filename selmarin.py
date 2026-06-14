# -*- coding: utf-8 -*-
"""
Created on Mon Mar 24 09:57:40 2025

@author: mathi
"""

import csv
import mysql.connector
from datetime import datetime


# Connexion à la base de données
params = {"host": "localhost", "user": "root", "password": "", "database": "selmarinmds"}
def sauniers():
    try:
        with mysql.connector.connect(**params) as db:
            with db.cursor() as c:
                with open("saunier.csv", newline='', encoding="latin1") as saunier:
                    var1 = csv.reader(saunier, delimiter=';')
                    next(var1)  # sauter l'en-tête

                    lignes_inserees = 0
                    for ligne in var1:
                        requete = """
                            INSERT IGNORE INTO SAUNIER VALUES (%s, %s, %s, %s)
                        """
                        valeurs = (int(ligne[0]), ligne[1], ligne[2], ligne[3])
                        c.execute(requete, valeurs)
                        if c.rowcount > 0:
                            lignes_inserees += 1

                db.commit()
                print(f" SAUNIER importée : {lignes_inserees} ligne(s) insérée(s).")
    except Exception as e:
        print(f"Erreur globale : {e}")

    
def clients():
    try:
        with mysql.connector.connect(**params) as db:
            with db.cursor() as c:
                with open("client.csv", newline='', encoding="utf-8") as client:
                    Var2 = csv.reader(client, delimiter=';')
                    next(Var2)  # sauter l'en-tête

                    lignes_inserees = 0
                    for ligne in Var2:
                        requete = """
                            INSERT IGNORE INTO CLIENT VALUES (%s, %s, %s, %s)
                        """
                        valeurs = (int(ligne[0]), ligne[1], ligne[2], ligne[3])
                        c.execute(requete, valeurs)
                        if c.rowcount > 0:
                            lignes_inserees += 1

                db.commit()
                print(f"CLIENT importée : {lignes_inserees} ligne(s) insérée(s).")
    except Exception as e:
        print(f"Erreur globale : {e}")
        
def entrees():
    try:
        with mysql.connector.connect(**params) as db:
            with db.cursor() as c:
                with open("entree.csv", newline='', encoding="utf-8") as fichier:
                    lecteur = csv.reader(fichier, delimiter=';')
                    next(lecteur)  # sauter l'en-tête

                    lignes_inserees = 0
                    for ligne in lecteur:
                        requete = """
                            INSERT IGNORE INTO ENTREE VALUES (%s, %s, %s, %s, %s)
                        """
                        valeurs = (int(ligne[0]), ligne[1], int(ligne[2]), int(ligne[3]), int(ligne[4]))
                        c.execute(requete, valeurs)
                        if c.rowcount > 0:
                            lignes_inserees += 1

                db.commit()
                print(f"ENTREE importée : {lignes_inserees} ligne(s) insérée(s).")
    except Exception as e:
        print(f"Erreur globale : {e}")   
        
        
        
def sorties():
    try:
        with mysql.connector.connect(**params) as db:
            with db.cursor() as c:
                with open("sortie.csv", newline='', encoding="utf-8") as fichier:
                    lecteur = csv.reader(fichier, delimiter=';')
                    next(lecteur)  # sauter l'en-tête

                    lignes_inserees = 0
                    for ligne in lecteur:
                        try:
                            requete = """
                                INSERT IGNORE INTO SORTIE VALUES (%s, %s, %s)
                            """
                            valeurs = (int(ligne[0]), datetime.strptime(ligne[1], "%d/%m/%Y").date(), int(ligne[2]))
                            c.execute(requete, valeurs)
                            if c.rowcount > 0:
                                lignes_inserees += 1
                        except Exception as e:
                            print(f"Erreur à la ligne {ligne}: {e}")

                db.commit()
                print(f"SORTIE importée : {lignes_inserees} ligne(s) insérée(s).")
    except Exception as e:
        print(f"Erreur globale : {e}")


if __name__ == "__main__":
    print(" Import des données SAUNIER en cours...")
    sauniers()
     
    print("Import des données CLIENT en cours...")
    clients()
    
    print("Import des données ENTREE en cours...")
    entrees()
    
    print("Import des données SORTIE en cours...")
    sorties()