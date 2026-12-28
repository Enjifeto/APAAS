# Existing Project Audit — APAAS

**Repository:** `c:\Users\ALL AtoZ\APAAS`  
**Audit Date:** 2026-12-28  
**Target Stack:** HTML5 / CSS3 / JavaScript (ES6+) + Java 21 / Spring Boot / Maven + MySQL Server 8 / Flyway

---

## 1. Executive Summary

The existing repository is an early-stage **C++17 / PostgreSQL / Drogon / Qt** prototype with **no Java, Maven, HTML, CSS, or JavaScript files** and **no Git metadata (`.git/`)**.

Out of 157 project files (excluding the vendored C++ connector):
- **11 files are non-empty** (database SQL schema & seed data, C++ server/analysis prototype, `.gitignore`, and compiled `analysis_demo.exe`).
- **59 files are 0-byte placeholders** (including a complete duplicate copy of the C++ console scaffold inside a nested `APAAS/` directory).
- **87 files (225.9 MB)** belong to the vendored `mysql-connector-c++-26.10.0-winx64/` directory.

Reusable domain assets exist in SQL schema/seed scripts and the C++ `AnalysisEngine` rule-matching algorithm, which will be ported to MySQL 8 Flyway migrations and Spring Boot Java 21 services/tests.

---

## 2. Environment Inspection

| Tool / Component | Status | Notes |
|---|---|---|
| Git repository (`.git/`) | **Missing** | `git.exe` is installed, but `APAAS/` is not a Git repository. |
| Java 21 (`java` / `javac`) | **Installed** | Eclipse Adoptium `jdk-21.0.12.8-hotspot` (also `jdk-26.0.2` under `Program Files\Java`). |
| Maven (`mvn`) | **Not found** | Not on `PATH` and no `~/.m2` directory found. Needed to run `mvn clean compile` / `mvn test`. |
| MySQL Server 8.0 | **Installed** | `C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe` exists (not on `PATH`). |
| PowerShell 5.1 | **Present** | `C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe` exists (not on `PATH` in current tool shell). |

---

## 3. Current Project Inventory

### 3.1 Non-Empty Project Files (11)

| Path | Size | Technology | Findings |
|---|---|---|---|
| `.gitignore` | 312 B | Config | Contains C++/CMake/Qt ignore rules; no Java/Maven rules. |
| `analysis_demo.exe` | 197 KB | Compiled C++ | Built binary from the C++ analysis demo. |
| `database/schema/initial_schema.sql` | 3.8 KB | PostgreSQL SQL | **Reusable domain schema** (13 tables + 4 indexes). Uses PostgreSQL syntax (`SERIAL`, `BIGSERIAL`, `TIMESTAMPTZ`, inline `REFERENCES`). |
| `database/seed-data/initial_data.sql` | 209 B | PostgreSQL/ANSI SQL | **Reusable seed data**: roles (`farmer`, `expert`, `admin`) and crops (`Teff`, `Maize`, `Wheat`, `Potato`, `Tomato`). |
| `server/CMakeLists.txt` | 438 B | CMake / C++17 | References `Drogon`, `libpqxx`, and `Database.cpp` (actual file is `.c++`). |
| `server/src/main.cpp` | 1.9 KB | C++ / Drogon | Reads `APAAS_DB_HOST`, `APAAS_DB_PORT` (default `5432`), `APAAS_DB_NAME`, `APAAS_DB_USER`, `APAAS_DB_PASSWORD`; exposes `GET /api/v1/health`. |
| `server/src/database/Database.h` | 253 B | C++ | Declares `Database::testConnection()`. |
| `server/src/database/Database.c++` | 763 B | C++ / libpqxx | Runs `SELECT 1` against PostgreSQL. |
| `server/src/modules/analysis/AnalysisEngine.h` | 1.1 KB | C++ | **Reusable model contract**: `ObservationState` (`Observed`, `Absent`, `Unknown`, `NotApplicable`), `Observation`, `RuleCondition`, `AgriculturalRule`, `AnalysisResult`. |
| `server/src/modules/analysis/AnalysisEngine.c++` | 2.0 KB | C++ | **Reusable algorithm**: weighted rule-match score and evidence coverage; rejects negative weights; excludes `Unknown`, `NotApplicable`, and unreported symptoms from `totalApplicableWeight`. |
| `server/src/modules/analysis/demo.c++` | 1.4 KB | C++ | **Reusable test scenario**: rule `"Illustrative Crop Condition"` (`Yellow Leaves` 30, `Wet Soil` 40, `Slow Growth` 30) with sample observations (`Observed`, `Absent`, `Unknown`). |

