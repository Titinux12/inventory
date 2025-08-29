-- =====================================================
-- INVENTORY DATA WAREHOUSE - MySQL Schema
-- =====================================================

-- Create database
CREATE DATABASE IF NOT EXISTS inventory_dw;
USE inventory_dw;

-- =====================================================
-- REFERENCE TABLES (Lookup tables)
-- =====================================================

-- Marques (Brands)
CREATE TABLE marques (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    siteweb VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_marques_nom (nom)
);

-- Modèles (Models)
CREATE TABLE modeles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    id_marque INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_modeles_nom (nom),
    INDEX idx_modeles_marque (id_marque),
    FOREIGN KEY (id_marque) REFERENCES marques(id) ON DELETE SET NULL
);

-- Catalogue OS (Operating Systems)
CREATE TABLE catalogue_os (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    id_version_os VARCHAR(50),
    conform BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_catalogue_os_nom (nom),
    INDEX idx_catalogue_os_conform (conform)
);

-- Catégories Matériel
CREATE TABLE cat_materiel (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    id_type_materiel INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_cat_materiel_nom (nom)
);

-- Catégories Logiciels
CREATE TABLE cat_logiciels (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    conform BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_cat_logiciels_nom (nom),
    INDEX idx_cat_logiciels_conform (conform)
);

-- Bureautique
CREATE TABLE bureautique (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_bureautique_nom (nom)
);

-- Sécurité
CREATE TABLE securite (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_securite_nom (nom)
);

-- Conformité
CREATE TABLE conformite (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type VARCHAR(50) NOT NULL,
    nom VARCHAR(100) NOT NULL,
    critere1 TEXT,
    critere2 TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_conformite_type (type),
    INDEX idx_conformite_nom (nom)
);

-- Mobilité
CREATE TABLE mobilite (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_mobilite_nom (nom)
);

-- =====================================================
-- ORGANIZATIONAL STRUCTURE
-- =====================================================

-- Entités (Organizations/Entities)
CREATE TABLE entites (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    code_mnemo VARCHAR(20) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_entites_nom (nom),
    INDEX idx_entites_code (code_mnemo)
);

-- Sites
CREATE TABLE sites (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    id_entites INT NOT NULL,
    id_metis_emplacement VARCHAR(50),
    id_nro INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_sites_nom (nom),
    INDEX idx_sites_entites (id_entites),
    INDEX idx_sites_metis (id_metis_emplacement),
    FOREIGN KEY (id_entites) REFERENCES entites(id) ON DELETE CASCADE
);

-- NRO (Network Resource Objects)
CREATE TABLE nro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    adresse VARCHAR(255),
    ville VARCHAR(100),
    id_metis_emplacement VARCHAR(50),
    id_site INT,
    id_nro_details TEXT,
    id_entites INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_nro_nom (nom),
    INDEX idx_nro_ville (ville),
    INDEX idx_nro_site (id_site),
    INDEX idx_nro_entites (id_entites),
    FOREIGN KEY (id_site) REFERENCES sites(id) ON DELETE SET NULL,
    FOREIGN KEY (id_entites) REFERENCES entites(id) ON DELETE CASCADE
);

-- Update sites table to reference nro
ALTER TABLE sites ADD CONSTRAINT fk_sites_nro 
FOREIGN KEY (id_nro) REFERENCES nro(id) ON DELETE SET NULL;

-- =====================================================
-- USER MANAGEMENT
-- =====================================================

-- Utilisateurs
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    id_manager INT,
    email VARCHAR(255) UNIQUE NOT NULL,
    matricule VARCHAR(50) UNIQUE,
    id_entite INT NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_users_nom (nom),
    INDEX idx_users_email (email),
    INDEX idx_users_matricule (matricule),
    INDEX idx_users_entite (id_entite),
    INDEX idx_users_manager (id_manager),
    FOREIGN KEY (id_manager) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (id_entite) REFERENCES entites(id) ON DELETE CASCADE
);

-- =====================================================
-- SOFTWARE MANAGEMENT
-- =====================================================

-- Logiciels
CREATE TABLE logiciels (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    id_type_logiciel INT,
    id_pdt INT,
    id_entites INT NOT NULL,
    id_marque INT,
    id_cat_logiciels INT,
    id_AD VARCHAR(100),
    version VARCHAR(50),
    license_key VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_logiciels_nom (nom),
    INDEX idx_logiciels_entites (id_entites),
    INDEX idx_logiciels_marque (id_marque),
    INDEX idx_logiciels_cat (id_cat_logiciels),
    INDEX idx_logiciels_ad (id_AD),
    FOREIGN KEY (id_entites) REFERENCES entites(id) ON DELETE CASCADE,
    FOREIGN KEY (id_marque) REFERENCES marques(id) ON DELETE SET NULL,
    FOREIGN KEY (id_cat_logiciels) REFERENCES cat_logiciels(id) ON DELETE SET NULL
);

