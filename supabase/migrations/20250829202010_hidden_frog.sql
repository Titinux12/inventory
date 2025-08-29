-- =====================================================
-- SAMPLE DATA FOR INVENTORY DATA WAREHOUSE
-- =====================================================

USE inventory_dw;

-- Marques
INSERT INTO marques (nom, siteweb) VALUES
('Dell', 'https://www.dell.com'),
('HP', 'https://www.hp.com'),
('Lenovo', 'https://www.lenovo.com'),
('Apple', 'https://www.apple.com'),
('Microsoft', 'https://www.microsoft.com'),
('Cisco', 'https://www.cisco.com'),
('Canon', 'https://www.canon.com'),
('Epson', 'https://www.epson.com');

-- Entités
INSERT INTO entites (nom, code_mnemo) VALUES
('Siège Social', 'SIEGE'),
('Filiale Nord', 'FIL_NORD'),
('Filiale Sud', 'FIL_SUD'),
('Agence Paris', 'AG_PAR'),
('Agence Lyon', 'AG_LYO');

-- Modèles (pour quelques marques)
INSERT INTO modeles (nom, id_marque) VALUES
('OptiPlex 7090', 1),  -- Dell
('Latitude 5520', 1),   -- Dell
('EliteBook 850', 2),   -- HP
('LaserJet Pro M404', 2), -- HP
('ThinkPad X1 Carbon', 3), -- Lenovo
('MacBook Pro 13"', 4), -- Apple
('Surface Pro 8', 5),   -- Microsoft
('Catalyst 2960', 6),   -- Cisco
('PIXMA TR8620', 7),    -- Canon
('WorkForce Pro WF-3720', 8); -- Epson

-- Catégories matériel
INSERT INTO cat_materiel (nom, id_type_materiel) VALUES
('Ordinateurs Fixes', 1),
('Ordinateurs Portables', 2),
('Imprimantes', 3),
('Équipements Réseau', 4),
('Écrans', 5),
('Mobiles', 6);

-- Catégories logiciels
INSERT INTO cat_logiciels (nom, conform) VALUES
('Système d\'exploitation', TRUE),
('Bureautique', TRUE),
('Sécurité', TRUE),
('Développement', FALSE),
('Multimédia', FALSE);

-- Sites
INSERT INTO sites (nom, id_entites, id_metis_emplacement) VALUES
('Site Principal Paris', 1, 'METIS_001'),
('Bureau Lille', 2, 'METIS_002'),
('Bureau Marseille', 3, 'METIS_003'),
('Agence Champs-Élysées', 4, 'METIS_004'),
('Agence Part-Dieu', 5, 'METIS_005');

-- NRO
INSERT INTO nro (nom, adresse, ville, id_metis_emplacement, id_site, id_entites) VALUES
('NRO Paris Centre', '123 Rue de Rivoli', 'Paris', 'METIS_001', 1, 1),
('NRO Lille Nord', '45 Avenue de la République', 'Lille', 'METIS_002', 2, 2),
('NRO Marseille Sud', '67 Canebière', 'Marseille', 'METIS_003', 3, 3);

-- Users
INSERT INTO users (nom, prenom, email, matricule, id_entite) VALUES
('Dupont', 'Jean', 'jean.dupont@company.com', 'EMP001', 1),
('Martin', 'Marie', 'marie.martin@company.com', 'EMP002', 1),
('Durand', 'Pierre', 'pierre.durand@company.com', 'EMP003', 2),
('Leroy', 'Sophie', 'sophie.leroy@company.com', 'EMP004', 3),
('Moreau', 'Antoine', 'antoine.moreau@company.com', 'EMP005', 1);

-- Mise à jour des managers
UPDATE users SET id_manager = 1 WHERE id IN (2, 5);
UPDATE users SET id_manager = 3 WHERE id = 4;

