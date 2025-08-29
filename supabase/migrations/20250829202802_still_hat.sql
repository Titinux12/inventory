-- =====================================================
-- COMPREHENSIVE DATA POPULATION FOR INVENTORY DATA WAREHOUSE
-- =====================================================

USE inventory_dw;

-- Disable foreign key checks temporarily for easier insertion
SET FOREIGN_KEY_CHECKS = 0;

-- =====================================================
-- REFERENCE DATA
-- =====================================================

-- Marques (Brands)
INSERT INTO marques (nom, siteweb) VALUES
('Dell', 'https://www.dell.com'),
('HP', 'https://www.hp.com'),
('Lenovo', 'https://www.lenovo.com'),
('Apple', 'https://www.apple.com'),
('Microsoft', 'https://www.microsoft.com'),
('Cisco', 'https://www.cisco.com'),
('Canon', 'https://www.canon.com'),
('Epson', 'https://www.epson.com'),
('Samsung', 'https://www.samsung.com'),
('ASUS', 'https://www.asus.com'),
('Acer', 'https://www.acer.com'),
('Brother', 'https://www.brother.com'),
('Netgear', 'https://www.netgear.com'),
('TP-Link', 'https://www.tp-link.com'),
('Huawei', 'https://www.huawei.com');

-- Modèles
INSERT INTO modeles (nom, id_marque) VALUES
-- Dell models
('OptiPlex 7090', 1),
('Latitude 5520', 1),
('Inspiron 15 3000', 1),
('PowerEdge T340', 1),
-- HP models
('EliteBook 850 G8', 2),
('LaserJet Pro M404', 2),
('Pavilion Desktop', 2),
('ProBook 450 G8', 2),
-- Lenovo models
('ThinkPad X1 Carbon', 3),
('IdeaPad 3', 3),
('ThinkCentre M720', 3),
-- Apple models
('MacBook Pro 13"', 4),
('iMac 24"', 4),
('iPhone 14 Pro', 4),
('iPad Pro 11"', 4),
-- Microsoft models
('Surface Pro 8', 5),
('Surface Laptop 4', 5),
-- Cisco models
('Catalyst 2960-X', 6),
('ISR 4331', 6),
('Aironet 2802i', 6),
-- Canon models
('PIXMA TR8620', 7),
('imageRUNNER ADVANCE C3330i', 7),
-- Epson models
('WorkForce Pro WF-3720', 8),
('EcoTank ET-4760', 8),
-- Samsung models
('Galaxy S23', 9),
('Galaxy Tab S8', 9),
('Odyssey G7', 9),
-- ASUS models
('ROG Strix', 10),
('ZenBook 14', 10),
('ProArt Display', 10);

-- Entités
INSERT INTO entites (nom, code_mnemo) VALUES
('Siège Social Paris', 'SIEGE_PAR'),
('Direction Régionale Nord', 'DIR_NORD'),
('Direction Régionale Sud', 'DIR_SUD'),
('Agence Lille', 'AG_LILLE'),
('Agence Marseille', 'AG_MARS'),
('Agence Lyon', 'AG_LYON'),
('Centre de Distribution', 'CENTRE_DIST'),
('Service Informatique', 'SERV_INFO'),
('Direction Financière', 'DIR_FIN'),
('Direction Commerciale', 'DIR_COM');

-- Sites
INSERT INTO sites (nom, id_entites, id_metis_emplacement, id_nro) VALUES
('Tour Montparnasse - Siège', 1, 'METIS_001', 1),
('Bureaux Lille Centre', 2, 'METIS_002', 2),
('Campus Marseille', 3, 'METIS_003', 3),
('Agence Part-Dieu Lyon', 6, 'METIS_004', NULL),
('Entrepôt Roissy', 7, 'METIS_005', NULL),
('Data Center Aubervilliers', 8, 'METIS_006', 1),
('Bureaux La Défense', 1, 'METIS_007', 1),
('Agence Cannes', 3, 'METIS_008', 3),
('Centre Formation Nanterre', 8, 'METIS_009', NULL),
('Bureaux Bordeaux', 3, 'METIS_010', NULL);

-- NRO
INSERT INTO nro (nom, adresse, ville, id_metis_emplacement, id_site, id_entites, id_nro_details) VALUES
('NRO Paris Centre', '14 Rue de Rivoli', 'Paris', 'METIS_001', 1, 1, 'Point de raccordement principal'),
('NRO Lille Métropole', '45 Avenue de la République', 'Lille', 'METIS_002', 2, 2, 'Desserte Nord'),
('NRO Marseille Provence', '67 La Canebière', 'Marseille', 'METIS_003', 3, 3, 'Desserte Sud-Est');

-- Update sites with NRO references
UPDATE sites SET id_nro = 1 WHERE id IN (1, 6, 7);
UPDATE sites SET id_nro = 2 WHERE id = 2;
UPDATE sites SET id_nro = 3 WHERE id IN (3, 8);

