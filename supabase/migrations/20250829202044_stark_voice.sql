-- =====================================================
-- EXEMPLES DE REQUÊTES POUR LE DATA WAREHOUSE INVENTAIRE
-- =====================================================

USE inventory_dw;

-- =====================================================
-- REQUÊTES DE REPORTING
-- =====================================================

-- 1. Rapport complet des assets par entité
SELECT 
    e.nom as entite,
    COUNT(va.asset_id) as total_assets,
    SUM(CASE WHEN va.asset_type = 'device_pc' THEN 1 ELSE 0 END) as nb_pc,
    SUM(CASE WHEN va.asset_type = 'mobile' THEN 1 ELSE 0 END) as nb_mobiles,
    SUM(CASE WHEN va.asset_type = 'imprimantes' THEN 1 ELSE 0 END) as nb_imprimantes
FROM entites e
LEFT JOIN view_assets_complet va ON e.nom = va.entite
GROUP BY e.id, e.nom
ORDER BY e.nom;

-- 2. Assets par utilisateur avec détails
SELECT 
    u.nom,
    u.prenom,
    u.email,
    e.nom as entite,
    COUNT(va.asset_id) as nb_assets_assignes,
    GROUP_CONCAT(CONCAT(va.asset_type, ': ', va.asset_nom)) as liste_assets
FROM users u
JOIN entites e ON u.id_entite = e.id
LEFT JOIN view_assets_complet va ON u.id = va.user_nom
GROUP BY u.id
ORDER BY nb_assets_assignes DESC;

-- 3. Statut des inventaires par mois
SELECT 
    DATE_FORMAT(date_inventaire, '%Y-%m') as mois,
    statut_inventaire,
    COUNT(*) as nb_inventaires,
    SUM(valeur_acquisition) as valeur_totale
FROM inventaires
GROUP BY DATE_FORMAT(date_inventaire, '%Y-%m'), statut_inventaire
ORDER BY mois DESC, statut_inventaire;

-- 4. Top 10 des marques les plus utilisées
SELECT 
    m.nom as marque,
    COUNT(*) as nb_assets,
    SUM(CASE WHEN va.asset_type = 'device_pc' THEN 1 ELSE 0 END) as nb_pc,
    SUM(CASE WHEN va.asset_type = 'mobile' THEN 1 ELSE 0 END) as nb_mobiles,
    SUM(CASE WHEN va.asset_type = 'imprimantes' THEN 1 ELSE 0 END) as nb_imprimantes
FROM marques m
JOIN view_assets_complet va ON m.nom = va.marque
GROUP BY m.id, m.nom
ORDER BY nb_assets DESC
LIMIT 10;

-- 5. Logiciels installés par device
SELECT 
    d.nom as device_nom,
    d.code_te,
    l.nom as logiciel,
    dl.version_installee,
    dl.statut,
    dl.date_installation
FROM device_pc d
JOIN device_logiciels dl ON d.id = dl.device_id AND dl.device_type = 'device_pc'
JOIN logiciels l ON dl.logiciel_id = l.id
ORDER BY d.nom, l.nom;

-- =====================================================
-- REQUÊTES D'ANALYSE
-- =====================================================

-- 6. Analyse de la répartition des assets par site
SELECT 
    s.nom as site,
    e.nom as entite,
    COUNT(DISTINCT u.id) as nb_users,
    COUNT(va.asset_id) as total_assets
FROM sites s
JOIN entites e ON s.id_entites = e.id
LEFT JOIN users u ON u.id_entite = e.id
LEFT JOIN view_assets_complet va ON va.entite = e.nom
GROUP BY s.id, s.nom, e.nom
ORDER BY total_assets DESC;

-- 7. Assets sans utilisateur assigné
SELECT 
    asset_type,
    asset_nom,
    marque,
    modele,
    entite
FROM view_assets_complet 
WHERE user_nom IS NULL
ORDER BY asset_type, asset_nom;

-- 8. Conformité des logiciels
SELECT 
    cl.nom as categorie,
    COUNT(l.id) as nb_logiciels,
    SUM(CASE WHEN cl.conform = TRUE THEN 1 ELSE 0 END) as nb_conformes,
    ROUND(SUM(CASE WHEN cl.conform = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(l.id), 2) as taux_conformite
FROM cat_logiciels cl
LEFT JOIN logiciels l ON cl.id = l.id_cat_logiciels
GROUP BY cl.id, cl.nom
ORDER BY taux_conformite DESC;

-- =====================================================
-- REQUÊTES DE MAINTENANCE
-- =====================================================

-- 9. Assets nécessitant une maintenance
SELECT 
    asset_type,
    asset_nom,
    status,
    entite,
    user_nom,
    user_prenom
FROM view_assets_complet 
WHERE status IN ('Maintenance', 'Retired')
ORDER BY asset_type, status;

-- 10. Historique des modifications récentes
SELECT 
    al.table_name,
    al.record_id,
    al.action,
    u.nom as user_nom,
    u.prenom as user_prenom,
    al.timestamp
FROM audit_log al
LEFT JOIN users u ON al.user_id = u.id
WHERE al.timestamp >= DATE_SUB(NOW(), INTERVAL 30 DAY)
ORDER BY al.timestamp DESC
LIMIT 50;

-- =====================================================
-- REQUÊTES DE PERFORMANCE
-- =====================================================

-- 11. Statistiques globales du parc
SELECT 
    'Total Entities' as metric, COUNT(*) as value FROM entites
UNION ALL
SELECT 'Total Sites', COUNT(*) FROM sites
UNION ALL
SELECT 'Total Users', COUNT(*) FROM users
UNION ALL
SELECT 'Total PCs', COUNT(*) FROM device_pc
UNION ALL
SELECT 'Total Mobile', COUNT(*) FROM mobile
UNION ALL
SELECT 'Total Printers', COUNT(*) FROM imprimantes
UNION ALL
SELECT 'Total Software', COUNT(*) FROM logiciels;

-- 12. Évolution du parc par mois
SELECT 
    DATE_FORMAT(created_at, '%Y-%m') as mois,
    'device_pc' as type_asset,
    COUNT(*) as nb_ajouts
FROM device_pc
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
UNION ALL
SELECT 
    DATE_FORMAT(created_at, '%Y-%m') as mois,
    'mobile' as type_asset,
    COUNT(*) as nb_ajouts
FROM mobile
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY mois DESC, type_asset;