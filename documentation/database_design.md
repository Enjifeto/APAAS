# APAAS — Database Design Document
 
| Item | Detail |
|---|---|
| **Project** | Agricultural Problem Analysis and Advisory System |
| **Document** | Database Design Specification |
| **DBMS** | MySQL Server 8.0 |
| **Version** | 1.0 |
| **Related documents** | `requirements.md`, `system_design.md` |
 
## Contents
 
1. [Introduction](#1-introduction)
2. [Database Technology](#2-database-technology)
3. [Entity Relationship Diagram](#3-entity-relationship-diagram)
4. [Table Definitions](#4-table-definitions)
5. [Relationships](#5-relationships)
6. [Data Integrity](#6-data-integrity)
7. [Indexing](#7-indexing)
8. [Naming Conventions](#8-naming-conventions)
9. [Files and Setup](#9-files-and-setup)
10. [Security](#10-security)
11. [Backup and Maintenance](#11-backup-and-maintenance)
12. [Conclusion](#12-conclusion)
 
---
 
## 1. Introduction
 
### 1.1 Purpose
 
This document describes how APAAS data is organized, related, stored and maintained in a relational database.
 
### 1.2 Objectives
 
The database stores users and roles, farms and fields, crops and planting cycles, observations and measurements, agricultural knowledge, diagnostic rules, diagnosis results, recommendations and administrative records.
 
> The table definitions below are the proposed logical design. `database/schema.sql` is the authoritative source for actual names, types and constraints.
 
---
 
## 2. Database Technology
 
| Property | Specification |
|---|---|
| DBMS | MySQL Server 8.0 |
| Model | Relational |
| Storage engine | InnoDB |
| Character set | `utf8mb4` |
| Query language | SQL |
 
---
 
## 3. Entity Relationship Diagram
 
```mermaid
erDiagram
    users ||--o{ user_roles : has
    roles ||--o{ user_roles : assigned
    users ||--o{ farm_members : joins
    farms ||--o{ farm_members : includes
    farms ||--o{ fields : contains
    fields ||--o{ planting_cycles : hosts
    crops ||--o{ crop_varieties : has
    crops ||--o{ planting_cycles : planted
    planting_cycles ||--o{ observations : receives
    observations ||--o{ observation_symptoms : records
    symptoms ||--o{ observation_symptoms : appears
    observations ||--o{ measurements : includes
    crops ||--o{ crop_problems : affected
    problems ||--o{ crop_problems : affects
    problems ||--o{ diagnostic_rules : detected_by
    diagnostic_rules ||--|{ rule_conditions : contains
    problems ||--o{ recommendations : addressed_by
    observations ||--o{ diagnoses : analyzed_in
    diagnoses ||--o{ diagnosis_rule_matches : produces
    diagnostic_rules ||--o{ diagnosis_rule_matches : matched
```
 
---
 
## 4. Table Definitions
 
**PK** = primary key, **FK** = foreign key.
 
### 4.1 Users and Farms
 
| Table | Key Columns |
|---|---|
| `users` | `user_id` PK, `full_name`, `email` (unique), `password_hash`, `is_active`, `created_at` |
| `roles` | `role_id` PK, `role_name` (unique) |
| `user_roles` | `user_id` FK, `role_id` FK (composite PK) |
| `farms` | `farm_id` PK, `farm_name`, `location`, `created_by` FK, `created_at` |
| `farm_members` | `farm_id` FK, `user_id` FK (composite PK), `member_role` |
| `fields` | `field_id` PK, `farm_id` FK, `field_name`, `area_hectares` |
 
### 4.2 Crops and Observations
 
| Table | Key Columns |
|---|---|
| `crops` | `crop_id` PK, `crop_name` (unique) |
| `crop_varieties` | `variety_id` PK, `crop_id` FK, `variety_name` |
| `planting_cycles` | `planting_cycle_id` PK, `field_id` FK, `crop_id` FK, `variety_id` FK (optional), `planted_on`, `harvested_on` |
| `observations` | `observation_id` PK, `planting_cycle_id` FK, `user_id` FK, `observed_at`, `notes` |
| `symptoms` | `symptom_id` PK, `symptom_name` (unique), `description` |
| `observation_symptoms` | `observation_id` FK, `symptom_id` FK (composite PK) |
| `measurements` | `measurement_id` PK, `observation_id` FK, `measurement_type`, `value`, `unit` |
 
### 4.3 Agricultural Knowledge
 
| Table | Key Columns |
|---|---|
| `problem_categories` | `category_id` PK, `category_name` (unique) |
| `problems` | `problem_id` PK, `category_id` FK, `problem_name`, `description` |
| `crop_problems` | `crop_id` FK, `problem_id` FK (composite PK) |
| `diagnostic_rules` | `diagnostic_rule_id` PK, `problem_id` FK, `crop_id` FK, `rule_name`, `is_active` |
| `rule_conditions` | `condition_id` PK, `diagnostic_rule_id` FK, `symptom_id` FK (optional), `measurement_type`, `operator`, `target_value`, `weight` |
| `recommendations` | `recommendation_id` PK, `problem_id` FK, `advice_text` |
| `knowledge_sources` | `source_id` PK, `problem_id` FK, `title`, `reference` |
 
Each rule condition tests either a symptom or a measurement. Its `weight` is used to calculate the match score.
 
### 4.4 Diagnosis and Administration
 
| Table | Key Columns |
|---|---|
| `diagnoses` | `diagnosis_id` PK, `observation_id` FK, `requested_at` |
| `diagnosis_rule_matches` | `diagnosis_id` FK, `diagnostic_rule_id` FK (composite PK), `match_score`, `explanation` |
| `notifications` | `notification_id` PK, `user_id` FK, `message`, `is_read` |
| `feedback` | `feedback_id` PK, `user_id` FK, `diagnosis_id` FK (optional), `comment` |
| `audit_logs` | `audit_id` PK, `user_id` FK, `action`, `created_at` |
 
---
 
## 5. Relationships
 
| Relationship | Cardinality | Implementation |
|---|---|---|
| Users and roles | Many-to-many | `user_roles` |
| Users and farms | Many-to-many | `farm_members` |
| Farm to fields | One-to-many | `fields.farm_id` |
| Field to planting cycles | One-to-many | `planting_cycles.field_id` |
| Observations and symptoms | Many-to-many | `observation_symptoms` |
| Crops and problems | Many-to-many | `crop_problems` |
| Rule to conditions | One-to-many | `rule_conditions.diagnostic_rule_id` |
| Problem to recommendations | One-to-many | `recommendations.problem_id` |
| Diagnosis to rule matches | One-to-many | `diagnosis_rule_matches` |
 
---
 
## 6. Data Integrity
 
| Type | Enforcement |
|---|---|
| Entity | Every table has a primary key. |
| Referential | Foreign keys require related records to exist. |
| Domain | `NOT NULL`, `UNIQUE`, `CHECK` and `DEFAULT` restrict values. |
| Transactional | Related changes succeed or fail together. |
 
Key rules:
 
- `match_score` is between 0 and 100.
- `weight` and `area_hectares` are greater than 0.
- `harvested_on`, if present, is not earlier than `planted_on`.
- Rules used in past diagnoses are deactivated rather than deleted.
- Saving a diagnosis and its rule matches happens in one transaction.
 
---
 
## 7. Indexing
 
Primary keys and unique constraints are indexed automatically, and InnoDB requires indexes on foreign-key columns. Additional indexes:
 
- `observations (planting_cycle_id, observed_at)` for observation history.
- `diagnostic_rules (crop_id, is_active)` for loading active rules.
 
---
 
## 8. Naming Conventions
 
- Lowercase, `snake_case` names for tables and columns.
- Plural table names.
- Descriptive column names.
- `_id` suffix for identifiers, with matching names for foreign keys.
 
---
 
## 9. Files and Setup
 
```text
database/
├── schema.sql      # tables, keys, constraints, indexes
├── seed_data.sql   # development and test records
└── README.md       # setup and maintenance instructions
```
 
Seed data is sample data and must not be treated as verified agricultural knowledge.
 
With MySQL Server running, connect using the MySQL client and run:
 
```sql
SOURCE path/to/database/schema.sql;
SOURCE path/to/database/seed_data.sql;
SHOW DATABASES;
USE apaas;
SHOW TABLES;
```
 
If the schema defines a different database name, use that name instead of `apaas`.
 
---
 
## 10. Security
 
- Use a dedicated application account, not `root`.
- Grant only the privileges the application needs.
- Keep credentials outside source control.
- Use parameterized queries.
- Store password hashes only, never plain passwords.
- Restrict access to database administration tools.
 
---
 
## 11. Backup and Maintenance
 
- Take regular backups and test restoring them.
- Monitor storage and review slow queries.
- Check data integrity and maintain indexes.
- Review access privileges periodically.
 
---
 
## 12. Conclusion
 
This design separates users, farms, crops, observations, knowledge and diagnosis results into related tables. It reduces duplication and provides a maintainable data foundation for APAAS.
 