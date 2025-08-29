-- =====================================================
-- REQUÊTES D'ANALYSE ET REPORTING AVANCÉES
-- =====================================================

USE inventory_dw;

-- =====================================================
-- TABLEAUX DE BORD DIRECTION
-- =====================================================

-- 1. Vue d'ensemble du parc informatique
SELECT 
    'PARC INFORMATIQUE - VUE D\'ENSEMBLE' as titre,
    '' as categorie,
    '' as valeur,
    '' as pourcentage
UNION ALL
SELECT 
    '',
    'Total Assets',
    CAST(COUNT(*) AS CHAR),
    '100%'
FROM inventaires
UNION ALL
SELECT 
    '',
    'Valeur Totale',
    CONCAT(FORMAT(SUM(valeur_acquisition), 0), ' €'),
    ''
FROM inventaires
UNION ALL
SELECT 
    '',
    'Assets Actifs',
    CAST(SUM(CASE WHEN statut_inventaire = 'Validé' THEN 1 ELSE 0 END) AS CHAR),
    CONCAT(ROUND(SUM(CASE WHEN statut_inventaire = 'Validé' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1), '%')
FROM inventaires;

-- 2. Répartition des coûts par entité
SELECT 
    'COÛTS PAR ENTITÉ' as titre,
    e.nom as categorie,
    CONCAT(FORMAT(SUM(i.valeur_acquisition), 0), ' €') as valeur,
    CONCAT(ROUND(SUM(i.valeur_acquisition) * 100.0 / total.total_value, 1), '%') as pourcentage
FROM entites e
JOIN (
    SELECT 
        CASE 
            WHEN asset_type = 'device_pc' THEN d.id_entites
            WHEN asset_type = 'mobile' THEN m.id_entites
            WHEN asset_type = 'imprimantes' THEN imp.id_entites
            WHEN asset_type = 'ecrans' THEN ec.id_entites
        END as entite_id,
        i.valeur_acquisition
    FROM inventaires i
    LEFT JOIN device_pc d ON i.asset_type = 'device_pc' AND i.asset_id = d.id
    LEFT JOIN mobile m ON i.asset_type = 'mobile' AND i.asset_id = m.id
    LEFT JOIN imprimantes imp ON i.asset_type = 'imprimantes' AND i.asset_id = imp.id
    LEFT JOIN ecrans ec ON i.asset_type = 'ecrans' AND i.asset_id = ec.id
    WHERE i.valeur_acquisition IS NOT NULL
) as assets ON e.id = assets.entite_id
CROSS JOIN (SELECT SUM(valeur_acquisition) as total_value FROM inventaires WHERE valeur_acquisition IS NOT NULL) as total
GROUP BY e.id, e.nom, total.total_value
ORDER BY SUM(i.valeur_acquisition) DESC;

-- 3. Évolution des acquisitions par mois
SELECT 
    'ACQUISITIONS PAR MOIS' as titre,
    DATE_FORMAT(date_acquisition, '%Y-%m') as categorie,
    CAST(COUNT(*) AS CHAR) as valeur,
    CONCAT(FORMAT(SUM(valeur_acquisition), 0), ' €') as pourcentage
FROM inventaires
WHERE date_acquisition IS NOT NULL
GROUP BY DATE_FORMAT(date_acquisition, '%Y-%m')
ORDER BY categorie DESC
LIMIT 12;

-- =====================================================
-- ANALYSES TECHNIQUES
-- =====================================================

-- 4. Répartition des systèmes d'exploitation
SELECT 
    'SYSTÈMES D\'EXPLOITATION' as titre,
    l.nom as categorie,
    CAST(COUNT(dl.device_id) AS CHAR) as valeur,
    CONCAT(ROUND(COUNT(dl.device_id) * 100.0 / total.total_devices, 1), '%') as pourcentage
FROM logiciels l
JOIN device_logiciels dl ON l.id = dl.logiciel_id
JOIN cat_logiciels cl ON l.id_cat_logiciels = cl.id
CROSS JOIN (
    SELECT COUNT(DISTINCT device_id) as total_devices 
    FROM device_logiciels dl2
    JOIN logiciels l2 ON dl2.logiciel_id = l2.id
    JOIN cat_logiciels cl2 ON l2.id_cat_logiciels = cl2.id
    WHERE cl2.nom = 'Système d\'exploitation'
) as total
WHERE cl.nom = 'Système d\'exploitation'
GROUP BY l.id, l.nom, total.total_devices
ORDER BY COUNT(dl.device_id) DESC;

-- 5. Assets nécessitant une attention
SELECT 
    'ASSETS À SURVEILLER' as titre,
    CASE 
        WHEN asset_type = 'device_pc' THEN CONCAT('PC: ', d.nom)
        WHEN asset_type = 'mobile' THEN CONCAT('Mobile: ', m.nom)
        WHEN asset_type = 'imprimantes' THEN CONCAT('Imprimante: ', imp.nom)
        WHEN asset_type = 'pdt' THEN CONCAT('PDT: ', p.nom)
    END as categorie,
    statut_inventaire as valeur,
    commentaires as pourcentage
FROM inventaires i
LEFT JOIN device_pc d ON i.asset_type = 'device_pc' AND i.asset_id = d.id
LEFT JOIN mobile m ON i.asset_type = 'mobile' AND i.asset_id = m.id
LEFT JOIN imprimantes imp ON i.asset_type = 'imprimantes' AND i.asset_id = imp.id
LEFT JOIN pdt p ON i.asset_type = 'pdt' AND i.asset_id = p.id
WHERE statut_inventaire IN ('Anomalie', 'À revoir', 'En cours')
ORDER BY 
    CASE statut_inventaire 
        WHEN 'Anomalie' THEN 1 
        WHEN 'À revoir' THEN 2 
        WHEN 'En cours' THEN 3 
    END;

-- =====================================================
-- ANALYSES DE PERFORMANCE
-- =====================================================

-- 6. Utilisation des marques
SELECT 
    'PERFORMANCE MARQUES' as titre,
    m.nom as categorie,
    CAST(total_assets AS CHAR) as valeur,
    CONCAT(ROUND(total_assets * 100.0 / grand_total.total, 1), '%') as pourcentage
FROM marques m
JOIN (
    SELECT 
        id_marque,
        COUNT(*) as total_assets
    FROM (
        SELECT id_marque FROM device_pc WHERE id_marque IS NOT NULL
        UNION ALL
        SELECT id_marque FROM mobile WHERE id_marque IS NOT NULL
        UNION ALL
        SELECT id_marque FROM imprimantes WHERE id_marque IS NOT NULL
        UNION ALL
        SELECT id_marque FROM ecrans WHERE id_marque IS NOT NULL
    ) as all_brand_assets
    GROUP BY id_marque
) as brand_stats ON m.id = brand_stats.id_marque
CROSS JOIN (
    SELECT COUNT(*) as total FROM (
        SELECT id_marque FROM device_pc WHERE id_marque IS NOT NULL
        UNION ALL
        SELECT id_marque FROM mobile WHERE id_marque IS NOT NULL
        UNION ALL
        SELECT id_marque FROM imprimantes WHERE id_marque IS NOT NULL
        UNION ALL
        SELECT id_marque FROM ecrans WHERE id_marque IS NOT NULL
    ) as all_assets
) as grand_total
ORDER BY total_assets DESC;

-- 7. Taux d'assignation des assets
SELECT 
    'TAUX D\'ASSIGNATION' as titre,
    asset_type as categorie,
    CONCAT(assigned, '/', total) as valeur,
    CONCAT(ROUND(assigned * 100.0 / total, 1), '%') as pourcentage
FROM (
    SELECT 
        'device_pc' as asset_type,
        COUNT(*) as total,
        SUM(CASE WHEN id_user IS NOT NULL THEN 1 ELSE 0 END) as assigned
    FROM device_pc
    UNION ALL
    SELECT 
        'mobile',
        COUNT(*),
        SUM(CASE WHEN id_user IS NOT NULL THEN 1 ELSE 0 END)
    FROM mobile
    UNION ALL
    SELECT 
        'ecrans',
        COUNT(*),
        SUM(CASE WHEN id_user IS NOT NULL THEN 1 ELSE 0 END)
    FROM ecrans
    UNION ALL
    SELECT 
        'pdt',
        COUNT(*),
        SUM(CASE WHEN id_user IS NOT NULL THEN 1 ELSE 0 END)
    FROM pdt
) as assignment_stats
ORDER BY ROUND(assigned * 100.0 / total, 1) DESC;

-- =====================================================
-- ANALYSES FINANCIÈRES
-- =====================================================

-- 8. Amortissement et valeur résiduelle
SELECT 
    'AMORTISSEMENT' as titre,
    CASE 
        WHEN mois_restants <= 0 THEN 'Totalement amorti'
        WHEN mois_restants <= 12 THEN 'Fin d\'amortissement < 1 an'
        WHEN mois_restants <= 24 THEN 'Fin d\'amortissement < 2 ans'
        ELSE 'Amortissement > 2 ans'
    END as categorie,
    CAST(COUNT(*) AS CHAR) as valeur,
    CONCAT(FORMAT(SUM(valeur_acquisition), 0), ' €') as pourcentage
FROM (
    SELECT 
        valeur_acquisition,
        duree_amortissement - TIMESTAMPDIFF(MONTH, date_acquisition, CURDATE()) as mois_restants
    FROM inventaires
    WHERE date_acquisition IS NOT NULL AND duree_amortissement IS NOT NULL
) as amortissement_calc
GROUP BY 
    CASE 
        WHEN mois_restants <= 0 THEN 'Totalement amorti'
        WHEN mois_restants <= 12 THEN 'Fin d\'amortissement < 1 an'
        WHEN mois_restants <= 24 THEN 'Fin d\'amortissement < 2 ans'
        ELSE 'Amortissement > 2 ans'
    END
ORDER BY 
    CASE 
        WHEN mois_restants <= 0 THEN 1
        WHEN mois_restants <= 12 THEN 2
        WHEN mois_restants <= 24 THEN 3
        ELSE 4
    END;

-- =====================================================
-- ANALYSES DE SÉCURITÉ
-- =====================================================

-- 9. Conformité des logiciels
SELECT 
    'CONFORMITÉ LOGICIELS' as titre,
    CASE WHEN cl.conform = TRUE THEN 'Conformes' ELSE 'Non conformes' END as categorie,
    CAST(COUNT(DISTINCT l.id) AS CHAR) as valeur,
    CONCAT(ROUND(COUNT(DISTINCT l.id) * 100.0 / total.total_software, 1), '%') as pourcentage
FROM cat_logiciels cl
JOIN logiciels l ON cl.id = l.id_cat_logiciels
CROSS JOIN (SELECT COUNT(*) as total_software FROM logiciels) as total
GROUP BY cl.conform, total.total_software
ORDER BY cl.conform DESC;

-- 10. Couverture antivirus
SELECT 
    'COUVERTURE ANTIVIRUS' as titre,
    'Devices avec antivirus' as categorie,
    CONCAT(COUNT(DISTINCT dl.device_id), '/', total_devices.total) as valeur,
    CONCAT(ROUND(COUNT(DISTINCT dl.device_id) * 100.0 / total_devices.total, 1), '%') as pourcentage
FROM device_logiciels dl
JOIN logiciels l ON dl.logiciel_id = l.id
JOIN cat_logiciels cl ON l.id_cat_logiciels = cl.id
CROSS JOIN (
    SELECT COUNT(*) as total FROM device_pc WHERE status = 'Active'
) as total_devices
WHERE cl.nom = 'Antivirus/Sécurité' AND dl.statut = 'Installed'
GROUP BY total_devices.total;