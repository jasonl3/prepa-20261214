CREATE TABLE moto (
    id                 INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    immatriculation    VARCHAR(20)  NOT NULL UNIQUE,
    versement_minimum  DECIMAL(12,2) NOT NULL DEFAULT 0
);

CREATE TABLE livreur (
    id   INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nom  VARCHAR(100) NOT NULL
);

CREATE TABLE depot (
    id   INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nom  VARCHAR(100) NOT NULL
);

CREATE TABLE zone (
    id   INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nom  VARCHAR(100) NOT NULL
);

CREATE TABLE distance (
    id        INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    depot_id  INT UNSIGNED NOT NULL,
    zone_id   INT UNSIGNED NOT NULL,
    km        DECIMAL(6,2) NOT NULL,
    UNIQUE KEY uq_depot_zone (depot_id, zone_id),
    FOREIGN KEY (depot_id) REFERENCES depot(id),
    FOREIGN KEY (zone_id)  REFERENCES zone(id)
);

CREATE TABLE tournee (
    id          INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    moto_id     INT UNSIGNED NOT NULL,
    livreur_id  INT UNSIGNED NOT NULL,
    depot_id    INT UNSIGNED NOT NULL,
    zone_id     INT UNSIGNED NOT NULL,
    date_debut  DATETIME     NOT NULL,
    date_fin    DATETIME     NOT NULL,
    recette     DECIMAL(12,2) NOT NULL DEFAULT 0,
    carburant   DECIMAL(12,2) NOT NULL DEFAULT 0,
    CHECK (date_fin > date_debut),
    FOREIGN KEY (moto_id)    REFERENCES moto(id),
    FOREIGN KEY (livreur_id) REFERENCES livreur(id),
    FOREIGN KEY (depot_id, zone_id) REFERENCES distance(depot_id, zone_id)
);

CREATE TABLE panne (
    id          INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    moto_id     INT UNSIGNED NOT NULL,
    date_debut  DATE NOT NULL,
    date_fin    DATE NOT NULL,
    CHECK (date_fin >= date_debut),
    FOREIGN KEY (moto_id) REFERENCES moto(id)
);

CREATE TABLE parametre_salaire (
    id         INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    taux_haut  DECIMAL(5,2) NOT NULL,
    taux_bas   DECIMAL(5,2) NOT NULL,
    date_effet DATE NOT NULL UNIQUE
);