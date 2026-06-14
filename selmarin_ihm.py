# -*- coding: utf-8 -*-
"""
Created on Thu Apr 10 15:14:57 2025

@author: mathi
"""
import tkinter as tk
from tkinter import ttk, messagebox, filedialog
import mysql.connector
import csv
from datetime import datetime

params = {
    "host": "localhost",
    "user": "root",
    "password": "",
    "database": "selmarinmds"
}

# Fonction pour supprimer la ligne sélectionnée sans entrer l'ID
def supprimer_ligne(table, zone_affichage):
    resultats, colonnes = executer_requete(f"SELECT * FROM {table}")
    if not resultats:
        messagebox.showerror("Erreur", "Aucune ligne à supprimer.")
        return

    popup = tk.Toplevel()
    popup.title(f"Supprimer une ligne de {table}")

    listbox = tk.Listbox(popup, selectmode=tk.SINGLE, width=100, height=20)
    for ligne in resultats:
        listbox.insert(tk.END, " | ".join(map(str, ligne)))
    listbox.pack(padx=5, pady=5)

    def valider():
        selected_index = listbox.curselection()
        if not selected_index:
            messagebox.showerror("Erreur", "Aucune ligne sélectionnée.")
            return

        ligne = resultats[selected_index[0]]
        ligne_id = ligne[0]  # On suppose toujours que la première colonne est l'ID
        colonne_id = colonnes[0]  # Nom réel de la colonne ID

        confirmation = messagebox.askyesno("Confirmation", f"Supprimer la ligne avec ID {ligne_id} ?")
        if not confirmation:
            return

        try:
            requete = f"DELETE FROM {table} WHERE {colonne_id} = %s"
            executer_requete(requete, (ligne_id,))
            messagebox.showinfo("Succès", f"Ligne avec ID {ligne_id} supprimée.")
            popup.destroy()
            consulter_table(table, zone_affichage)  # Rafraîchit automatiquement l'affichage
        except Exception as e:
            messagebox.showerror("Erreur SQL", str(e))

    tk.Button(popup, text="Supprimer la ligne", command=valider, bg="#e74c3c", fg="white").pack(pady=5)

# Code inchangé pour l'exécution des requêtes SQL et l'affichage des résultats
def get_colonnes(nom_table):
    try:
        with mysql.connector.connect(**params) as db:
            with db.cursor() as c:
                c.execute(f"SHOW COLUMNS FROM {nom_table}")
                return [col[0] for col in c.fetchall()]
    except Exception as e:
        messagebox.showerror("Erreur", f"Impossible de récupérer les colonnes : {e}")
        return []

def executer_requete(requete, valeurs=None):
    try:
        with mysql.connector.connect(**params) as db:
            with db.cursor() as c:
                c.execute(requete) if valeurs is None else c.execute(requete, valeurs)
                if c.with_rows:
                    return c.fetchall(), c.column_names
                db.commit()
                return [], []
    except Exception as e:
        messagebox.showerror("Erreur SQL", str(e))
        return [], []

def afficher_resultats(resultats, colonnes, zone_affichage):
    zone_affichage.delete("1.0", tk.END)
    if not resultats:
        zone_affichage.insert(tk.END, "Aucune donnée trouvée ou requête sans résultat.\n")
        return
    entete = " | ".join(colonnes)
    zone_affichage.insert(tk.END, entete + "\n" + "-" * len(entete) + "\n")
    for ligne in resultats:
        zone_affichage.insert(tk.END, " | ".join(map(str, ligne)) + "\n")

def consulter_table(nom_table, zone_affichage):
    resultats, colonnes = executer_requete(f"SELECT * FROM {nom_table}")
    afficher_resultats(resultats, colonnes, zone_affichage)

def inserer_csv(nom_table):
    colonnes = get_colonnes(nom_table)
    if not colonnes:
        return

    fichier = filedialog.askopenfilename(filetypes=[("Fichiers CSV", "*.csv")])
    if not fichier:
        return

    try:
        with open(fichier, newline='', encoding="utf-8") as f:
            lecteur = csv.reader(f, delimiter=';')
            en_tete = next(lecteur)
            
            if len(en_tete) != len(colonnes):
                messagebox.showerror("Erreur", f"Le fichier CSV ne contient pas le bon nombre de colonnes.\nAttendu : {len(colonnes)}, Trouvé : {len(en_tete)}")
                return

            donnees = list(lecteur)
        
        if not donnees:
            messagebox.showwarning("Attention", "Le fichier est vide ou contient uniquement l'en-tête.")
            return

        requete = f"INSERT INTO {nom_table} ({','.join(colonnes)}) VALUES ({','.join(['%s'] * len(colonnes))})"

        with mysql.connector.connect(**params) as db:
            with db.cursor() as c:
                c.executemany(requete, donnees)
            db.commit()

        messagebox.showinfo("Succès", f"{len(donnees)} ligne(s) insérée(s) dans {nom_table}.")

    except Exception as e:
        messagebox.showerror("Erreur lors de l'import", str(e))

