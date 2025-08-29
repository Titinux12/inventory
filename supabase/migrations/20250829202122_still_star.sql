-- =====================================================
-- STORED PROCEDURES FOR INVENTORY DATA WAREHOUSE
-- =====================================================

USE inventory_dw;

DELIMITER $$

-- =====================================================
-- ASSET MANAGEMENT PROCEDURES
-- =====================================================

-- Procédure pour assigner un asset à un utilisateur
CREATE PROCEDURE sp_assign_asset_to_user(
    IN p_asset_id INT,
    IN p_asset_type VARCHAR(20),
    IN p_user_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    CASE p_asset_type
        WHEN 'device_pc' THEN
            UPDATE device_pc SET id_user = p_user_id WHERE id = p_asset_id;
        WHEN 'pdt' THEN
            UPDATE pdt SET id_user = p_user_id WHERE id = p_asset_id;
        WHEN 'mobile' THEN
            UPDATE mobile SET id_user = p_user_id WHERE id = p_asset_id;
        WHEN 'ecrans' THEN
            UPDATE ecrans SET id_user = p_user_id WHERE id = p_asset_id;
    END CASE;

    -- Log the change
    INSERT INTO audit_log (table_name, record_id, action, new_values, user_id)
    VALUES (p_asset_type, p_asset_id, 'UPDATE', JSON_OBJECT('id_user', p_user_id), p_user_id);

    COMMIT;
END$$

-- Procédure pour créer un nouvel inventaire
CREATE PROCEDURE sp_create_inventaire(
    IN p_asset_id INT,
    IN p_asset_type VARCHAR(20),
    IN p_responsable_id INT,
    IN p_valeur_acquisition DECIMAL(10,2)
)
BEGIN
    DECLARE v_numero_inventaire VARCHAR(100);
    DECLARE v_counter INT;
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Générer le numéro d'inventaire
    SELECT COUNT(*) + 1 INTO v_counter FROM inventaires WHERE YEAR(date_inventaire) = YEAR(CURDATE());
    SET v_numero_inventaire = CONCAT('INV-', YEAR(CURDATE()), '-', LPAD(v_counter, 3, '0'));

    -- Insérer l'inventaire
    INSERT INTO inventaires (
        asset_id, 
        asset_type, 
        numero_inventaire, 
        date_inventaire, 
        responsable_inventaire, 
        valeur_acquisition
    ) VALUES (
        p_asset_id,
        p_asset_type,
        v_numero_inventaire,
        CURDATE(),
        p_responsable_id,
        p_valeur_acquisition
    );

    COMMIT;
    
    SELECT v_numero_inventaire as numero_inventaire;
END$$

-- =====================================================
-- REPORTING PROCEDURES
-- =====================================================

-- Rapport détaillé par entité
CREATE PROCEDURE sp_rapport_entite(IN p_entite_id INT)
BEGIN
    SELECT 
        'Résumé par entité' as section,
        e.nom as entite,
        e.code_mnemo,
        COUNT(DISTINCT s.id) as nb_sites,
        COUNT(DISTINCT u.id) as nb_users
    FROM entites e
    LEFT JOIN sites s ON e.id = s.id_entites
    LEFT JOIN users u ON e.id = u.id_entite
    WHERE e.id = p_entite_id OR p_entite_id IS NULL
    GROUP BY e.id, e.nom, e.code_mnemo
    
    UNION ALL
    
    SELECT 
        'Assets par type' as section,
        va.asset_type,
        NULL as code_mnemo,
        COUNT(*) as nb_sites,
        NULL as nb_users
    FROM view_assets_complet va
    JOIN entites e ON va.entite = e.nom
    WHERE e.id = p_entite_id OR p_entite_id IS NULL
    GROUP BY va.asset_type
    ORDER BY section, entite;
END$$

-- Procédure pour les statistiques de performance
CREATE PROCEDURE sp_performance_stats()
BEGIN
    SELECT 
        'Table Statistics' as category,
        'entites' as item,
        COUNT(*) as count,
        NULL as avg_value
    FROM entites
    
    UNION ALL
    
    SELECT 
        'Table Statistics',
        'users',
        COUNT(*),
        NULL
    FROM users
    
    UNION ALL
    
    SELECT 
        'Table Statistics',
        'device_pc',
        COUNT(*),
        NULL
    FROM device_pc
    
    UNION ALL
    
    SELECT 
        'Inventory Statistics',
        'Total Value',
        COUNT(*),
        AVG(valeur_acquisition)
    FROM inventaires
    WHERE valeur_acquisition IS NOT NULL
    
    UNION ALL
    
    SELECT 
        'Inventory Statistics',
        'Pending Inventories',
        COUNT(*),
        NULL
    FROM inventaires
    WHERE statut_inventaire = 'En cours';
END$$

DELIMITER ;

-- =====================================================
-- FUNCTIONS
-- =====================================================

DELIMITER $$

-- Fonction pour calculer l'âge d'un asset
CREATE FUNCTION fn_asset_age_days(p_created_at TIMESTAMP)
RETURNS INT
READS SQL DATA
DETERMINISTIC
BEGIN
    RETURN DATEDIFF(NOW(), p_created_at);
END$$

-- Fonction pour obtenir le nombre total d'assets d'un utilisateur
CREATE FUNCTION fn_user_asset_count(p_user_id INT)
RETURNS INT
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE v_count INT DEFAULT 0;
    
    SELECT COUNT(*) INTO v_count FROM (
        SELECT id FROM device_pc WHERE id_user = p_user_id
        UNION ALL
        SELECT id FROM pdt WHERE id_user = p_user_id
        UNION ALL
        SELECT id FROM mobile WHERE id_user = p_user_id
        UNION ALL
        SELECT id FROM ecrans WHERE id_user = p_user_id
    ) as total_assets;
    
    RETURN v_count;
END$$

DELIMITER ;