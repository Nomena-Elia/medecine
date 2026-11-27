CREATE TABLE sexe (
    id SERIAL PRIMARY KEY,
    label VARCHAR(100)
);

CREATE TABLE situation_matrimoniale (
    id SERIAL PRIMARY KEY,
    label VARCHAR(100)
);

CREATE TABLE patient (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    prenom VARCHAR(255) NOT NULL,
    id_sexe INT NOT NULL REFERENCES sexe(id) ON DELETE RESTRICT,
    date_naissance DATE NOT NULL,
    id_situation INT NOT NULL REFERENCES situation_matrimoniale(id) ON DELETE RESTRICT
);

INSERT INTO sexe (label) VALUES 
('Homme'),
('Femme');

INSERT INTO situation_matrimoniale (label) VALUES
('celibataire'),
('marie(e)'),
('divorce(e)'),
('veuf(ve)');