-- Catégories matériel
INSERT INTO cat_materiel (nom, id_type_materiel) VALUES
('Ordinateurs Fixes', 1),
('Ordinateurs Portables', 2),
('Imprimantes Laser', 3),
('Imprimantes Jet d\'encre', 4),
('Équipements Réseau', 5),
('Écrans LCD/LED', 6),
('Téléphones Mobiles', 7),
('Tablettes', 8),
('Serveurs', 9),
('Équipements WiFi', 10);

-- Catégories logiciels
INSERT INTO cat_logiciels (nom, conform) VALUES
('Système d\'exploitation', TRUE),
('Suite Bureautique', TRUE),
('Antivirus/Sécurité', TRUE),
('Navigateurs Web', TRUE),
('Outils Développement', FALSE),
('Logiciels Métier', TRUE),
('Multimédia', FALSE),
('Utilitaires Système', TRUE),
('Messagerie', TRUE),
('Compression/Archivage', FALSE);

-- Catalogue OS
INSERT INTO catalogue_os (nom, id_version_os, conform) VALUES
('Windows 11 Pro', '11.0.22621', TRUE),
('Windows 10 Pro', '10.0.19044', TRUE),
('Windows Server 2022', '10.0.20348', TRUE),
('macOS Ventura', '13.6', TRUE),
('macOS Monterey', '12.7', TRUE),
('Ubuntu 22.04 LTS', '22.04.3', TRUE),
('CentOS Stream 9', '9.2', TRUE),
('iOS 17', '17.1', TRUE),
('Android 13', '13.0', FALSE),
('iPadOS 17', '17.1', TRUE);

-- Bureautique
INSERT INTO bureautique (nom) VALUES
('Microsoft Office 365'),
('LibreOffice'),
('Google Workspace'),
('Adobe Acrobat Pro'),
('Notepad++'),
('WinRAR'),
('7-Zip'),
('TeamViewer'),
('Zoom'),
('Microsoft Teams');

-- Sécurité
INSERT INTO securite (nom) VALUES
('Symantec Endpoint Protection'),
('McAfee Total Protection'),
('Windows Defender'),
('Kaspersky Endpoint Security'),
('Bitdefender GravityZone'),
('CrowdStrike Falcon'),
('Sophos Intercept X'),
('Trend Micro Apex One'),
('ESET Endpoint Security'),
('Malwarebytes');

-- Conformité
INSERT INTO conformite (type, nom, critere1, critere2) VALUES
('RGPD', 'Protection des données personnelles', 'Chiffrement des données', 'Traçabilité des accès'),
('ISO27001', 'Sécurité de l\'information', 'Politique de sécurité', 'Gestion des incidents'),
('SOX', 'Conformité financière', 'Contrôles internes', 'Audit trail'),
('ANSSI', 'Sécurité nationale', 'Produits qualifiés', 'Homologation'),
('PCI-DSS', 'Sécurité des paiements', 'Chiffrement des transactions', 'Tests de pénétration');

-- Mobilité
INSERT INTO mobilite (nom) VALUES
('Mobile Device Management'),
('VPN Entreprise'),
('Accès WiFi Sécurisé'),
('Synchronisation Exchange'),
('Applications Métier Mobile'),
('Géolocalisation'),
('Chiffrement Mobile'),
('Remote Wipe'),
('App Store Entreprise'),
('Conteneurisation');

-- =====================================================
-- USERS AND ORGANIZATIONAL DATA
-- =====================================================

-- Users (avec hiérarchie)
INSERT INTO users (nom, prenom, email, matricule, id_entite, id_manager) VALUES
-- Direction générale
('Dubois', 'François', 'francois.dubois@company.com', 'DG001', 1, NULL),
('Lambert', 'Catherine', 'catherine.lambert@company.com', 'DG002', 1, 1),

-- Direction Nord
('Martin', 'Jean-Pierre', 'jp.martin@company.com', 'DN001', 2, 1),
('Rousseau', 'Sylvie', 'sylvie.rousseau@company.com', 'DN002', 2, 3),
('Petit', 'Marc', 'marc.petit@company.com', 'DN003', 2, 3),

-- Direction Sud
('Moreau', 'Isabelle', 'isabelle.moreau@company.com', 'DS001', 3, 1),
('Leroy', 'Philippe', 'philippe.leroy@company.com', 'DS002', 3, 6),
('Simon', 'Nathalie', 'nathalie.simon@company.com', 'DS003', 3, 6),

-- Agences
('Durand', 'Alain', 'alain.durand@company.com', 'AL001', 4, 3),
('Roux', 'Valérie', 'valerie.roux@company.com', 'AL002', 4, 9),
('Fournier', 'Thierry', 'thierry.fournier@company.com', 'AM001', 5, 6),
('Girard', 'Céline', 'celine.girard@company.com', 'AM002', 5, 11),