### 3.2 Zero-Byte Placeholder Files (59)

- **Root (4):** `.env.example`, `AGENTS.md`, `CMakeLists.txt`, `README.md`
- **Root C++ console scaffold (25):** `include/core/*.hpp` (5), `include/dsa/*.hpp` (6), `include/ui/*.hpp` (4), `src/main.cpp`, `src/core/*.cpp` (4), `src/ui/*.cpp` (4), `tests/tests.cpp`
- **Nested duplicate `APAAS/` scaffold (27):** `APAAS/CMakeLists.txt`, `APAAS/README.md`, plus exact 0-byte duplicates of all 25 files above
- **Client & DSA stubs (3):** `client/CMakeLists.txt`, `client/src/main.cpp`, `dsa/CMakeLists.txt`

### 3.3 Empty Scaffold Directories

- `build/`, `data/`, `deployment/{configuration,documentation,packaging,scripts}/`
- `client/{forms,include,resources/*,src/*}/` (Qt desktop structure — no web files)
- `dsa/*/` (C++ DSA lab directories)
- `database/{documentation,indexes,migrations,queries}/` and `database/seed-data/{crops,problems,recommendations,rules,symptoms}/`
- `docs/{01-introduction..06-conclusion,research/*,technical-documentation,uml/*}/`
- `scripts/{database,development,testing}/`
- `server/{config,include,src/application,controllers,infrastructure/*,middleware,modules/*,shared}/`
- `tests/{api,database,integration,performance,system,unit/*}/`

### 3.4 Vendored Third-Party Directory

- `mysql-connector-c++-26.10.0-winx64/` — **87 files, 225.9 MB**. C++ MySQL driver binaries, DLLs, PDBs, headers, and static libs. Incompatible with Java/Spring Boot (which uses Maven dependency `com.mysql:mysql-connector-j`).

---

## 4. Existing Schema Summary (13 Tables)

From `database/schema/initial_schema.sql`:

1. `roles` (`role_id`, `role_name`)
2. `users` (`user_id`, `full_name`, `email`, `password_hash`, `role_id`, `is_active`, `created_at`)
3. `crops` (`crop_id`, `crop_name`, `is_active`)
4. `crop_cases` (`case_id`, `farmer_id`, `crop_id`, `growth_stage`, `crop_age_days`, `description`, `case_status`, `created_at`)
5. `symptoms` (`symptom_id`, `symptom_name`, `description`)
6. `case_observations` (`observation_id`, `case_id`, `symptom_id`, `observation_state`, unique `(case_id, symptom_id)`)
7. `problems` (`problem_id`, `problem_name`, `description`)
8. `agricultural_rules` (`rule_id`, `problem_id`, `rule_version`, `is_active`, `created_at`, unique `(problem_id, rule_version)`)
9. `rule_conditions` (`condition_id`, `rule_id`, `symptom_id`, `weight`, unique `(rule_id, symptom_id)`)
10. `recommendations` (`recommendation_id`, `problem_id`, `recommendation_text`, `created_at`)
11. `analysis_results` (`analysis_id`, `case_id`, `rule_id`, `match_score`, `evidence_coverage`, `analysis_notes`, `created_at`)
12. `expert_reviews` (`review_id`, `case_id`, `expert_id`, `review_notes`, `created_at`)
13. `audit_logs` (`log_id`, `user_id`, `action`, `details`, `created_at`)

Indexes: `idx_cases_farmer`, `idx_cases_crop`, `idx_observations_case`, `idx_analysis_case`.

> Note: The target frontend also includes a `farms.html` / `farms.js` page. No `farms` table exists yet in `initial_schema.sql`; preserving the existing schema first is recommended before adding new features.

---

## 5. Proposed Migration Plan

