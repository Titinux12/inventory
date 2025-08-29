-- =====================================================
-- INDEX OPTIMIZATION FOR INVENTORY DATA WAREHOUSE
-- =====================================================

USE inventory_dw;

-- =====================================================
-- ADDITIONAL PERFORMANCE INDEXES
-- =====================================================

-- Composite indexes for common queries

-- Device PC optimization
ALTER TABLE device_pc ADD INDEX idx_device_pc_entite_user (id_entites, id_user);
ALTER TABLE device_pc ADD INDEX idx_device_pc_entite_status (id_entites, status);
ALTER TABLE device_pc ADD INDEX idx_device_pc_marque_modele (id_marque, id_modele);

-- PDT optimization
ALTER TABLE pdt ADD INDEX idx_pdt_entite_user (id_entites, id_user);
ALTER TABLE pdt ADD INDEX idx_pdt_entite_status (id_entites, status);
ALTER TABLE pdt ADD INDEX idx_pdt_marque_modele (id_marque, id_modele);

-- Mobile optimization
ALTER TABLE mobile ADD INDEX idx_mobile_entite_user (id_entites, id_user);
ALTER TABLE mobile ADD INDEX idx_mobile_entite_status (id_entites, status);
ALTER TABLE mobile ADD INDEX idx_mobile_marque_modele (id_marque, id_modele);

-- Imprimantes optimization
ALTER TABLE imprimantes ADD INDEX idx_imprimantes_entite_status (id_entites, status);
ALTER TABLE imprimantes ADD INDEX idx_imprimantes_marque_modele (id_marque, id_modele);

-- Logiciels optimization
ALTER TABLE logiciels ADD INDEX idx_logiciels_entite_cat (id_entites, id_cat_logiciels);
ALTER TABLE logiciels ADD INDEX idx_logiciels_marque_cat (id_marque, id_cat_logiciels);

-- Inventaires optimization
ALTER TABLE inventaires ADD INDEX idx_inventaires_date_statut (date_inventaire, statut_inventaire);
ALTER TABLE inventaires ADD INDEX idx_inventaires_asset_date (asset_id, asset_type, date_inventaire);

-- User sites optimization
ALTER TABLE user_sites ADD INDEX idx_user_sites_access (access_level);

-- Audit log optimization
ALTER TABLE audit_log ADD INDEX idx_audit_log_table_date (table_name, timestamp);
ALTER TABLE audit_log ADD INDEX idx_audit_log_user_date (user_id, timestamp);

-- =====================================================
-- FULL TEXT SEARCH INDEXES
-- =====================================================

-- For asset search capabilities
ALTER TABLE device_pc ADD FULLTEXT(nom);
ALTER TABLE pdt ADD FULLTEXT(nom);
ALTER TABLE mobile ADD FULLTEXT(nom);
ALTER TABLE imprimantes ADD FULLTEXT(nom);
ALTER TABLE logiciels ADD FULLTEXT(nom);
ALTER TABLE users ADD FULLTEXT(nom, prenom);

-- =====================================================
-- PARTITIONING STRATEGY (for large datasets)
-- =====================================================

-- Example: Partition audit_log by month for better performance
-- This would be implemented based on data volume requirements

/*
-- Audit log partitioning by month (uncomment if needed)
ALTER TABLE audit_log PARTITION BY RANGE(YEAR(timestamp) * 100 + MONTH(timestamp)) (
    PARTITION p202501 VALUES LESS THAN (202502),
    PARTITION p202502 VALUES LESS THAN (202503),
    PARTITION p202503 VALUES LESS THAN (202504),
    PARTITION p202504 VALUES LESS THAN (202505),
    PARTITION p202505 VALUES LESS THAN (202506),
    PARTITION p202506 VALUES LESS THAN (202507),
    PARTITION p202507 VALUES LESS THAN (202508),
    PARTITION p202508 VALUES LESS THAN (202509),
    PARTITION p202509 VALUES LESS THAN (202510),
    PARTITION p202510 VALUES LESS THAN (202511),
    PARTITION p202511 VALUES LESS THAN (202512),
    PARTITION p202512 VALUES LESS THAN (202601),
    PARTITION p_future VALUES LESS THAN MAXVALUE
);
*/