-- Service Informatique
('Blanc', 'David', 'david.blanc@company.com', 'IT001', 8, 2),
('Guerin', 'Stéphane', 'stephane.guerin@company.com', 'IT002', 8, 13),
('Muller', 'Émilie', 'emilie.muller@company.com', 'IT003', 8, 13),

-- Autres services
('Vincent', 'Pascal', 'pascal.vincent@company.com', 'FIN001', 9, 2),
('Faure', 'Sandrine', 'sandrine.faure@company.com', 'COM001', 10, 2),
('Mercier', 'Julien', 'julien.mercier@company.com', 'COM002', 10, 17),
('Dupont', 'Laure', 'laure.dupont@company.com', 'IT004', 8, 13),
('Bernard', 'Nicolas', 'nicolas.bernard@company.com', 'DN004', 2, 3);

-- =====================================================
-- SOFTWARE DATA
-- =====================================================

-- Logiciels
INSERT INTO logiciels (nom, id_entites, id_marque, id_cat_logiciels, version, license_key, id_AD) VALUES
('Windows 11 Pro', 1, 5, 1, '22H2', 'VK7JG-NPHTM-C97JM-9MPGT-3V66T', 'WIN11_PRO'),
('Microsoft Office 365', 1, 5, 2, '2023', 'OFFICE365-ENTERPRISE-E3', 'OFFICE365'),
('Google Chrome', 1, NULL, 4, '120.0.6099.129', 'FREE', 'CHROME'),
('Mozilla Firefox', 1, NULL, 4, '121.0', 'FREE', 'FIREFOX'),
('Adobe Acrobat Pro', 1, NULL, 2, '2023.008.20470', 'ACROBAT-PRO-2023-001', 'ACROBAT'),
('Symantec Endpoint Protection', 1, NULL, 3, '14.3.10000.9040', 'SEP-ENTERPRISE-2023', 'SEP'),
('Visual Studio Code', 1, 5, 5, '1.85.1', 'FREE', 'VSCODE'),
('Zoom', 1, NULL, 9, '5.16.10.24420', 'ZOOM-PRO-2023', 'ZOOM'),
('Microsoft Teams', 1, 5, 9, '1.6.00.32462', 'TEAMS-ENTERPRISE', 'TEAMS'),
('WinRAR', 1, NULL, 10, '6.24', 'WINRAR-2023-ENT', 'WINRAR'),
('AutoCAD', 1, NULL, 6, '2024', 'AUTOCAD-2024-001', 'AUTOCAD'),
('SAP Business One', 1, NULL, 6, '10.0', 'SAP-B1-ENT-2023', 'SAP'),
('Salesforce Desktop', 1, NULL, 6, '2023.3', 'SF-ENTERPRISE', 'SALESFORCE'),
('macOS Ventura', 1, 4, 1, '13.6', 'MACOS-SITE-LICENSE', 'MACOS'),
('Ubuntu Desktop', 1, NULL, 1, '22.04.3', 'FREE', 'UBUNTU');

-- =====================================================
-- HARDWARE ASSETS
-- =====================================================

-- Device PC
INSERT INTO device_pc (nom, code_te, adresse_ip, id_marque, id_modele, id_entites, id_user, id_metis, id_AD, id_sccm, status) VALUES
('PC-DG-001', 'TE001001', '192.168.1.10', 1, 1, 1, 1, 'METIS_PC_001', 'AD_PC_001', 'SCCM_001', 'Active'),
('PC-DG-002', 'TE001002', '192.168.1.11', 2, 5, 1, 2, 'METIS_PC_002', 'AD_PC_002', 'SCCM_002', 'Active'),
('LAPTOP-DN-001', 'TE002001', '192.168.2.10', 3, 9, 2, 3, 'METIS_PC_003', 'AD_PC_003', 'SCCM_003', 'Active'),
('LAPTOP-DN-002', 'TE002002', '192.168.2.11', 1, 2, 2, 4, 'METIS_PC_004', 'AD_PC_004', 'SCCM_004', 'Active'),
('PC-DS-001', 'TE003001', '192.168.3.10', 2, 7, 3, 6, 'METIS_PC_005', 'AD_PC_005', 'SCCM_005', 'Active'),
('LAPTOP-DS-001', 'TE003002', '192.168.3.11', 3, 9, 3, 7, 'METIS_PC_006', 'AD_PC_006', 'SCCM_006', 'Active'),
('PC-IT-001', 'TE008001', '192.168.10.10', 1, 1, 8, 13, 'METIS_PC_007', 'AD_PC_007', 'SCCM_007', 'Active'),
('PC-IT-002', 'TE008002', '192.168.10.11', 10, 26, 8, 14, 'METIS_PC_008', 'AD_PC_008', 'SCCM_008', 'Active'),
('LAPTOP-FIN-001', 'TE009001', '192.168.4.10', 2, 5, 9, 16, 'METIS_PC_009', 'AD_PC_009', 'SCCM_009', 'Active'),
('PC-COM-001', 'TE010001', '192.168.5.10', 1, 1, 10, 17, 'METIS_PC_010', 'AD_PC_010', 'SCCM_010', 'Active'),
('LAPTOP-AG-001', 'TE004001', '192.168.6.10', 11, NULL, 4, 9, 'METIS_PC_011', 'AD_PC_011', 'SCCM_011', 'Maintenance'),
('PC-SPARE-001', 'TE000001', NULL, 1, 1, 8, NULL, 'METIS_PC_012', NULL, 'SCCM_012', 'Inactive');