| Existing Item | Action | Target Location / Rationale |
|---|---|---|
| `database/schema/initial_schema.sql` | **Port to MySQL 8** | `backend/src/main/resources/db/migration/V1__initial_schema.sql` (convert `SERIAL`/`BIGSERIAL` -> `INT`/`BIGINT AUTO_INCREMENT`, `TIMESTAMPTZ` -> `TIMESTAMP`, inline `REFERENCES` -> explicit `FOREIGN KEY` constraints, preserve all 13 tables, `CHECK` constraints, `UNIQUE` constraints, and 4 indexes). |
| `database/seed-data/initial_data.sql` | **Migrate as Flyway seed** | `backend/src/main/resources/db/migration/V2__seed_initial_data.sql` (uses `INSERT IGNORE` or standard `INSERT` compatible with MySQL 8). |
| `server/src/modules/analysis/AnalysisEngine.{h,c++}` | **Port to Java 21** | `backend/src/main/java/org/apaas/service/AnalysisService.java` + `model/ObservationState.java` + `dto/` request/response classes + `controller/AnalysisController.java` (preserving exact weighted match score & evidence coverage logic). |
| `server/src/modules/analysis/demo.c++` | **Port to JUnit test** | `backend/src/test/java/org/apaas/service/AnalysisServiceTest.java` (verifies `matchScore` ≈ 42.86%, `evidenceCoverage` = 70.0%, and negative-weight validation). |
| `server/src/main.cpp` (`/api/v1/health` & env vars) | **Port to Spring Boot** | `ApaasApplication.java`, `controller/HealthController.java`, `application.properties`, `.env.example` (reusing `APAAS_DB_*` env vars, port `3306` for MySQL 8). |
| `.gitignore` | **Replace** | Updated for Java, Maven (`target/`), IDEs, `.env`, OS files, and logs. |
| `README.md`, `AGENTS.md`, `.env.example` | **Populate** | Currently 0 bytes; populate with target structure, run instructions, and MySQL env placeholders. |
| `frontend/apaas-web/` target files | **Create minimal valid files** | Target HTML5 pages, CSS3 stylesheets, ES6+ JS modules, and `assets/{images,icons}/` wired cleanly with relative paths (no frontend frameworks, no unrelated new features). |
| `backend/` Spring Boot skeleton | **Create minimal valid files** | `backend/pom.xml` (Java 21, Spring Boot, Web, Data JPA, MySQL Connector/J, Flyway, Test), `ApaasApplication.java`, package directories (`controller`, `service`, `repository`, `model`, `dto`, `config`, `exception`), `config/CorsConfig.java`, `exception/GlobalExceptionHandler.java`, `application.properties`, and existing-schema JPA/controller/service/repo classes only where backed by existing domain logic (no empty dummy classes). |
| `database/{documentation,diagrams}/`, `docs/{requirements,architecture,database,frontend,backend,testing}/`, `scripts/{run-frontend.ps1,run-backend.ps1,test.ps1}` | **Create** | Match target directory structure exactly; include brief schema reference in `database/documentation/` and working PowerShell scripts. |
| Legacy C++ files & empty dirs (`APAAS/`, `include/`, `src/`, `tests/`, `client/`, `dsa/`, `server/`, `build/`, `data/`, `deployment/`, `CMakeLists.txt`, `analysis_demo.exe`, old `database/*`, old `docs/*`, old `scripts/*`) | **Requires Approval** | Remove obsolete C++/Qt/PostgreSQL/empty scaffold directories (with optional backup before removal) so no old structures remain active. |
| `mysql-connector-c++-26.10.0-winx64/` (225.9 MB) | **Requires Approval** | Remove vendored C++ driver (Java backend uses Maven `com.mysql:mysql-connector-j`). |

---

## 6. Open Decisions Requiring Approval

1. **Destructive cleanup:** Approve removing the obsolete C++ files, duplicate `APAAS/` directory, `analysis_demo.exe`, empty legacy scaffold directories (`client/`, `dsa/`, `deployment/`, `server/`, etc.), and `mysql-connector-c++-26.10.0-winx64/` (225.9 MB).
2. **Backup preference:** Should we back up the 11 non-empty legacy files (excluding the 225.9 MB connector) before deleting them, or delete them directly?
3. **Maven availability:** Maven (`mvn`) is not currently installed on `PATH`. After migration, compilation/tests can only be run once Maven is installed (or Maven Wrapper is configured with network access).
4. **Java/Frontend scope:** Keep the backend/frontend strictly focused on migrating existing assets (`health`, `crops`, `analysis` rule engine, schema/seed migrations, and clean linked HTML/CSS/JS page shells matching the target structure) without inventing unrequested features.
