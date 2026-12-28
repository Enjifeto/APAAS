# APAAS Agent & Contributor Guidelines

## Approved Stack
- **Frontend:** HTML5, CSS3, JavaScript (ES6+) inside `frontend/apaas-web/`
- **Backend:** Java 21, Spring Boot, Spring Web, Spring Data JPA, Hibernate, Maven inside `backend/`
- **Database:** MySQL Server 8 with Flyway migrations in `backend/src/main/resources/db/migration/`

## Strictly Disallowed
- C++, React, Angular, Vue, TypeScript, Node.js backend, Python backend, microservices, unnecessary abstractions.

## Architecture Rules
- Single Spring Boot application (`org.apaas.ApaasApplication`).
- Keep layering simple and academic-friendly: `Controller -> Service -> Repository -> MySQL`.
- Store database credentials in environment variables (`APAAS_DB_*`), never hardcode secrets.
- Keep all Flyway SQL migrations only in `backend/src/main/resources/db/migration/`.
- Never leave broken relative paths, unused files, or duplicate directories.