-- PDT (Portable Data Terminals)
INSERT INTO pdt (nom, code_te, adresse_ip, id_marque, id_modele, id_entites, id_user, id_metis, id_AD, id_sccm, status) VALUES
('PDT-ENTREPOT-001', 'PDT001', '192.168.20.10', 9, NULL, 7, 5, 'METIS_PDT_001', 'AD_PDT_001', 'SCCM_PDT_001', 'Active'),
('PDT-ENTREPOT-002', 'PDT002', '192.168.20.11', 9, NULL, 7, 12, 'METIS_PDT_002', 'AD_PDT_002', 'SCCM_PDT_002', 'Active'),
('PDT-MAGASIN-001', 'PDT003', '192.168.6.20', 2, NULL, 4, 10, 'METIS_PDT_003', 'AD_PDT_003', 'SCCM_PDT_003', 'Active'),
('PDT-RECEPTION-001', 'PDT004', '192.168.1.20', 1, NULL, 1, 19, 'METIS_PDT_004', 'AD_PDT_004', 'SCCM_PDT_004', 'Active');

-- Mobile
INSERT INTO mobile (nom, code_te, adresse_ip, id_marque, id_modele, id_entites, id_user, numero_telephone, imei, id_metis, id_wso, status) VALUES
('iPhone-DG-001', 'MOB001', NULL, 4, 15, 1, 1, '+33123456789', '123456789012345', 'METIS_MOB_001', 'WSO_001', 'Active'),
('iPhone-DG-002', 'MOB002', NULL, 4, 15, 1, 2, '+33123456790', '123456789012346', 'METIS_MOB_002', 'WSO_002', 'Active'),
('Samsung-DN-001', 'MOB003', NULL, 9, 23, 2, 3, '+33123456791', '123456789012347', 'METIS_MOB_003', 'WSO_003', 'Active'),
('iPhone-DS-001', 'MOB004', NULL, 4, 15, 3, 6, '+33123456792', '123456789012348', 'METIS_MOB_004', 'WSO_004', 'Active'),
('Samsung-IT-001', 'MOB005', NULL, 9, 23, 8, 13, '+33123456793', '123456789012349', 'METIS_MOB_005', 'WSO_005', 'Active'),
('iPad-COM-001', 'TAB001', NULL, 4, 16, 10, 17, '+33123456794', '123456789012350', 'METIS_TAB_001', 'WSO_006', 'Active'),
('Samsung-TAB-001', 'TAB002', NULL, 9, 24, 8, 14, '+33123456795', '123456789012351', 'METIS_TAB_002', 'WSO_007', 'Active');

-- Imprimantes
INSERT INTO imprimantes (nom, adresse_ip, id_marque, id_modele, id_entites, id_dhcp, id_metis, id_AD, id_AP, status) VALUES
('Imprimante-Bureaux-RDC', '192.168.1.100', 2, 6, 1, 'DHCP_001', 'METIS_IMP_001', 'AD_IMP_001', 'AP_001', 'Active'),
('Imprimante-Direction-3e', '192.168.1.101', 7, 19, 1, 'DHCP_002', 'METIS_IMP_002', 'AD_IMP_002', 'AP_002', 'Active'),
('Imprimante-Nord-Accueil', '192.168.2.100', 8, 21, 2, 'DHCP_003', 'METIS_IMP_003', 'AD_IMP_003', 'AP_003', 'Active'),
('Imprimante-Sud-Bureau', '192.168.3.100', 2, 6, 3, 'DHCP_004', 'METIS_IMP_004', 'AD_IMP_004', 'AP_004', 'Active'),
('Imprimante-IT-Couleur', '192.168.10.100', 7, 20, 8, 'DHCP_005', 'METIS_IMP_005', 'AD_IMP_005', 'AP_005', 'Active'),
('Imprimante-Entrepot', '192.168.20.100', 12, NULL, 7, 'DHCP_006', 'METIS_IMP_006', 'AD_IMP_006', 'AP_006', 'Maintenance');