-- =====================================================
-- HARDWARE ASSETS
-- =====================================================

-- Device PC
CREATE TABLE device_pc (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    code_te VARCHAR(50),
    adresse_ip VARCHAR(45),
    id_marque INT,
    id_modele INT,
    id_logiciels INT,
    id_pdt_details TEXT,
    id_metis VARCHAR(50),
    id_AD VARCHAR(100),
    id_sccm VARCHAR(100),
    id_entites INT NOT NULL,
    id_dhcp VARCHAR(50),
    id_user INT,
    status ENUM('Active', 'Inactive', 'Maintenance', 'Retired') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_device_pc_nom (nom),
    INDEX idx_device_pc_ip (adresse_ip),
    INDEX idx_device_pc_code (code_te),
    INDEX idx_device_pc_entites (id_entites),
    INDEX idx_device_pc_user (id_user),
    INDEX idx_device_pc_status (status),
    FOREIGN KEY (id_marque) REFERENCES marques(id) ON DELETE SET NULL,
    FOREIGN KEY (id_modele) REFERENCES modeles(id) ON DELETE SET NULL,
    FOREIGN KEY (id_logiciels) REFERENCES logiciels(id) ON DELETE SET NULL,
    FOREIGN KEY (id_entites) REFERENCES entites(id) ON DELETE CASCADE,
    FOREIGN KEY (id_user) REFERENCES users(id) ON DELETE SET NULL
);

-- PDT (Portable Data Terminals)
CREATE TABLE pdt (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    code_te VARCHAR(50),
    adresse_ip VARCHAR(45),
    id_marque INT,
    id_modele INT,
    id_logiciels INT,
    id_pdt_details TEXT,
    id_metis VARCHAR(50),
    id_AD VARCHAR(100),
    id_sccm VARCHAR(100),
    id_entites INT NOT NULL,
    id_dhcp VARCHAR(50),
    id_user INT,
    status ENUM('Active', 'Inactive', 'Maintenance', 'Retired') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_pdt_nom (nom),
    INDEX idx_pdt_ip (adresse_ip),
    INDEX idx_pdt_code (code_te),
    INDEX idx_pdt_entites (id_entites),
    INDEX idx_pdt_user (id_user),
    INDEX idx_pdt_status (status),
    FOREIGN KEY (id_marque) REFERENCES marques(id) ON DELETE SET NULL,
    FOREIGN KEY (id_modele) REFERENCES modeles(id) ON DELETE SET NULL,
    FOREIGN KEY (id_logiciels) REFERENCES logiciels(id) ON DELETE SET NULL,
    FOREIGN KEY (id_entites) REFERENCES entites(id) ON DELETE CASCADE,
    FOREIGN KEY (id_user) REFERENCES users(id) ON DELETE SET NULL
);

-- Imprimantes
CREATE TABLE imprimantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    adresse_ip VARCHAR(45),
    id_dhcp VARCHAR(50),
    id_marque INT,
    id_modele INT,
    id_metis VARCHAR(50),
    id_AD VARCHAR(100),
    id_entites INT NOT NULL,
    id_AP VARCHAR(50),
    status ENUM('Active', 'Inactive', 'Maintenance', 'Retired') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_imprimantes_nom (nom),
    INDEX idx_imprimantes_ip (adresse_ip),
    INDEX idx_imprimantes_entites (id_entites),
    INDEX idx_imprimantes_status (status),
    FOREIGN KEY (id_marque) REFERENCES marques(id) ON DELETE SET NULL,
    FOREIGN KEY (id_modele) REFERENCES modeles(id) ON DELETE SET NULL,
    FOREIGN KEY (id_entites) REFERENCES entites(id) ON DELETE CASCADE
);

-- Matériel Réseaux
CREATE TABLE mat_reseaux (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type ENUM('Switch', 'Router', 'Firewall', 'Access Point', 'Hub', 'Other') NOT NULL,
    id_modele INT,
    id_marque INT,
    hostname VARCHAR(100),
    adresse_ip VARCHAR(45),
    id_nro INT,
    status ENUM('Active', 'Inactive', 'Maintenance', 'Retired') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_mat_reseaux_type (type),
    INDEX idx_mat_reseaux_hostname (hostname),
    INDEX idx_mat_reseaux_ip (adresse_ip),
    INDEX idx_mat_reseaux_nro (id_nro),
    INDEX idx_mat_reseaux_status (status),
    FOREIGN KEY (id_modele) REFERENCES modeles(id) ON DELETE SET NULL,
    FOREIGN KEY (id_marque) REFERENCES marques(id) ON DELETE SET NULL,
    FOREIGN KEY (id_nro) REFERENCES nro(id) ON DELETE SET NULL
);