-- Catalogue OS
INSERT INTO catalogue_os (nom, id_version_os, conform) VALUES
('Windows 11 Pro', '11.0.22000', TRUE),
('Windows 10 Pro', '10.0.19044', TRUE),
('macOS Monterey', '12.6', TRUE),
('Ubuntu 22.04 LTS', '22.04', TRUE),
('CentOS 7', '7.9', FALSE);

-- Logiciels
INSERT INTO logiciels (nom, id_entites, id_marque, id_cat_logiciels, version) VALUES
('Microsoft Office 365', 1, 5, 2, '2023'),
('Windows 11 Pro', 1, 5, 1, '22H2'),
('Antivirus Symantec', 1, NULL, 3, '14.3'),
('Adobe Acrobat Pro', 1, NULL, 2, '2023'),
('Google Chrome', 1, NULL, 2, '120.0');

-- Device PC
INSERT INTO device_pc (nom, code_te, adresse_ip, id_marque, id_modele, id_entites, id_user) VALUES
('PC-001-SIEGE', 'TE001', '192.168.1.10', 1, 1, 1, 1),
('PC-002-SIEGE', 'TE002', '192.168.1.11', 2, 3, 1, 2),
('PC-003-NORD', 'TE003', '192.168.2.10', 1, 1, 2, 3),
('PC-004-SUD', 'TE004', '192.168.3.10', 3, 5, 3, 4);

-- PDT
INSERT INTO pdt (nom, code_te, adresse_ip, id_marque, id_modele, id_entites, id_user) VALUES
('PDT-001-MAGASIN', 'PDT001', '192.168.1.20', 2, NULL, 1, 1),
('PDT-002-ENTREPOT', 'PDT002', '192.168.2.20', 1, NULL, 2, 3);

-- Imprimantes
INSERT INTO imprimantes (nom, adresse_ip, id_marque, id_modele, id_entites) VALUES
('Imprimante-Bureaux-1', '192.168.1.100', 2, 4, 1),
('Imprimante-Accueil', '192.168.1.101', 7, 9, 1),
('Imprimante-Nord-1', '192.168.2.100', 8, 10, 2);

-- Mobile
INSERT INTO mobile (nom, code_te, id_marque, id_modele, id_entites, id_user, numero_telephone, imei) VALUES
('iPhone-DIR-001', 'MOB001', 4, NULL, 1, 1, '+33123456789', '123456789012345'),
('Samsung-COM-001', 'MOB002', NULL, NULL, 1, 2, '+33123456790', '123456789012346');

-- Écrans
INSERT INTO ecrans (nom, id_marque, id_modele, id_user, id_entites, taille_pouces, resolution) VALUES
('Ecran-001', 1, NULL, 1, 1, 24.0, '1920x1080'),
('Ecran-002', 2, NULL, 2, 1, 27.0, '2560x1440'),
('Ecran-003', 1, NULL, 3, 2, 22.0, '1920x1080');

-- Inventaires
INSERT INTO inventaires (asset_id, asset_type, numero_inventaire, date_inventaire, responsable_inventaire, statut_inventaire, valeur_acquisition) VALUES
(1, 'device_pc', 'INV-2025-001', '2025-01-15', 1, 'Validé', 1200.00),
(2, 'device_pc', 'INV-2025-002', '2025-01-15', 1, 'Validé', 1350.00),
(1, 'imprimantes', 'INV-2025-003', '2025-01-15', 2, 'En cours', 450.00),
(1, 'mobile', 'INV-2025-004', '2025-01-15', 1, 'Validé', 899.00);

-- Association Device-Logiciels
INSERT INTO device_logiciels (device_id, device_type, logiciel_id, date_installation, version_installee) VALUES
(1, 'device_pc', 1, '2025-01-10', '2023'),
(1, 'device_pc', 2, '2025-01-10', '22H2'),
(2, 'device_pc', 1, '2025-01-10', '2023'),
(2, 'device_pc', 5, '2025-01-10', '120.0');