-- Matériel Réseaux
INSERT INTO mat_reseaux (type, id_modele, id_marque, hostname, adresse_ip, id_nro, status) VALUES
('Switch', 17, 6, 'SW-SIEGE-001', '192.168.1.1', 1, 'Active'),
('Router', 18, 6, 'RTR-SIEGE-001', '192.168.1.254', 1, 'Active'),
('Switch', 17, 6, 'SW-NORD-001', '192.168.2.1', 2, 'Active'),
('Access Point', 19, 6, 'AP-SIEGE-001', '192.168.1.50', 1, 'Active'),
('Access Point', 19, 6, 'AP-SIEGE-002', '192.168.1.51', 1, 'Active'),
('Firewall', NULL, 6, 'FW-MAIN-001', '10.0.0.1', 1, 'Active'),
('Switch', NULL, 13, 'SW-SUD-001', '192.168.3.1', 3, 'Active'),
('Access Point', NULL, 14, 'AP-ENTREPOT-001', '192.168.20.50', NULL, 'Active');

-- WiFi
INSERT INTO wifi (nom, SSID, id_wifi_details, id_site, id_entites, security_type, status) VALUES
('WiFi Siège Principal', 'COMPANY_MAIN', 'Réseau principal sécurisé', 1, 1, 'WPA3', 'Active'),
('WiFi Invités Siège', 'COMPANY_GUEST', 'Réseau invités avec portail captif', 1, 1, 'WPA2', 'Active'),
('WiFi Nord', 'COMPANY_NORD', 'Réseau régional Nord', 2, 2, 'WPA3', 'Active'),
('WiFi Sud', 'COMPANY_SUD', 'Réseau régional Sud', 3, 3, 'WPA3', 'Active'),
('WiFi IT', 'COMPANY_IT', 'Réseau service informatique', 6, 8, 'WPA3', 'Active'),
('WiFi Entrepôt', 'COMPANY_WAREHOUSE', 'Réseau entrepôt et logistique', 5, 7, 'WPA2', 'Active');

-- PESCA
INSERT INTO pesca (nom, adresse, ville, id_metis_emplacement, id_site, id_pesca_details, id_entites) VALUES
('PESCA Paris Centre', '14 Rue de Rivoli', 'Paris', 'METIS_001', 1, 'Point d\'accès principal', 1),
('PESCA Lille Métropole', '45 Avenue de la République', 'Lille', 'METIS_002', 2, 'Point d\'accès Nord', 2),
('PESCA Marseille', '67 La Canebière', 'Marseille', 'METIS_003', 3, 'Point d\'accès Sud', 3),
('PESCA Lyon Part-Dieu', '123 Rue de la Part-Dieu', 'Lyon', 'METIS_004', 4, 'Point d\'accès régional', 6);

-- Écrans
INSERT INTO ecrans (nom, id_marque, id_modele, id_user, id_entites, taille_pouces, resolution, type_ecran, id_metis, id_AD, status) VALUES
('Ecran-DG-001', 1, NULL, 1, 1, 27.0, '2560x1440', 'LED', 'METIS_SCR_001', 'AD_SCR_001', 'Active'),
('Ecran-DG-002', 9, 25, 2, 1, 24.0, '1920x1080', 'LED', 'METIS_SCR_002', 'AD_SCR_002', 'Active'),
('Ecran-DN-001', 10, 28, 3, 2, 24.0, '1920x1080', 'LED', 'METIS_SCR_003', 'AD_SCR_003', 'Active'),
('Ecran-DN-002', 1, NULL, 4, 2, 22.0, '1920x1080', 'LED', 'METIS_SCR_004', 'AD_SCR_004', 'Active'),
('Ecran-DS-001', 2, NULL, 6, 3, 27.0, '2560x1440', 'LED', 'METIS_SCR_005', 'AD_SCR_005', 'Active'),
('Ecran-IT-001', 10, 28, 13, 8, 32.0, '3840x2160', 'LED', 'METIS_SCR_006', 'AD_SCR_006', 'Active'),
('Ecran-IT-002', 1, NULL, 14, 8, 24.0, '1920x1080', 'LED', 'METIS_SCR_007', 'AD_SCR_007', 'Active'),
('Ecran-FIN-001', 2, NULL, 16, 9, 24.0, '1920x1080', 'LED', 'METIS_SCR_008', 'AD_SCR_008', 'Active'),
('Ecran-COM-001', 9, 25, 17, 10, 27.0, '2560x1440', 'LED', 'METIS_SCR_009', 'AD_SCR_009', 'Active'),
('Ecran-SPARE-001', 1, NULL, NULL, 8, 22.0, '1920x1080', 'LED', 'METIS_SCR_010', NULL, 'Inactive');

-- =====================================================
-- ASSOCIATIONS AND RELATIONSHIPS
-- =====================================================

