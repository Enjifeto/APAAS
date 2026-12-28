# APAAS Database Schema Overview (MySQL Server 8)

All database schema changes are managed exclusively by Flyway under `backend/src/main/resources/db/migration/`.

## Migrations

| Version | File | Description |
|---|---|---|
| `V1` | `V1__initial_schema.sql` | Initial MySQL 8 schema ported from PostgreSQL `initial_schema.sql` (13 tables, 4 indexes). |
| `V2` | `V2__seed_initial_data.sql` | Initial seed data for `roles` (`farmer`, `expert`, `admin`) and `crops` (`Teff`, `Maize`, `Wheat`, `Potato`, `Tomato`). |

## PostgreSQL → MySQL 8 Conversion Notes

| PostgreSQL | MySQL 8 |
|---|---|
| `SERIAL PRIMARY KEY` | `INT NOT NULL AUTO_INCREMENT PRIMARY KEY` |
| `BIGSERIAL PRIMARY KEY` | `BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY` |
| `TIMESTAMPTZ` | `TIMESTAMP` |
| Inline `REFERENCES table(col)` | Explicit `CONSTRAINT fk_... FOREIGN KEY (col) REFERENCES table(col)` |
| Table options | `ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci` |

## Tables (13)

1. `roles` — User roles (`farmer`, `expert`, `admin`)
2. `users` — Registered user accounts
3. `crops` — Supported crop catalog
4. `crop_cases` — Farmer-submitted crop problem cases
5. `symptoms` — Known crop symptom definitions
6. `case_observations` — Observed states (`observed`, `absent`, `unknown`, `not_applicable`)
7. `problems` — Agricultural problem definitions
8. `agricultural_rules` — Versioned rules mapped to problems
9. `rule_conditions` — Weighted symptom conditions per rule
10. `recommendations` — Advisory recommendations per problem
11. `analysis_results` — Saved rule-match score and evidence coverage results
12. `expert_reviews` — Agricultural expert review notes on cases
13. `audit_logs` — Action history log

## Indexes (4)

- `idx_cases_farmer` on `crop_cases(farmer_id)`
- `idx_cases_crop` on `crop_cases(crop_id)`
- `idx_observations_case` on `case_observations(case_id)`
- `idx_analysis_case` on `analysis_results(case_id)`
