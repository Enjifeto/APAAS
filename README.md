# APAAS — Agriculture Problem Analysis and Advisory System

APAAS is a full-stack web application designed to help farmers identify crop problems and receive agricultural advisories through rule-based weighted analysis.

## Technology Stack

- **Frontend:** HTML5, CSS3, JavaScript (ES6+)
- **Backend:** Java 21, Spring Boot 3, Spring Web, Spring Data JPA, Hibernate, Maven
- **Database:** MySQL Server 8, Flyway Migrations

## Project Structure

```text
APAAS/
├── README.md
├── AGENTS.md
├── .gitignore
├── .env.example
├── frontend/
│   └── apaas-web/
│       ├── index.html
│       ├── pages/          (login, register, dashboard, farms, crops, problems, analysis, advisories, profile)
│       ├── css/            (style.css, layout.css, components.css, responsive.css)
│       ├── js/             (app.js, api.js, auth.js, dashboard.js, farms.js, crops.js, problems.js)
│       └── assets/         (images/, icons/)
├── backend/
│   ├── pom.xml
│   └── src/
│       ├── main/
│       │   ├── java/org/apaas/
│       │   │   ├── ApaasApplication.java
│       │   │   ├── controller/
│       │   │   ├── service/
│       │   │   ├── repository/
│       │   │   ├── model/
│       │   │   ├── dto/
│       │   │   ├── config/
│       │   │   └── exception/
│       │   └── resources/
│       │       ├── application.properties
│       │       └── db/migration/
│       └── test/java/org/apaas/service/
├── database/
│   ├── documentation/
│   └── diagrams/
├── docs/
│   ├── requirements/
│   ├── architecture/
│   ├── database/
│   ├── frontend/
│   ├── backend/
│   └── testing/
└── scripts/
    ├── run-frontend.ps1
    ├── run-backend.ps1
    └── test.ps1
```

## Architecture

Single Spring Boot backend following `Controller -> Service -> Repository -> MySQL`:

- `GET /api/v1/health` — API health check
- `GET /api/v1/crops` — List active crops from MySQL
- `POST /api/v1/analysis/evaluate` — Weighted rule-match & evidence-coverage evaluation

## Prerequisites

- **JDK 21**
- **Apache Maven 3.9+**
- **MySQL Server 8**
- Optional: Python 3 (used by `scripts/run-frontend.ps1` as a static file server)

## Setup & Running

1. **Create the MySQL database:**
   ```sql
   CREATE DATABASE apaas_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```
2. **Configure environment variables:**
   Copy `.env.example` to `.env` and update `APAAS_DB_USER` and `APAAS_DB_PASSWORD`.
3. **Run the backend (Flyway runs `V1__initial_schema.sql` and `V2__seed_initial_data.sql` automatically):**
   ```powershell
   .\scripts\run-backend.ps1
   ```
   Or manually:
   ```powershell
   cd backend
   mvn spring-boot:run
   ```
4. **Run the frontend:**
   ```powershell
   .\scripts\run-frontend.ps1
   ```
   Then open `http://127.0.0.1:5500/index.html`.
5. **Run backend tests:**
   ```powershell
   .\scripts\test.ps1
   ```

## Documentation

- [Existing Project Audit](docs/architecture/existing-project-audit.md)
- [Project Restructuring Report](docs/architecture/PROJECT_RESTRUCTURING_REPORT.md)
- [Database Schema Overview](database/documentation/schema-overview.md)