-- Device-Logiciels associations
INSERT INTO device_logiciels (device_id, device_type, logiciel_id, date_installation, version_installee, statut) VALUES
-- PC-DG-001 (François Dubois)
(1, 'device_pc', 1, '2024-01-15', '22H2', 'Installed'),
(1, 'device_pc', 2, '2024-01-15', '2023', 'Installed'),
(1, 'device_pc', 3, '2024-01-15', '120.0.6099.129', 'Installed'),
(1, 'device_pc', 6, '2024-01-15', '14.3.10000.9040', 'Installed'),
(1, 'device_pc', 9, '2024-01-15', '1.6.00.32462', 'Installed'),

-- PC-DG-002 (Catherine Lambert)
(2, 'device_pc', 1, '2024-01-20', '22H2', 'Installed'),
(2, 'device_pc', 2, '2024-01-20', '2023', 'Installed'),
(2, 'device_pc', 4, '2024-01-20', '121.0', 'Installed'),
(2, 'device_pc', 6, '2024-01-20', '14.3.10000.9040', 'Installed'),

-- LAPTOP-DN-001 (Jean-Pierre Martin)
(3, 'device_pc', 1, '2024-02-01', '22H2', 'Installed'),
(3, 'device_pc', 2, '2024-02-01', '2023', 'Installed'),
(3, 'device_pc', 3, '2024-02-01', '120.0.6099.129', 'Installed'),
(3, 'device_pc', 7, '2024-02-01', '1.85.1', 'Installed'),

-- PC-IT-001 (David Blanc - IT Manager)
(7, 'device_pc', 1, '2024-01-10', '22H2', 'Installed'),
(7, 'device_pc', 2, '2024-01-10', '2023', 'Installed'),
(7, 'device_pc', 7, '2024-01-10', '1.85.1', 'Installed'),
(7, 'device_pc', 11, '2024-01-10', '2024', 'Installed'),

-- Mobile devices software
(1, 'mobile', 14, '2024-01-15', '13.6', 'Installed'),
(2, 'mobile', 14, '2024-01-20', '13.6', 'Installed'),
(3, 'mobile', 9, '2024-02-01', '13.0', 'Installed');

-- User-Sites associations
INSERT INTO user_sites (user_id, site_id, role, access_level) VALUES
-- Direction générale - accès à tous les sites
(1, 1, 'Directeur Général', 'Admin'),
(1, 2, 'Directeur Général', 'Admin'),
(1, 3, 'Directeur Général', 'Admin'),
(2, 1, 'Directrice Adjointe', 'Admin'),

-- Direction Nord
(3, 2, 'Directeur Régional', 'Admin'),
(4, 2, 'Responsable RH', 'Write'),
(5, 2, 'Technicien', 'Read'),

-- Direction Sud
(6, 3, 'Directrice Régionale', 'Admin'),
(7, 3, 'Responsable Commercial', 'Write'),
(8, 3, 'Assistante', 'Read'),

-- Agences
(9, 4, 'Responsable Agence', 'Admin'),
(10, 4, 'Conseiller', 'Write'),
(11, 5, 'Responsable Agence', 'Admin'),
(12, 5, 'Conseiller', 'Write'),

-- Service IT - accès à tous les sites
(13, 1, 'Responsable IT', 'Admin'),
(13, 6, 'Responsable IT', 'Admin'),
(14, 6, 'Technicien IT', 'Write'),
(15, 6, 'Technicien IT', 'Write');

-- =====================================================
-- INVENTORY RECORDS
-- =====================================================

-- Inventaires
INSERT INTO inventaires (asset_id, asset_type, numero_inventaire, date_inventaire, responsable_inventaire, statut_inventaire, valeur_acquisition, date_acquisition, duree_amortissement, commentaires) VALUES
-- PCs
(1, 'device_pc', 'INV-2024-001', '2024-12-15', 13, 'Validé', 1200.00, '2024-01-15', 36, 'PC Direction - État excellent'),
(2, 'device_pc', 'INV-2024-002', '2024-12-15', 13, 'Validé', 1350.00, '2024-01-20', 36, 'PC Direction Adjointe'),
(3, 'device_pc', 'INV-2024-003', '2024-12-16', 14, 'Validé', 1100.00, '2024-02-01', 36, 'Laptop Direction Nord'),
(4, 'device_pc', 'INV-2024-004', '2024-12-16', 14, 'En cours', 950.00, '2024-02-05', 36, 'Laptop RH Nord'),
(5, 'device_pc', 'INV-2024-005', '2024-12-17', 15, 'Validé', 1250.00, '2024-01-25', 36, 'PC Direction Sud'),
(7, 'device_pc', 'INV-2024-006', '2024-12-17', 13, 'Validé', 1400.00, '2024-01-10', 36, 'PC IT Manager - Configuration avancée'),

-- Mobile devices
(1, 'mobile', 'INV-2024-007', '2024-12-18', 13, 'Validé', 899.00, '2024-01-15', 24, 'iPhone Direction'),
(2, 'mobile', 'INV-2024-008', '2024-12-18', 13, 'Validé', 899.00, '2024-01-20', 24, 'iPhone Direction Adjointe'),
(3, 'mobile', 'INV-2024-009', '2024-12-18', 14, 'Validé', 750.00, '2024-02-01', 24, 'Samsung Direction Nord'),

