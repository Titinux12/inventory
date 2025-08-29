-- =====================================================
-- TRIGGERS FOR AUDIT AND DATA INTEGRITY
-- =====================================================

USE inventory_dw;

DELIMITER $$

-- =====================================================
-- AUDIT TRIGGERS
-- =====================================================

-- Trigger pour device_pc
CREATE TRIGGER tr_device_pc_audit_insert
    AFTER INSERT ON device_pc
    FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action, new_values, user_id)
    VALUES ('device_pc', NEW.id, 'INSERT', JSON_OBJECT(
        'nom', NEW.nom,
        'code_te', NEW.code_te,
        'adresse_ip', NEW.adresse_ip,
        'id_user', NEW.id_user,
        'id_entites', NEW.id_entites
    ), NEW.id_user);
END$$

CREATE TRIGGER tr_device_pc_audit_update
    AFTER UPDATE ON device_pc
    FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action, old_values, new_values, user_id)
    VALUES ('device_pc', NEW.id, 'UPDATE', 
        JSON_OBJECT(
            'nom', OLD.nom,
            'code_te', OLD.code_te,
            'id_user', OLD.id_user
        ),
        JSON_OBJECT(
            'nom', NEW.nom,
            'code_te', NEW.code_te,
            'id_user', NEW.id_user
        ), 
        NEW.id_user);
END$$

-- Trigger pour users
CREATE TRIGGER tr_users_audit_insert
    AFTER INSERT ON users
    FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action, new_values, user_id)
    VALUES ('users', NEW.id, 'INSERT', JSON_OBJECT(
        'nom', NEW.nom,
        'prenom', NEW.prenom,
        'email', NEW.email,
        'id_entite', NEW.id_entite
    ), NEW.id);
END$$

CREATE TRIGGER tr_users_audit_update
    AFTER UPDATE ON users
    FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action, old_values, new_values, user_id)
    VALUES ('users', NEW.id, 'UPDATE', 
        JSON_OBJECT(
            'nom', OLD.nom,
            'prenom', OLD.prenom,
            'email', OLD.email,
            'active', OLD.active
        ),
        JSON_OBJECT(
            'nom', NEW.nom,
            'prenom', NEW.prenom,
            'email', NEW.email,
            'active', NEW.active
        ), 
        NEW.id);
END$$

-- =====================================================
-- DATA VALIDATION TRIGGERS
-- =====================================================

-- Trigger pour valider les adresses IP
CREATE TRIGGER tr_validate_ip_device_pc
    BEFORE INSERT ON device_pc
    FOR EACH ROW
BEGIN
    IF NEW.adresse_ip IS NOT NULL AND NEW.adresse_ip != '' THEN
        IF NEW.adresse_ip NOT REGEXP '^([0-9]{1,3}\.){3}[0-9]{1,3}$' THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Format d\'adresse IP invalide';
        END IF;
    END IF;
END$$

CREATE TRIGGER tr_validate_ip_device_pc_update
    BEFORE UPDATE ON device_pc
    FOR EACH ROW
BEGIN
    IF NEW.adresse_ip IS NOT NULL AND NEW.adresse_ip != '' THEN
        IF NEW.adresse_ip NOT REGEXP '^([0-9]{1,3}\.){3}[0-9]{1,3}$' THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Format d\'adresse IP invalide';
        END IF;
    END IF;
END$$

-- Trigger pour valider les emails
CREATE TRIGGER tr_validate_email_users
    BEFORE INSERT ON users
    FOR EACH ROW
BEGIN
    IF NEW.email NOT REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Format d\'email invalide';
    END IF;
END$$

CREATE TRIGGER tr_validate_email_users_update
    BEFORE UPDATE ON users
    FOR EACH ROW
BEGIN
    IF NEW.email NOT REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Format d\'email invalide';
    END IF;
END$$

-- =====================================================
-- BUSINESS LOGIC TRIGGERS
-- =====================================================

-- Trigger pour auto-générer les codes techniques
CREATE TRIGGER tr_generate_code_te
    BEFORE INSERT ON device_pc
    FOR EACH ROW
BEGIN
    IF NEW.code_te IS NULL OR NEW.code_te = '' THEN
        SET NEW.code_te = CONCAT('PC', LPAD(NEW.id, 6, '0'));
    END IF;
END$$

-- Trigger pour maintenir la cohérence des statuts
CREATE TRIGGER tr_update_asset_status
    AFTER UPDATE ON inventaires
    FOR EACH ROW
BEGIN
    IF NEW.statut_inventaire = 'Anomalie' AND OLD.statut_inventaire != 'Anomalie' THEN
        CASE NEW.asset_type
            WHEN 'device_pc' THEN
                UPDATE device_pc SET status = 'Maintenance' WHERE id = NEW.asset_id;
            WHEN 'pdt' THEN
                UPDATE pdt SET status = 'Maintenance' WHERE id = NEW.asset_id;
            WHEN 'mobile' THEN
                UPDATE mobile SET status = 'Maintenance' WHERE id = NEW.asset_id;
        END CASE;
    END IF;
END$$

DELIMITER ;