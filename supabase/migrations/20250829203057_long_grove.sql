-- =====================================================
-- REQUÊTES DE VÉRIFICATION ET VALIDATION DES DONNÉES
-- =====================================================

USE inventory_dw;

-- =====================================================
-- VÉRIFICATIONS DE BASE
-- =====================================================

-- 1. Comptage par table
SELECT 'COMPTAGE PAR TABLE' as section, '' as detail, '' as valeur
UNION ALL
SELECT 'entites', 'Nombre d\'entités', CAST(COUNT(*) AS CHAR) FROM entites
UNION ALL
SELECT 'sites', 'Nombre de sites', CAST(COUNT(*) AS CHAR) FROM sites
UNION ALL
SELECT 'users', 'Nombre d\'utilisateurs', CAST(COUNT(*) AS CHAR) FROM users
UNION ALL
SELECT 'device_pc', 'Nombre de PCs', CAST(COUNT(*) AS CHAR) FROM device_pc
UNION ALL
SELECT 'mobile', 'Nombre de mobiles', CAST(COUNT(*) AS CHAR) FROM mobile
UNION ALL
SELECT 'imprimantes', 'Nombre d\'imprimantes', CAST(COUNT(*) AS CHAR) FROM imprimantes
UNION ALL
SELECT 'inventaires', 'Nombre d\'inventaires', CAST(COUNT(*) AS CHAR) FROM inventaires;

-- =====================================================
-- VÉRIFICATIONS DES RELATIONS
-- =====================================================

-- 2. Assets par entité
SELECT 
    'RÉPARTITION PAR ENTITÉ' as section,
    e.nom as detail,
    CONCAT(
        'PCs: ', COALESCE(COUNT(DISTINCT d.id), 0),
        ' | Mobiles: ', COALESCE(COUNT(DISTINCT m.id), 0),
        ' | Imprimantes: ', COALESCE(COUNT(DISTINCT i.id), 0),
        ' | Écrans: ', COALESCE(COUNT(DISTINCT ec.id), 0)
    ) as valeur
FROM entites e
LEFT JOIN device_pc d ON e.id = d.id_entites
LEFT JOIN mobile m ON e.id = m.id_entites  
LEFT JOIN imprimantes i ON e.id = i.id_entites
LEFT JOIN ecrans ec ON e.id = ec.id_entites
GROUP BY e.id, e.nom
ORDER BY e.nom;

-- 3. Utilisateurs par entité avec assets assignés
SELECT 
    'UTILISATEURS ET ASSETS' as section,
    CONCAT(u.nom, ' ', u.prenom, ' (', e.nom, ')') as detail,
    CONCAT(
        'PCs: ', COALESCE(COUNT(DISTINCT d.id), 0),
        ' | Mobiles: ', COALESCE(COUNT(DISTINCT m.id), 0),
        ' | Écrans: ', COALESCE(COUNT(DISTINCT ec.id), 0)
    ) as valeur
FROM users u
JOIN entites e ON u.id_entite = e.id
LEFT JOIN device_pc d ON u.id = d.id_user
LEFT JOIN mobile m ON u.id = m.id_user
LEFT JOIN ecrans ec ON u.id = ec.id_user
WHERE u.active = TRUE
GROUP BY u.id, u.nom, u.prenom, e.nom
HAVING COUNT(DISTINCT d.id) > 0 OR COUNT(DISTINCT m.id) > 0 OR COUNT(DISTINCT ec.id) > 0
ORDER BY e.nom, u.nom;

-- =====================================================
-- VÉRIFICATIONS DE COHÉRENCE
-- =====================================================

-- 4. Assets sans utilisateur assigné
SELECT 
    'ASSETS NON ASSIGNÉS' as section,
    asset_type as detail,
    CONCAT('Nombre: ', COUNT(*)) as valeur
FROM (
    SELECT 'device_pc' as asset_type, nom FROM device_pc WHERE id_user IS NULL
    UNION ALL
    SELECT 'mobile', nom FROM mobile WHERE id_user IS NULL
    UNION ALL
    SELECT 'ecrans', nom FROM ecrans WHERE id_user IS NULL
) as unassigned_assets
GROUP BY asset_type;