def ajouter_ligne(table):
    colonnes = get_colonnes(table)
    popup = tk.Toplevel()
    popup.title(f"Ajouter une ligne à {table}")
    champs = []
    for col in colonnes:
        tk.Label(popup, text=col).pack()
        entry = tk.Entry(popup)
        entry.pack()
        champs.append(entry)

    def valider():
        valeurs = tuple(e.get() for e in champs)
        requete = f"INSERT INTO {table} ({','.join(colonnes)}) VALUES ({','.join(['%s'] * len(colonnes))})"
        executer_requete(requete, valeurs)
        messagebox.showinfo("Succès", "Ligne insérée avec succès.")
        popup.destroy()

    tk.Button(popup, text="Valider l'insertion", command=valider).pack(pady=5)

def exporter_table_csv(nom_table):
    fichier = filedialog.asksaveasfilename(defaultextension=".csv", filetypes=[("CSV files", "*.csv")])
    if fichier:
        resultats, colonnes = executer_requete(f"SELECT * FROM {nom_table}")
        with open(fichier, "w", newline='', encoding="utf-8") as f:
            writer = csv.writer(f, delimiter=';')
            writer.writerow(colonnes)
            writer.writerows(resultats)
        messagebox.showinfo("Export", f"Table {nom_table} exportée avec succès.")

def voir_stats(zone_affichage):
    req = """
        SELECT 
            YEAR(dateEnt) AS annee, 
            SUM(qteEnt) AS total_tonnes
        FROM ENTREE 
        GROUP BY YEAR(dateEnt);
        """
    resultats, colonnes = executer_requete(req)
    afficher_resultats(resultats, colonnes, zone_affichage)

def interface():
    fenetre = tk.Tk()
    fenetre.title("Interface - Sel marin")
    fenetre.geometry("800x700")

    ttk.Label(fenetre, text=" Les sauniers de l’île de Ré", font=("Aptos Black", 14)).pack(pady=10)

    entree_sql = tk.Entry(fenetre, width=100)
    entree_sql.insert(0, "")
    entree_sql.pack(pady=5)

    ttk.Button(fenetre, text="Exécuter", command=lambda: executer_requete_libre(zone_affichage, entree_sql)).pack(pady=5)

    tables_disponibles = ["SAUNIER", "CLIENT", "PRODUIT", "ANNEE", "ENTREE", "SORTIE", "VENDRE", "CONCERNER"]
    table_selection = tk.StringVar()
    table_selection.set(tables_disponibles[0])
    menu = ttk.OptionMenu(fenetre, table_selection, tables_disponibles[0], *tables_disponibles)
    menu.pack(pady=5)

    ttk.Button(fenetre, text="Consulter la table", command=lambda: consulter_table(table_selection.get(), zone_affichage)).pack(pady=2)
    ttk.Button(fenetre, text="Importer le CSV", command=lambda: inserer_csv(table_selection.get())).pack(pady=2)
    ttk.Button(fenetre, text="Ajouter", command=lambda: ajouter_ligne(table_selection.get())).pack(pady=2)
    ttk.Button(fenetre, text="Exporter la table vers CSV", command=lambda: exporter_table_csv(table_selection.get())).pack(pady=2)
    ttk.Button(fenetre, text="Supprimer une ligne", command=lambda: supprimer_ligne(table_selection.get(), zone_affichage)).pack(pady=2)
    ttk.Button(fenetre, text="Voir les statistiques", command=lambda: voir_stats(zone_affichage)).pack(pady=2)

    zone_affichage = tk.Text(fenetre, height=36, width=100)
    zone_affichage.pack(pady=10)

    fenetre.mainloop()


def executer_requete_libre(entree_sql, zone_affichage):
    requete = entree_sql.get()
    resultats, colonnes = executer_requete(requete)
    afficher_resultats(resultats, colonnes, zone_affichage)

if __name__ == "__main__":
    interface()
