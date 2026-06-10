-- ========================================
-- INITIALISATION BASE DMPLASTICONTROL
-- Version 1.0.0 - Juin 2026
-- ========================================

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ================== UTILISATEURS ==================
CREATE TABLE utilisateurs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) UNIQUE NOT NULL,
    nom_complet VARCHAR(255) NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL,
    profil VARCHAR(50) NOT NULL CHECK (profil IN ('operateur', 'responsable_mix', 'hse', 'gds', 'qualite', 'production', 'hierarchie', 'admin')),
    poste VARCHAR(100),
    statut VARCHAR(20) DEFAULT 'actif' CHECK (statut IN ('actif', 'inactif', 'suspendu')),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    dernier_connexion TIMESTAMP
);

-- ================== MACHINES ==================
CREATE TABLE machines (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    code_machine VARCHAR(50) UNIQUE NOT NULL,
    nom VARCHAR(255) NOT NULL,
    type_machine VARCHAR(50) NOT NULL CHECK (type_machine IN ('PEHD', 'PET', 'MIX', 'SECHAGE')),
    capacite_horaire DECIMAL(10, 2),
    statut VARCHAR(20) DEFAULT 'operational' CHECK (statut IN ('operational', 'maintenance', 'panne', 'arret')),
    date_installation DATE,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== PRODUCTION ==================
CREATE TABLE productions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    machine_id UUID NOT NULL REFERENCES machines(id),
    date_production DATE NOT NULL,
    heure_debut TIME NOT NULL,
    heure_fin TIME,
    quantite_produite DECIMAL(15, 3),
    quantite_prevue DECIMAL(15, 3),
    taux_rendement DECIMAL(5, 2),
    reference_produit VARCHAR(100),
    couleur VARCHAR(100),
    statut VARCHAR(20) DEFAULT 'en_cours' CHECK (statut IN ('planifiee', 'en_cours', 'terminee', 'annulee')),
    notes_operateur TEXT,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== MESURES TEMPS REEL ==================
CREATE TABLE mesures_temps_reel (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    machine_id UUID NOT NULL REFERENCES machines(id),
    production_id UUID REFERENCES productions(id),
    temperature_reelle DECIMAL(8, 2),
    vitesse_moteur_reelle DECIMAL(8, 2),
    pression_reelle DECIMAL(8, 2),
    humidite_reelle DECIMAL(8, 2),
    debit_reelle DECIMAL(10, 3),
    cycles_par_heure INTEGER,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== QUALITE ==================
CREATE TABLE controles_qualite (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    production_id UUID NOT NULL REFERENCES productions(id),
    date_controle DATE NOT NULL,
    heure_controle TIME NOT NULL,
    nombre_pieces_prelevees INTEGER,
    nombre_defauts INTEGER,
    taux_defaut DECIMAL(5, 2),
    defauts_types VARCHAR(500),
    verdict VARCHAR(20) CHECK (verdict IN ('accepte', 'refuse', 'conditionnel')),
    commentaires TEXT,
    controleur_id UUID REFERENCES utilisateurs(id),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== MIX - MATIERES PREMIERES ==================
CREATE TABLE matieres_premieres (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    code_matiere VARCHAR(50) UNIQUE NOT NULL,
    nom VARCHAR(255) NOT NULL,
    type_matiere VARCHAR(50) CHECK (type_matiere IN ('virgin_PEHD', 'virgin_PET', 'recycle_blanc', 'colorant', 'additif')),
    fournisseur VARCHAR(255),
    quantite_stock DECIMAL(15, 3),
    quantite_min_alerte DECIMAL(15, 3),
    cout_unitaire DECIMAL(10, 4),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== MIX - OPERATIONS ==================
CREATE TABLE operations_mix (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    date_operation DATE NOT NULL,
    heure_debut TIME NOT NULL,
    heure_fin TIME,
    temperature_sechage DECIMAL(8, 2),
    duree_sechage_heures DECIMAL(8, 2),
    humidite_initiale DECIMAL(5, 2),
    humidite_finale DECIMAL(5, 2),
    statut VARCHAR(20) DEFAULT 'en_cours' CHECK (statut IN ('planifiee', 'en_cours', 'terminee')),
    notes TEXT,
    operateur_id UUID REFERENCES utilisateurs(id),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== MIX - COMPOSITIONS ==================
CREATE TABLE compositions_mix (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    operation_mix_id UUID NOT NULL REFERENCES operations_mix(id),
    matiere_id UUID NOT NULL REFERENCES matieres_premieres(id),
    quantite_utilisee DECIMAL(15, 3),
    pourcentage DECIMAL(5, 2),
    ordre_ajout INTEGER
);

-- ================== MIX - MOUVEMENTS STOCKS ==================
CREATE TABLE mouvements_stocks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    matiere_id UUID NOT NULL REFERENCES matieres_premieres(id),
    type_mouvement VARCHAR(20) CHECK (type_mouvement IN ('entree', 'sortie')),
    quantite DECIMAL(15, 3),
    reference_document VARCHAR(100),
    date_mouvement DATE NOT NULL,
    notes TEXT,
    utilisateur_id UUID REFERENCES utilisateurs(id),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== DECHETS & RECYCLAGE ==================
CREATE TABLE dechets_production (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    machine_id UUID NOT NULL REFERENCES machines(id),
    date_production DATE NOT NULL,
    type_dechet VARCHAR(100),
    quantite_dechet DECIMAL(15, 3),
    poids_total_dechet DECIMAL(15, 3),
    taux_dechet DECIMAL(5, 2),
    cause_dechet TEXT,
    recyclage_possible BOOLEAN DEFAULT true,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== ALARMES & PANNES ==================
CREATE TABLE alarmes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    machine_id UUID NOT NULL REFERENCES machines(id),
    code_alarme VARCHAR(50) NOT NULL,
    description VARCHAR(500) NOT NULL,
    severite VARCHAR(20) CHECK (severite IN ('info', 'avertissement', 'critique')),
    date_debut TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    date_fin TIMESTAMP,
    statut VARCHAR(20) DEFAULT 'active' CHECK (statut IN ('active', 'reglee', 'ignoree')),
    action_prise TEXT
);

CREATE TABLE pannes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    machine_id UUID NOT NULL REFERENCES machines(id),
    date_debut TIMESTAMP NOT NULL,
    date_fin TIMESTAMP,
    duree_minutes INTEGER,
    type_panne VARCHAR(100),
    description_panne TEXT,
    cause_root VARCHAR(500),
    actions_correctives TEXT,
    cout_panne DECIMAL(10, 2),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== HSE ==================
CREATE TABLE incidents_hse (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    date_incident DATE NOT NULL,
    heure_incident TIME NOT NULL,
    type_incident VARCHAR(50) CHECK (type_incident IN ('accident', 'quasi_accident', 'situation_dangereuse', 'non_conformite')),
    severite VARCHAR(20) CHECK (severite IN ('mineure', 'majeure', 'critique')),
    description_incident TEXT NOT NULL,
    personne_affectee VARCHAR(255),
    lieu VARCHAR(255),
    mesures_prises TEXT,
    responsable_hse_id UUID REFERENCES utilisateurs(id),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== RAPPORTS ==================
CREATE TABLE rapports_journaliers (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    date_rapport DATE NOT NULL UNIQUE,
    quantite_totale_produite DECIMAL(15, 3),
    taux_rendement_moyen DECIMAL(5, 2),
    taux_defaut_moyen DECIMAL(5, 2),
    quantite_dechets DECIMAL(15, 3),
    nombre_pannes INTEGER,
    duree_total_pannes_minutes INTEGER,
    incidents_hse_nombre INTEGER,
    notes_production TEXT,
    generateur_id UUID REFERENCES utilisateurs(id),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== AUDIT LOGS ==================
CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    utilisateur_id UUID REFERENCES utilisateurs(id),
    action VARCHAR(255) NOT NULL,
    table_affectee VARCHAR(100),
    id_record_affecte UUID,
    ancienne_valeur JSONB,
    nouvelle_valeur JSONB,
    adresse_ip VARCHAR(50),
    date_action TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================== INDEXES ==================
CREATE INDEX idx_utilisateurs_email ON utilisateurs(email);
CREATE INDEX idx_utilisateurs_profil ON utilisateurs(profil);
CREATE INDEX idx_machines_code ON machines(code_machine);
CREATE INDEX idx_machines_type ON machines(type_machine);
CREATE INDEX idx_productions_machine_date ON productions(machine_id, date_production);
CREATE INDEX idx_mesures_timestamp ON mesures_temps_reel(machine_id, timestamp DESC);
CREATE INDEX idx_operations_mix_date ON operations_mix(date_operation);
CREATE INDEX idx_dechets_machine_date ON dechets_production(machine_id, date_production);
CREATE INDEX idx_alarmes_machine ON alarmes(machine_id, statut);
CREATE INDEX idx_pannes_machine_date ON pannes(machine_id, date_debut);
CREATE INDEX idx_incidents_hse_date ON incidents_hse(date_incident);
CREATE INDEX idx_audit_logs_date ON audit_logs(date_action DESC);

-- ================== DONNEES INITIALES ==================

-- MACHINES
INSERT INTO machines (code_machine, nom, type_machine, capacite_horaire, statut, date_installation) VALUES
('PEHD-01', 'Souffleuse PEHD Ligne 1', 'PEHD', 450.00, 'operational', '2020-01-15'),
('PEHD-02', 'Souffleuse PEHD Ligne 2', 'PEHD', 450.00, 'operational', '2020-01-15'),
('PEHD-03', 'Souffleuse PEHD Ligne 3', 'PEHD', 400.00, 'operational', '2021-03-20'),
('PEHD-04', 'Souffleuse PEHD Ligne 4', 'PEHD', 400.00, 'operational', '2021-03-20'),
('PEHD-05', 'Souffleuse PEHD Ligne 5', 'PEHD', 380.00, 'operational', '2022-06-10'),
('PEHD-06', 'Souffleuse PEHD Ligne 6', 'PEHD', 380.00, 'operational', '2022-06-10'),
('PEHD-07', 'Souffleuse PEHD Ligne 7', 'PEHD', 350.00, 'operational', '2023-01-05'),
('PEHD-08', 'Souffleuse PEHD Ligne 8', 'PEHD', 350.00, 'operational', '2023-01-05'),
('PEHD-09', 'Souffleuse PEHD Ligne 9', 'PEHD', 320.00, 'operational', '2023-09-12'),
('PEHD-10', 'Souffleuse PEHD Ligne 10', 'PEHD', 320.00, 'operational', '2023-09-12'),
('PET-01', 'Souffleuse PET Ligne 1', 'PET', 600.00, 'operational', '2019-11-08'),
('MIX-01', 'Station Mélange Principal', 'MIX', NULL, 'operational', '2020-02-01'),
('SECHAGE-01', 'Sèche-granulés Zone 1', 'SECHAGE', NULL, 'operational', '2020-02-01');

-- UTILISATEUR ADMIN PAR DEFAUT (mdp : Admin123!Plasti)
INSERT INTO utilisateurs (email, nom_complet, mot_de_passe, profil, poste, statut) VALUES
('admin@dmplasti.com', 'Administrateur Système', '$2b$10$2XZq8J5h9Z8h8h8h8h8h8h8h8h8h8h8h8h8h8h8h8h8h8h8h8h', 'admin', 'Admin', 'actif');

-- MATIERES PREMIERES
INSERT INTO matieres_premieres (code_matiere, nom, type_matiere, fournisseur, quantite_stock, quantite_min_alerte, cout_unitaire) VALUES
('MAT-001', 'Virgin PEHD Blanc', 'virgin_PEHD', 'Fournisseur A', 5000.000, 500.000, 2.50),
('MAT-002', 'Virgin PEHD Coloré', 'virgin_PEHD', 'Fournisseur A', 2000.000, 300.000, 2.75),
('MAT-003', 'Virgin PET Clair', 'virgin_PET', 'Fournisseur B', 3000.000, 400.000, 3.00),
('MAT-004', 'Recyclé Blanc', 'recycle_blanc', 'Déchet Interne', 1500.000, 200.000, 0.80),
('MAT-005', 'Colorant Blanc', 'colorant', 'Fournisseur C', 100.000, 20.000, 15.00),
('MAT-006', 'Colorant Noir', 'colorant', 'Fournisseur C', 50.000, 10.000, 15.00);

SELECT 'Base de données DMPlastiControl initialisée avec succès!' as message;