-- 5. Inventaires par statut
SELECT 
    'INVENTAIRES PAR STATUT' as section,
    statut_inventaire as detail,
    CONCAT('Nombre: ', COUNT(*), ' | Valeur totale: ', FORMAT(SUM(valeur_acquisition), 2), '€') as valeur
FROM inventaires
GROUP BY statut_inventaire
ORDER BY statut_inventaire;

-- 6. Top marques utilisées
SELECT 
    'TOP MARQUES' as section,
    m.nom as detail,
    CONCAT('Assets: ', COUNT(*)) as valeur
FROM marques m
JOIN (
    SELECT id_marque FROM device_pc WHERE id_marque IS NOT NULL
    UNION ALL
    SELECT id_marque FROM mobile WHERE id_marque IS NOT NULL
    UNION ALL
    SELECT id_marque FROM imprimantes WHERE id_marque IS NOT NULL
    UNION ALL
    SELECT id_marque FROM ecrans WHERE id_marque IS NOT NULL
) as all_assets ON m.id = all_assets.id_marque
GROUP BY m.id, m.nom
ORDER BY COUNT(*) DESC
LIMIT 10;

-- =====================================================
-- VÉRIFICATIONS TECHNIQUES
-- =====================================================

-- 7. Adresses IP utilisées
SELECT 
    'ADRESSES IP' as section,
    'Plages utilisées' as detail,
    GROUP_CONCAT(DISTINCT SUBSTRING_INDEX(adresse_ip, '.', 3) ORDER BY adresse_ip) as valeur
FROM (
    SELECT adresse_ip FROM device_pc WHERE adresse_ip IS NOT NULL
    UNION ALL
    SELECT adresse_ip FROM pdt WHERE adresse_ip IS NOT NULL
    UNION ALL
    SELECT adresse_ip FROM imprimantes WHERE adresse_ip IS NOT NULL
    UNION ALL
    SELECT adresse_ip FROM mat_reseaux WHERE adresse_ip IS NOT NULL
) as all_ips;

-- 8. Logiciels les plus installés
SELECT 
    'LOGICIELS POPULAIRES' as section,
    l.nom as detail,
    CONCAT('Installations: ', COUNT(dl.id)) as valeur
FROM logiciels l
JOIN device_logiciels dl ON l.id = dl.logiciel_id
GROUP BY l.id, l.nom
ORDER BY COUNT(dl.id) DESC
LIMIT 10;

-- =====================================================
-- VÉRIFICATIONS DE QUALITÉ DES DONNÉES
-- =====================================================

-- 9. Données manquantes critiques
SELECT 'DONNÉES MANQUANTES' as section, 'Détail' as detail, 'Nombre' as valeur
UNION ALL
SELECT 'Users sans email', '', CAST(COUNT(*) AS CHAR) FROM users WHERE email IS NULL OR email = ''
UNION ALL
SELECT 'PCs sans IP', '', CAST(COUNT(*) AS CHAR) FROM device_pc WHERE adresse_ip IS NULL OR adresse_ip = ''
UNION ALL
SELECT 'Assets sans marque', '', CAST(COUNT(*) AS CHAR) FROM (
    SELECT id FROM device_pc WHERE id_marque IS NULL
    UNION ALL
    SELECT id FROM mobile WHERE id_marque IS NULL
) as no_brand
UNION ALL
SELECT 'Inventaires sans valeur', '', CAST(COUNT(*) AS CHAR) FROM inventaires WHERE valeur_acquisition IS NULL;

-- 10. Hiérarchie des managers
SELECT 
    'HIÉRARCHIE MANAGERS' as section,
    CONCAT(
        'Manager: ', m.nom, ' ', m.prenom,
        ' | Équipe: ', COUNT(u.id), ' personnes'
    ) as detail,
    e.nom as valeur
FROM users m
JOIN users u ON m.id = u.id_manager
JOIN entites e ON m.id_entite = e.id
GROUP BY m.id, m.nom, m.prenom, e.nom
ORDER BY COUNT(u.id) DESC;