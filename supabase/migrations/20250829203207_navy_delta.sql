-- =====================================================
-- SCRIPT PRINCIPAL POUR PEUPLER LA BASE DE DONNÉES
-- =====================================================

-- Exécuter ce script pour peupler complètement la base de données

-- 1. Peupler avec les données de base
SOURCE database/populate_data.sql;

-- 2. Vérifier l'intégrité des données
SOURCE database/verification_queries.sql;

-- 3. Afficher les analyses
SOURCE database/analytics_queries.sql;

-- =====================================================
-- RÉSUMÉ DE L'EXÉCUTION
-- =====================================================

SELECT 
    '=== POPULATION TERMINÉE ===' as message,
    NOW() as timestamp;

SELECT 
    'Base de données peuplée avec succès!' as status,
    'Utilisez les requêtes d\'analyse pour explorer les données' as next_step;