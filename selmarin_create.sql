CREATE TABLE SAUNIER(
   numSau INT,
   nomSau VARCHAR(50) NOT NULL,
   prenomSau VARCHAR(50) NOT NULL,
   villeSau VARCHAR(50) NOT NULL,
   PRIMARY KEY(numSau)
) ENGINE=InnoDB;

CREATE TABLE PRODUIT(
   numPdt INT,
   libPdt VARCHAR(50) NOT NULL,
   stockPdt_t_ INT NOT NULL  CHECK (stockPdt_t_>=0),
   PRIMARY KEY(numPdt),
   UNIQUE(libPdt)
) ENGINE=InnoDB;

CREATE TABLE ENTREE(
   numEnt INT,
   dateEnt DATE,
   qteEnt INT CHECK (qteEnt>0),
   numSau INT NOT NULL,
   numPdt INT,
   PRIMARY KEY(numEnt),
   FOREIGN KEY(numPdt) REFERENCES PRODUIT(numPdt),
   FOREIGN KEY(numSau) REFERENCES SAUNIER(numSau)
) ENGINE=InnoDB;

CREATE TABLE CLIENT(
   numCli INT,
   nomCli VARCHAR(50) NOT NULL,
   precisionCli VARCHAR(50) NOT NULL,
   villeCli VARCHAR(50) NOT NULL,
   PRIMARY KEY(numCli),
   UNIQUE(nomCli, villeCli)
) ENGINE=InnoDB;

CREATE TABLE SORTIE(
   numSort INT,
   dateSort DATE NOT NULL,
   numCli INT NOT NULL,
   PRIMARY KEY(numSort),
   FOREIGN KEY(numCli) REFERENCES CLIENT(numCli)
) ENGINE=InnoDB;

CREATE TABLE ANNEE(
   annee INT NOT NULL,
   PRIMARY KEY(annee)
) ENGINE=InnoDB;

CREATE TABLE CONCERNER(
   numSort INT,
   numPdt INT,
   qteSort_t_ INT CHECK (qteSort_t_>=0),
   PRIMARY KEY(numSort, numPdt),
   FOREIGN KEY(numPdt) REFERENCES PRODUIT(numPdt),
   FOREIGN KEY(numSort) REFERENCES SORTIE(numSort)
) ENGINE=InnoDB;

CREATE TABLE VENDRE(
   numPdt INT,
   annee INT,
   Prix_achat_Tonne INT CHECK (Prix_achat_Tonne>0),
   Prix_de_vente_Tonne INT CHECK (Prix_de_vente_Tonn>0),
   PRIMARY KEY(numPdt, annee),
   FOREIGN KEY(numPdt) REFERENCES PRODUIT(numPdt),
   FOREIGN KEY(annee) REFERENCES ANNEE(annee)
) ENGINE=InnoDB;