-- WiFi
CREATE TABLE wifi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    SSID VARCHAR(100) NOT NULL,
    id_wifi_details TEXT,
    id_site INT,
    id_entites INT NOT NULL,
    security_type ENUM('Open', 'WEP', 'WPA', 'WPA2', 'WPA3') DEFAULT 'WPA2',
    status ENUM('Active', 'Inactive', 'Maintenance') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_wifi_nom (nom),
    INDEX idx_wifi_ssid (SSID),
    INDEX idx_wifi_site (id_site),
    INDEX idx_wifi_entites (id_entites),
    INDEX idx_wifi_status (status),
    FOREIGN KEY (id_site) REFERENCES sites(id) ON DELETE SET NULL,
    FOREIGN KEY (id_entites) REFERENCES entites(id) ON DELETE CASCADE
);

-- PESCA
CREATE TABLE pesca (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    adresse VARCHAR(255),
    ville VARCHAR(100),
    id_metis_emplacement VARCHAR(50),
    id_site INT,
    id_pesca_details TEXT,
    id_entites INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_pesca_nom (nom),
    INDEX idx_pesca_ville (ville),
    INDEX idx_pesca_site (id_site),
    INDEX idx_pesca_entites (id_entites),
    FOREIGN KEY (id_site) REFERENCES sites(id) ON DELETE SET NULL,
    FOREIGN KEY (id_entites) REFERENCES entites(id) ON DELETE CASCADE
);

-- Écrans
CREATE TABLE ecrans (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    id_marque INT,
    id_modele INT,
    id_metis VARCHAR(50),
    id_AD VARCHAR(100),
    id_user INT,
    id_entites INT NOT NULL,
    taille_pouces DECIMAL(4,1),
    resolution VARCHAR(20),
    type_ecran ENUM('LCD', 'LED', 'OLED', 'CRT', 'Other') DEFAULT 'LED',
    status ENUM('Active', 'Inactive', 'Maintenance', 'Retired') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_ecrans_nom (nom),
    INDEX idx_ecrans_marque (id_marque),
    INDEX idx_ecrans_user (id_user),
    INDEX idx_ecrans_entites (id_entites),
    INDEX idx_ecrans_status (status),
    FOREIGN KEY (id_marque) REFERENCES marques(id) ON DELETE SET NULL,
    FOREIGN KEY (id_modele) REFERENCES modeles(id) ON DELETE SET NULL,
    FOREIGN KEY (id_user) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (id_entites) REFERENCES entites(id) ON DELETE CASCADE
);

-- Mobile
CREATE TABLE mobile (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    code_te VARCHAR(50),
    adresse_ip VARCHAR(45),
    id_marque INT,
    id_modele INT,
    id_logiciels INT,
    id_mobile_details TEXT,
    id_metis VARCHAR(50),
    id_wso VARCHAR(100),
    id_user INT,
    id_entites INT NOT NULL,
    numero_telephone VARCHAR(20),
    imei VARCHAR(30),
    status ENUM('Active', 'Inactive', 'Maintenance', 'Retired') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_mobile_nom (nom),
    INDEX idx_mobile_code (code_te),
    INDEX idx_mobile_tel (numero_telephone),
    INDEX idx_mobile_imei (imei),
    INDEX idx_mobile_user (id_user),
    INDEX idx_mobile_entites (id_entites),
    INDEX idx_mobile_status (status),
    FOREIGN KEY (id_marque) REFERENCES marques(id) ON DELETE SET NULL,
    FOREIGN KEY (id_modele) REFERENCES modeles(id) ON DELETE SET NULL,
    FOREIGN KEY (id_logiciels) REFERENCES logiciels(id) ON DELETE SET NULL,
    FOREIGN KEY (id_user) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (id_entites) REFERENCES entites(id) ON DELETE CASCADE
);

-- =====================================================
-- JUNCTION TABLES (Many-to-Many Relationships)
-- =====================================================

-- Association Device-Logiciels
CREATE TABLE device_logiciels (
    id INT AUTO_INCREMENT PRIMARY KEY,
    device_id INT NOT NULL,
    device_type ENUM('device_pc', 'pdt', 'mobile') NOT NULL,
    logiciel_id INT NOT NULL,
    date_installation DATE,
    version_installee VARCHAR(50),
    statut ENUM('Installed', 'Uninstalled', 'Update Required') DEFAULT 'Installed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_device_logiciels_device (device_id, device_type),
    INDEX idx_device_logiciels_logiciel (logiciel_id),
    INDEX idx_device_logiciels_statut (statut),
    FOREIGN KEY (logiciel_id) REFERENCES logiciels(id) ON DELETE CASCADE,
    UNIQUE KEY unique_device_software (device_id, device_type, logiciel_id)
);