-- Imprimantes
(1, 'imprimantes', 'INV-2024-010', '2024-12-19', 15, 'Validé', 450.00, '2024-01-10', 60, 'Imprimante bureaux RDC'),
(2, 'imprimantes', 'INV-2024-011', '2024-12-19', 15, 'Validé', 1200.00, '2024-01-12', 60, 'Imprimante couleur direction'),
(3, 'imprimantes', 'INV-2024-012', '2024-12-19', 14, 'En cours', 380.00, '2024-02-15', 60, 'Imprimante Nord'),

-- Écrans
(1, 'ecrans', 'INV-2024-013', '2024-12-20', 13, 'Validé', 320.00, '2024-01-15', 48, 'Écran 27" Direction'),
(2, 'ecrans', 'INV-2024-014', '2024-12-20', 13, 'Validé', 280.00, '2024-01-20', 48, 'Écran 24" Direction Adjointe'),
(6, 'ecrans', 'INV-2024-015', '2024-12-20', 13, 'Validé', 650.00, '2024-01-10', 48, 'Écran 32" 4K IT Manager'),

-- PDT
(1, 'pdt', 'INV-2024-016', '2024-12-21', 15, 'Validé', 850.00, '2024-03-01', 36, 'PDT Entrepôt principal'),
(2, 'pdt', 'INV-2024-017', '2024-12-21', 15, 'À revoir', 850.00, '2024-03-05', 36, 'PDT Entrepôt - Écran fissuré'),

-- Matériel réseau
(1, 'mat_reseaux', 'INV-2024-018', '2024-12-22', 13, 'Validé', 2500.00, '2024-01-05', 60, 'Switch principal siège'),
(2, 'mat_reseaux', 'INV-2024-019', '2024-12-22', 13, 'Validé', 3200.00, '2024-01-05', 60, 'Routeur principal'),
(6, 'mat_reseaux', 'INV-2024-020', '2024-12-22', 13, 'Validé', 4500.00, '2024-01-03', 60, 'Firewall principal');

-- =====================================================
-- ADDITIONAL SAMPLE DATA
-- =====================================================

-- Plus d'utilisateurs pour les tests
INSERT INTO users (nom, prenom, email, matricule, id_entite, id_manager, active) VALUES
('Lefevre', 'Antoine', 'antoine.lefevre@company.com', 'AG001', 4, 9, TRUE),
('Moreau', 'Julie', 'julie.moreau@company.com', 'AG002', 5, 11, TRUE),
('Garnier', 'Christophe', 'christophe.garnier@company.com', 'IT005', 8, 13, TRUE),
('Roussel', 'Martine', 'martine.roussel@company.com', 'FIN002', 9, 16, TRUE),
('Andre', 'Fabrice', 'fabrice.andre@company.com', 'COM003', 10, 17, TRUE),
('Remy', 'Sylvain', 'sylvain.remy@company.com', 'DIST001', 7, 2, TRUE),
('Perrin', 'Agnès', 'agnes.perrin@company.com', 'DIST002', 7, 26, TRUE),
('Clement', 'Olivier', 'olivier.clement@company.com', 'IT006', 8, 13, FALSE);

-- Plus de devices
INSERT INTO device_pc (nom, code_te, adresse_ip, id_marque, id_modele, id_entites, id_user, id_metis, id_AD, id_sccm, status) VALUES
('PC-AG-LILLE-001', 'TE004002', '192.168.6.11', 11, NULL, 4, 21, 'METIS_PC_013', 'AD_PC_013', 'SCCM_013', 'Active'),
('PC-AG-MARS-001', 'TE005001', '192.168.7.10', 1, 1, 5, 22, 'METIS_PC_014', 'AD_PC_014', 'SCCM_014', 'Active'),
('LAPTOP-DIST-001', 'TE007001', '192.168.20.12', 3, 9, 7, 26, 'METIS_PC_015', 'AD_PC_015', 'SCCM_015', 'Active'),
('PC-FORMATION-001', 'TE008003', '192.168.11.10', 1, 1, 8, NULL, 'METIS_PC_016', NULL, 'SCCM_016', 'Inactive');

-- Plus de mobiles
INSERT INTO mobile (nom, code_te, id_marque, id_modele, id_entites, id_user, numero_telephone, imei, id_metis, id_wso, status) VALUES
('iPhone-AG-001', 'MOB006', 4, 15, 4, 21, '+33123456796', '123456789012352', 'METIS_MOB_006', 'WSO_008', 'Active'),
('Samsung-DIST-001', 'MOB007', 9, 23, 7, 26, '+33123456797', '123456789012353', 'METIS_MOB_007', 'WSO_009', 'Active'),
('iPhone-FIN-001', 'MOB008', 4, 15, 9, 16, '+33123456798', '123456789012354', 'METIS_MOB_008', 'WSO_010', 'Active');

