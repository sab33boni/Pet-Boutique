CREATE DATABASE IF NOT EXISTS pet_boutique
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE pet_boutique;


CREATE TABLE utente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    cognome VARCHAR(60) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    ruolo ENUM('CLIENTE', 'ADMIN') NOT NULL DEFAULT 'CLIENTE'
);


CREATE TABLE prodotto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    descrizione TEXT,
    categoria ENUM('SNACK', 'GIOCHI', 'ACCESSORI', 'CURA') NOT NULL,
    animale ENUM('CANE', 'GATTO', 'ENTRAMBI') NOT NULL,
    prezzo DECIMAL(10, 2) NOT NULL,
    quantita_disponibile INT NOT NULL DEFAULT 0,
    immagine_url VARCHAR(255),
    attivo BOOLEAN NOT NULL DEFAULT TRUE
);


CREATE TABLE ordine (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_utente INT NOT NULL,
    data_ordine DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    totale DECIMAL(10, 2) NOT NULL,
    indirizzo_spedizione VARCHAR(255) NOT NULL,
    citta VARCHAR(100) NOT NULL,
    cap CHAR(5) NOT NULL,
    metodo_pagamento VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_utente) REFERENCES utente(id)
);

CREATE TABLE dettaglio_ordine (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_ordine INT NOT NULL,
    id_prodotto INT NOT NULL,
    nome_prodotto VARCHAR(120) NOT NULL,
    prezzo_unitario_acquisto DECIMAL(10, 2) NOT NULL,
    quantita INT NOT NULL,
    FOREIGN KEY (id_ordine) REFERENCES ordine(id) ON DELETE CASCADE,
    FOREIGN KEY (id_prodotto) REFERENCES prodotto(id)
);

INSERT INTO utente (nome, cognome, email, password_hash, ruolo) VALUES
('Admin', 'Boutique', 'admin@petboutique.it', 'HASH_ADMIN_DA_SOSTITUIRE', 'ADMIN'),
('Giulia', 'Rossi', 'giulia@example.com', 'HASH_CLIENTE_DA_SOSTITUIRE', 'CLIENTE');

INSERT INTO prodotto (nome, descrizione, categoria, animale, prezzo, quantita_disponibile, immagine_url) VALUES
('Biscotti Naturali al Salmone', 'Snack croccanti senza cereali ricchi di Omega-3, confezione da 200g.', 'SNACK', 'CANE', 6.50, 40, 'images/snack-salmone.jpg'),
('Stick Dentali alla Menta', 'Bastoncini masticabili per l''igiene orale quotidiana, 7 pezzi.', 'SNACK', 'CANE', 4.90, 55, 'images/stick-dentali.jpg'),
('Bocconcini all''Erba Gatta', 'Premietti morbidi ripieni con erba gatta biologica, 80g.', 'SNACK', 'GATTO', 3.80, 60, 'images/snack-erba-gatta.jpg'),
('Corda Intrecciata in Cotone', 'Gioco resistente tira-e-molla in cotone naturale lavabile.', 'GIOCHI', 'CANE', 9.90, 25, 'images/corda-cotone.jpg'),
('Bacchetta con Piume Naturali', 'Gioco interattivo con campanellino per stimolare l''istinto di caccia.', 'GIOCHI', 'GATTO', 7.50, 30, 'images/bacchetta-piume.jpg'),
('Ciotola in Ceramica Antiscivolo', 'Ciotola pesante in ceramica smaltata con base in silicone, 500ml.', 'ACCESSORI', 'ENTRAMBI', 14.90, 20, 'images/ciotola-ceramica.jpg'),
('Collare Regolabile in Tessuto', 'Collare morbido con fibbia a sgancio rapido e anello in acciaio.', 'ACCESSORI', 'CANE', 16.00, 18, 'images/collare-tessuto.jpg'),
('Shampoo Delicato all''Avena', 'Formula lenitiva a pH bilanciato per pelli sensibili, 250ml.', 'CURA', 'ENTRAMBI', 12.50, 35, 'images/shampoo-avena.jpg');