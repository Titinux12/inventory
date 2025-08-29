# Inventory Data Warehouse - MySQL Schema

## Overview
This MySQL data warehouse schema is designed for comprehensive inventory management across multiple entities, sites, and asset types.

## Schema Structure

### Core Tables
- **entites**: Organizations/entities management
- **sites**: Physical locations linked to entities
- **users**: User management with hierarchical structure
- **inventaires**: Main inventory tracking table

### Asset Tables
- **device_pc**: Desktop and laptop computers
- **pdt**: Portable Data Terminals
- **mobile**: Mobile devices and smartphones
- **imprimantes**: Printers and printing devices
- **ecrans**: Monitors and displays
- **mat_reseaux**: Network equipment

### Reference Tables
- **marques**: Brand catalog
- **modeles**: Model catalog linked to brands
- **cat_materiel**: Hardware categories
- **cat_logiciels**: Software categories
- **logiciels**: Software and applications

### Support Tables
- **wifi**: WiFi network configurations
- **nro**: Network Resource Objects
- **pesca**: PESCA locations
- **securite**: Security configurations
- **conformite**: Compliance rules
- **mobilite**: Mobility configurations

## Installation

1. Execute the schema creation:
```sql
source database/schema.sql;
```

2. Load sample data:
```sql
source database/sample_data.sql;
```

3. Apply performance optimizations:
```sql
source database/indexes_optimization.sql;
```

4. Install triggers and procedures:
```sql
source database/triggers.sql;
source database/stored_procedures.sql;
```

## Key Features

### Data Integrity
- Foreign key constraints ensure referential integrity
- Triggers validate data format (IP addresses, emails)
- Audit logging for all critical changes

### Performance Optimization
- Strategic indexing on frequently queried columns
- Composite indexes for complex queries
- Full-text search capabilities
- Partitioning strategy for large datasets

### Business Logic
- Hierarchical user management (manager relationships)
- Asset lifecycle tracking with status management
- Automated inventory numbering
- Software license tracking

## Usage Examples

### Create a new inventory entry
```sql
CALL sp_create_inventaire(1, 'device_pc', 1, 1200.00);
```

### Assign an asset to a user
```sql
CALL sp_assign_asset_to_user(1, 'device_pc', 2);
```

### Get performance statistics
```sql
CALL sp_performance_stats();
```

### View all assets for an entity
```sql
SELECT * FROM view_assets_complet WHERE entite = 'Siège Social';
```

## Maintenance

### Regular Tasks
- Monitor audit_log table growth
- Review and archive old inventory records
- Update asset statuses based on compliance checks
- Maintain reference data (brands, models, categories)

### Performance Monitoring
- Monitor slow queries using MySQL's performance schema
- Consider partitioning large tables as data grows
- Regular index optimization and statistics updates

## Security Considerations
- Implement role-based access control at application level
- Regular backup of critical inventory data
- Audit trail maintenance for compliance requirements