 APAAS — System Design Document
 
| Item | Detail |
|---|---|
| **Project** | Agricultural Problem Analysis and Advisory System |
| **Document** | System Design Specification |
| **Version** | 1.0 |
| **Related documents** | `requirements.md`, `database_design.md` |
 
## Contents
 
1. [Introduction](#1-introduction)
2. [System Architecture](#2-system-architecture)
3. [Backend Design](#3-backend-design)
4. [Rule-Based Diagnostic Engine](#4-rule-based-diagnostic-engine)
5. [Main Workflows](#5-main-workflows)
6. [Frontend Design](#6-frontend-design)
7. [API Design](#7-api-design)
8. [Database Architecture](#8-database-architecture)
9. [Security Design](#9-security-design)
10. [Error Handling](#10-error-handling)
11. [Deployment and Execution](#11-deployment-and-execution)
12. [Requirements Traceability](#12-requirements-traceability)
13. [Design Limitations](#13-design-limitations)
14. [Conclusion](#14-conclusion)
 
---
 
## 1. Introduction
 
### 1.1 Purpose
 
This document describes the architecture and technical design of APAAS. It explains how the frontend, backend, database and rule-based diagnostic engine work together to analyze agricultural problems and provide recommendations.
 
### 1.2 Design Objectives
 
- Separate presentation, business logic and data management.
- Support maintainable and reusable components.
- Protect application data.
- Support structured agricultural observations.
- Provide explainable, rule-based diagnostic analysis.
- Allow future expansion.
 
---
 
## 2. System Architecture
 
APAAS follows a three-tier architecture.
 
```mermaid
flowchart TD
    subgraph P[Presentation Tier]
        UI[HTML5, CSS3, JavaScript]
    end
    subgraph A[Application Tier - Java]
        C[Controllers] --> S[Services]
        S --> E[Diagnostic Engine]
        S --> R[Repositories]
    end
    subgraph D[Data Tier]
        DB[(MySQL 8.0)]
    end
    UI <-->|HTTP / JSON| C
    R <-->|SQL / JDBC| DB
```
 
| Tier | Technology | Responsibilities |
|---|---|---|
| Presentation | HTML5, CSS3, JavaScript | Display pages, collect and pre-validate input, manage navigation, call the backend, show responses. |
| Application | Java | Authenticate and authorize, apply business rules, validate data, run diagnostic rules, return structured responses. |
| Data | MySQL Server 8.0 | Store users, farms, fields, crops, observations, knowledge, rules and recommendations; enforce integrity. |
 
---
 
## 3. Backend Design
 
All packages are under `backend/src/main/java/com/apaas/`.
 
| Layer | Package | Responsibilities |
|---|---|---|
| Controller | `controller/` | Receive HTTP requests, read parameters and bodies, call services, return responses. |
| Service | `service/` | Implement business logic, coordinate repositories, run diagnostic matching, prepare results. |
| Repository | `repository/` | Execute queries, manage records and support transactions. |
| Model | `model/` | Represent application entities and data structures. |
| Configuration | `config/` | Configure the database connection, security and shared settings. |
 
Dependencies flow in one direction: controllers call services, and services call repositories. The diagnostic engine is part of the service layer.
 
**Controllers:** `AuthenticationController`, `UserController`, `FarmController`, `CropController`, `ObservationController`, `DiagnosisController`, `RecommendationController`, `KnowledgeController`, `ReportController`.
 
---
 
## 4. Rule-Based Diagnostic Engine
 
The engine compares the attributes of a submitted observation with predefined rules stored in the database. It does not use machine learning.
 
### 4.1 Input
 
- Crop.
- Symptoms.
- Soil moisture.
- Humidity.
- Growth condition.
- Other relevant environmental measurements.
 
### 4.2 Processing
 
1. Receive the observation.
2. Validate the submitted information.
3. Retrieve the active rules for the selected crop.
4. Compare observation attributes with rule conditions.
5. Calculate a match score for each applicable problem.
6. Rank the problems by score.
7. Retrieve explanations and recommendations.
8. Return the results to the frontend.
 
### 4.3 Scoring Method
 
Each rule condition has a weight that reflects its importance:
 
```text
match score = (sum of weights of matched conditions / sum of all condition weights) × 100
```
 
For example, if a rule has condition weights of 50, 30 and 20, and the first two match, the score is 80%.
 
Problems with no matched conditions are excluded. If nothing matches, the system reports that no known problem was identified and suggests consulting an agricultural expert.
 
### 4.4 Output
 
| Possible Problem | Match Score |
|---|---:|
| Excessive watering | 85% |
| Nutrient deficiency | 60% |
| Fungal problem | 40% |
 
*Values are illustrative.* Each result lists its matched conditions as the explanation, followed by the related recommendations.
 
> **Note:** A match score shows how closely an observation fits a rule. It is not a statistical probability or a confirmed diagnosis.
 
---
 
## 5. Main Workflows
 
### 5.1 User Authentication
 
```mermaid
sequenceDiagram
    actor U as User
    participant F as Frontend
    participant B as Backend
    participant DB as MySQL
    U->>F: Enter credentials
    F->>B: Login request
    B->>DB: Retrieve user record
    DB-->>B: User data and password hash
    B->>B: Verify password
    B-->>F: Session or error
    F-->>U: Dashboard or error message
```
 
### 5.2 Agricultural Observation and Diagnosis
 
```mermaid
sequenceDiagram
    actor U as Farmer
    participant F as Frontend
    participant B as Backend
    participant DB as MySQL
    U->>F: Select farm and crop, enter symptoms
    F->>B: Submit observation
    B->>B: Validate and authorize
    B->>DB: Save observation
    B->>DB: Load active rules
    DB-->>B: Rules and conditions
    B->>B: Score and rank problems
    B->>DB: Save diagnosis results
    B-->>F: Ranked results and recommendations
    F-->>U: Display results
```
 
### 5.3 Knowledge Management
 
```mermaid
flowchart LR
    A[Expert opens knowledge management] --> B[Create or update knowledge]
    B --> C[Define diagnostic rules]
    C --> D{Valid?}
    D -- No --> B
    D -- Yes --> E[(Save to MySQL)]
    E --> F[Active rules available for evaluation]
```
 
---
 
## 6. Frontend Design
 
| Directory | Responsibility |
|---|---|
| `public/` | Public information pages. |
| `auth/` | Authentication pages. |
| `dashboard/` | Farmer workspace. |
| `expert/` | Agricultural knowledge management. |
| `admin/` | Administration interfaces. |
| `css/` | Visual styling. |
| `js/` | Frontend functionality. |
| `assets/` | Images, icons and fonts. |
 
The `api.js` module centralizes all HTTP communication with the backend.
 
---
 
## 7. API Design
 
The following endpoints are a proposed starting point.
 
| Method | Endpoint | Purpose | Access |
|---|---|---|---|
| POST | `/api/auth/register` | Create an account | Public |
| POST | `/api/auth/login` | Log in | Public |
| POST | `/api/auth/logout` | Log out | Authenticated |
| GET, POST | `/api/farms` | List or create farms | Farmer |
| POST | `/api/observations` | Submit an observation | Farmer |
| GET | `/api/observations` | View observation history | Farmer |
| GET | `/api/diagnoses/{id}` | View a diagnosis result | Farmer |
| POST | `/api/rules` | Create a diagnostic rule | Expert |
| GET | `/api/admin/reports` | View system reports | Administrator |
 
---
 
## 8. Database Architecture
 
MySQL provides persistent storage, grouped into these areas:
 
- Users and roles.
- Farms and fields.
- Crops and planting cycles.
- Agricultural observations.
- Agricultural knowledge and sources.
- Diagnostic rules and conditions.
- Diagnosis results.
- Recommendations.
- Administration and activity records.
 
Relationships are maintained with primary keys, foreign keys and constraints. The detailed structure is documented in `database_design.md` and implemented in the SQL schema.
 
---
 
## 9. Security Design
 
1. Hash passwords on the backend with a suitable algorithm such as bcrypt or Argon2.
2. Require authentication for protected operations.
3. Enforce role-based authorization on the backend.
4. Check record ownership so farmers access only their own data.
5. Validate input on both frontend and backend.
6. Use parameterized database queries.
7. Manage sessions or tokens securely.
8. Configure CORS restrictively.
9. Keep database credentials out of source control.
10. Return errors without exposing internal details.
 
Frontend restrictions never replace backend authorization.
 
---
 
## 10. Error Handling
 
| Condition | HTTP Status |
|---|---:|
| Invalid input or request | 400 |
| Authentication failure | 401 |
| Authorization failure | 403 |
| Missing record | 404 |
| Unexpected server error | 500 |
| Database unavailable | 503 |
 
The backend returns structured error responses, and the frontend displays clear messages.
 
---
 
## 11. Deployment and Execution
 
The development environment consists of:
 
- Java Development Kit.
- MySQL Server 8.0.
- A modern web browser.
- PowerShell for project scripts.
- Maven or Gradle, if selected.
 
Scripts under `scripts/` start the backend and frontend and check the project structure. Deployment configuration will be finalized once the build tool and hosting environment are chosen.
 
---
 
## 12. Requirements Traceability
 
| Requirements | Design Components |
|---|---|
| FR-01 to FR-03 | `AuthenticationController`, `auth/` |
| FR-04, FR-05 | `UserController`, `admin/` |
| FR-06, FR-07 | `FarmController`, `dashboard/` |
| FR-08 | `CropController`, `dashboard/` |
| FR-09, FR-10 | `ObservationController`, `dashboard/` |
| FR-11 to FR-13 | `DiagnosisController`, diagnostic engine |
| FR-14 | `RecommendationController` |
| FR-15 to FR-17 | `KnowledgeController`, `expert/` |
| FR-18 | `ReportController`, `admin/` |
 
---
 
## 13. Design Limitations
 
- Results depend on the quality of the predefined rules.
- Incomplete or incorrect observations may produce misleading results.
- Match scores are not confirmed diagnoses.
- Agricultural knowledge requires expert review.
- External data sources would need separate integration.
 
---
 
## 14. Conclusion
 
The design separates user interaction, application processing and data management. This provides a maintainable foundation for agricultural observation, rule-based analysis and recommendations.