-- Association User-Sites (Many-to-Many)
CREATE TABLE user_sites (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    site_id INT NOT NULL,
    role VARCHAR(50),
    access_level ENUM('Read', 'Write', 'Admin') DEFAULT 'Read',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_sites_user (user_id),
    INDEX idx_user_sites_site (site_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (site_id) REFERENCES sites(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_site (user_id, site_id)
);

-- =====================================================
-- INVENTORY MAIN TABLE
-- =====================================================

-- Table principale Inventaires
CREATE TABLE inventaires (
    id INT AUTO_INCREMENT PRIMARY KEY,
    asset_id INT NOT NULL,
    asset_type ENUM('device_pc', 'pdt', 'imprimantes', 'mat_reseaux', 'ecrans', 'mobile') NOT NULL,
    numero_inventaire VARCHAR(100) UNIQUE,
    date_inventaire DATE NOT NULL,
    responsable_inventaire INT,
    statut_inventaire ENUM('En cours', 'Validé', 'Anomalie', 'À revoir') DEFAULT 'En cours',
    commentaires TEXT,
    valeur_acquisition DECIMAL(10,2),
    date_acquisition DATE,
    duree_amortissement INT, -- en mois
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_inventaires_numero (numero_inventaire),
    INDEX idx_inventaires_asset (asset_id, asset_type),
    INDEX idx_inventaires_date (date_inventaire),
    INDEX idx_inventaires_responsable (responsable_inventaire),
    INDEX idx_inventaires_statut (statut_inventaire),
    FOREIGN KEY (responsable_inventaire) REFERENCES users(id) ON DELETE SET NULL
);

-- =====================================================
-- AUDIT AND HISTORY TABLES
-- =====================================================

-- Historique des modifications
CREATE TABLE audit_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    action ENUM('INSERT', 'UPDATE', 'DELETE') NOT NULL,
    old_values JSON,
    new_values JSON,
    user_id INT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_audit_log_table (table_name),
    INDEX idx_audit_log_record (record_id),
    INDEX idx_audit_log_action (action),
    INDEX idx_audit_log_user (user_id),
    INDEX idx_audit_log_timestamp (timestamp),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- =====================================================
-- VIEWS FOR REPORTING
-- =====================================================

-- Vue complète des assets avec leurs détails
CREATE VIEW view_assets_complet AS
SELECT 
    'device_pc' as asset_type,
    d.id as asset_id,
    d.nom as asset_nom,
    d.adresse_ip,
    m.nom as marque,
    mo.nom as modele,
    e.nom as entite,
    u.nom as user_nom,
    u.prenom as user_prenom,
    d.status,
    d.created_at
FROM device_pc d
LEFT JOIN marques m ON d.id_marque = m.id
LEFT JOIN modeles mo ON d.id_modele = mo.id
LEFT JOIN entites e ON d.id_entites = e.id
LEFT JOIN users u ON d.id_user = u.id

UNION ALL

SELECT 
    'pdt' as asset_type,
    p.id as asset_id,
    p.nom as asset_nom,
    p.adresse_ip,
    m.nom as marque,
    mo.nom as modele,
    e.nom as entite,
    u.nom as user_nom,
    u.prenom as user_prenom,
    p.status,
    p.created_at
FROM pdt p
LEFT JOIN marques m ON p.id_marque = m.id
LEFT JOIN modeles mo ON p.id_modele = mo.id
LEFT JOIN entites e ON p.id_entites = e.id
LEFT JOIN users u ON p.id_user = u.id

UNION ALL

SELECT 
    'mobile' as asset_type,
    mb.id as asset_id,
    mb.nom as asset_nom,
    mb.adresse_ip,
    m.nom as marque,
    mo.nom as modele,
    e.nom as entite,
    u.nom as user_nom,
    u.prenom as user_prenom,
    mb.status,
    mb.created_at
FROM mobile mb
LEFT JOIN marques m ON mb.id_marque = m.id
LEFT JOIN modeles mo ON mb.id_modele = mo.id
LEFT JOIN entites e ON mb.id_entites = e.id
LEFT JOIN users u ON mb.id_user = u.id;

-- Vue des inventaires avec détails
CREATE VIEW view_inventaires_detailles AS
SELECT 
    i.*,
    va.asset_nom,
    va.marque,
    va.modele,
    va.entite,
    va.user_nom,
    va.user_prenom,
    u.nom as responsable_nom,
    u.prenom as responsable_prenom
FROM inventaires i
LEFT JOIN view_assets_complet va ON i.asset_id = va.asset_id AND i.asset_type = va.asset_type
LEFT JOIN users u ON i.responsable_inventaire = u.id;