-- Plus d'écrans
INSERT INTO ecrans (nom, id_marque, id_modele, id_user, id_entites, taille_pouces, resolution, type_ecran, id_metis, id_AD, status) VALUES
('Ecran-AG-001', 2, NULL, 21, 4, 22.0, '1920x1080', 'LED', 'METIS_SCR_011', 'AD_SCR_011', 'Active'),
('Ecran-DIST-001', 1, NULL, 26, 7, 24.0, '1920x1080', 'LED', 'METIS_SCR_012', 'AD_SCR_012', 'Active'),
('Ecran-FORMATION-001', 10, 28, NULL, 8, 24.0, '1920x1080', 'LED', 'METIS_SCR_013', NULL, 'Inactive');

-- Plus d'associations logiciels
INSERT INTO device_logiciels (device_id, device_type, logiciel_id, date_installation, version_installee, statut) VALUES
-- Autres PCs
(13, 'device_pc', 1, '2024-11-01', '22H2', 'Installed'),
(13, 'device_pc', 2, '2024-11-01', '2023', 'Installed'),
(13, 'device_pc', 3, '2024-11-01', '120.0.6099.129', 'Installed'),

(14, 'device_pc', 1, '2024-10-15', '22H2', 'Installed'),
(14, 'device_pc', 2, '2024-10-15', '2023', 'Installed'),
(14, 'device_pc', 12, '2024-10-15', '10.0', 'Installed'),

-- PDT software
(1, 'pdt', 1, '2024-03-01', '22H2', 'Installed'),
(2, 'pdt', 1, '2024-03-05', '22H2', 'Installed');

-- Plus d'inventaires
INSERT INTO inventaires (asset_id, asset_type, numero_inventaire, date_inventaire, responsable_inventaire, statut_inventaire, valeur_acquisition, date_acquisition, duree_amortissement, commentaires) VALUES
(13, 'device_pc', 'INV-2024-021', '2024-12-23', 14, 'Validé', 890.00, '2024-11-01', 36, 'PC Agence Lille'),
(14, 'device_pc', 'INV-2024-022', '2024-12-23', 15, 'Validé', 1150.00, '2024-10-15', 36, 'PC Agence Marseille'),
(6, 'mobile', 'INV-2024-023', '2024-12-23', 14, 'Validé', 899.00, '2024-11-01', 24, 'iPhone Agence'),
(7, 'mobile', 'INV-2024-024', '2024-12-23', 15, 'En cours', 750.00, '2024-11-15', 24, 'Samsung Distribution'),
(11, 'ecrans', 'INV-2024-025', '2024-12-23', 14, 'Validé', 250.00, '2024-11-01', 48, 'Écran Agence Lille'),
(4, 'imprimantes', 'INV-2024-026', '2024-12-24', 15, 'Validé', 420.00, '2024-02-20', 60, 'Imprimante Sud'),
(3, 'pdt', 'INV-2024-027', '2024-12-24', 15, 'Anomalie', 850.00, '2024-03-10', 36, 'PDT Magasin - Problème batterie');

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- =====================================================
-- VERIFICATION QUERIES
-- =====================================================

-- Vérification du nombre d'enregistrements par table
SELECT 'entites' as table_name, COUNT(*) as count FROM entites
UNION ALL
SELECT 'sites', COUNT(*) FROM sites
UNION ALL
SELECT 'users', COUNT(*) FROM users
UNION ALL
SELECT 'marques', COUNT(*) FROM marques
UNION ALL
SELECT 'modeles', COUNT(*) FROM modeles
UNION ALL
SELECT 'device_pc', COUNT(*) FROM device_pc
UNION ALL
SELECT 'mobile', COUNT(*) FROM mobile
UNION ALL
SELECT 'imprimantes', COUNT(*) FROM imprimantes
UNION ALL
SELECT 'ecrans', COUNT(*) FROM ecrans
UNION ALL
SELECT 'logiciels', COUNT(*) FROM logiciels
UNION ALL
SELECT 'inventaires', COUNT(*) FROM inventaires
UNION ALL
SELECT 'device_logiciels', COUNT(*) FROM device_logiciels
ORDER BY table_name;

-- Vérification des relations
SELECT 
    'Assets par entité' as verification,
    e.nom as entite,
    COUNT(DISTINCT d.id) as nb_pcs,
    COUNT(DISTINCT m.id) as nb_mobiles,
    COUNT(DISTINCT i.id) as nb_imprimantes
FROM entites e
LEFT JOIN device_pc d ON e.id = d.id_entites
LEFT JOIN mobile m ON e.id = m.id_entites  
LEFT JOIN imprimantes i ON e.id = i.id_entites
GROUP BY e.id, e.nom
ORDER BY e.nom;