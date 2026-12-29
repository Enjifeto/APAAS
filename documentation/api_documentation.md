# APAAS — API Documentation
 
| Item | Detail |
|---|---|
| **Project** | Agricultural Problem Analysis and Advisory System |
| **Document** | API Documentation |
| **Version** | 1.0 |
| **Backend** | Java |
| **Protocol** | HTTP and JSON |
| **Status** | Proposed contract, not yet verified against an implementation |
| **Related documents** | `requirements.md`, `system_design.md`, `database_design.md` |
 
## Contents
 
1. [Conventions](#1-conventions)
2. [Authentication](#2-authentication)
3. [Farms and Fields](#3-farms-and-fields)
4. [Crops and Planting Cycles](#4-crops-and-planting-cycles)
5. [Observations](#5-observations)
6. [Diagnoses](#6-diagnoses)
7. [Recommendations](#7-recommendations)
8. [Knowledge Management](#8-knowledge-management)
9. [Administration](#9-administration)
10. [Dashboard and Contact](#10-dashboard-and-contact)
11. [Security](#11-security)
12. [Frontend Integration](#12-frontend-integration)
13. [Implementation Checklist](#13-implementation-checklist)
 
---
 
## 1. Conventions
 
### 1.1 Base URL
 
```text
http://localhost:8080/api
```
 
Endpoint paths below are relative to this URL. This address is for local development; production must use HTTPS.
 
### 1.2 Format
 
- Request and response bodies are JSON (`Content-Type: application/json`).
- Field names use `camelCase`.
- Dates use ISO 8601 (`2026-12-01`).
 
### 1.3 Methods
 
| Method | Purpose |
|---|---|
| `GET` | Retrieve data. |
| `POST` | Create a record or perform an operation. |
| `PUT` | Replace an existing record. |
| `PATCH` | Partially update a record. |
| `DELETE` | Delete a record, where permitted. |
 
### 1.4 Responses
 
Success:
 
```json
{
  "success": true,
  "message": "Operation completed successfully.",
  "data": {}
}
```
 
Error:
 
```json
{
  "success": false,
  "message": "Validation failed.",
  "errors": [
    { "field": "email", "message": "Email is required." }
  ]
}
```
 
`errors` is included only for validation failures. A `204` response has no body.
 
### 1.5 Status Codes
 
| Code | Meaning |
|---:|---|
| 200 | Request successful. |
| 201 | Resource created. |
| 204 | Successful, no response body. |
| 400 | Invalid request. |
| 401 | Authentication required or failed. |
| 403 | Access forbidden. |
| 404 | Resource not found. |
| 409 | Conflict with existing data. |
| 500 | Internal server error. |
| 503 | Service or database unavailable. |
 
### 1.6 Access Levels
 
**Public** needs no login. **Authenticated** means any logged-in user. **Farmer**, **Expert** and **Admin** require that role. Farmers can access only their authorized records.
 
---
 
## 2. Authentication
 
| Method | Endpoint | Access | Success |
|---|---|---|---:|
| `POST` | `/auth/register` | Public | 201 |
| `POST` | `/auth/login` | Public | 200 |
| `POST` | `/auth/logout` | Authenticated | 204 |
 
### 2.1 Register
 
```json
{
  "fullName": "Example User",
  "email": "user@example.com",
  "password": "example-password"
}
```
 
New accounts receive the `FARMER` role. Clients cannot choose a role. A duplicate email returns `409`.
 
### 2.2 Login
 
```json
{
  "email": "user@example.com",
  "password": "example-password"
}
```
 
Response:
 
```json
{
  "success": true,
  "message": "Login successful.",
  "data": {
    "user": { "id": 1, "fullName": "Example User", "roles": ["FARMER"] }
  }
}
```
 
The session is kept in a secure, backend-managed cookie. Invalid credentials return `401` without revealing which field was wrong.
 
---
 
## 3. Farms and Fields
 
| Method | Endpoint | Purpose | Access |
|---|---|---|---|
| `GET` | `/farms` | List accessible farms. | Farmer |
| `POST` | `/farms` | Create a farm. | Farmer |
| `PUT` | `/farms/{farmId}` | Update a farm. | Farmer |
| `DELETE` | `/farms/{farmId}` | Delete a farm. | Farmer |
| `GET` | `/farms/{farmId}/fields` | List fields. | Farmer |
| `POST` | `/farms/{farmId}/fields` | Create a field. | Farmer |
| `PUT` | `/fields/{fieldId}` | Update a field. | Farmer |
| `DELETE` | `/fields/{fieldId}` | Delete a field. | Farmer |
 
Create a farm (`farmSize` is in hectares):
 
```json
{
  "farmName": "Green Valley Farm",
  "location": "Example Location",
  "farmSize": 5.5,
  "description": "Agricultural production farm"
}
```
 
Deleting a record that has dependent data returns `409`.
 
---
 
## 4. Crops and Planting Cycles
 
| Method | Endpoint | Purpose | Access |
|---|---|---|---|
| `GET` | `/crops` | List crops and varieties. | Authenticated |
| `GET` | `/planting-cycles` | List planting cycles. | Farmer |
| `POST` | `/planting-cycles` | Create a planting cycle. | Farmer |
 
```json
{
  "fieldId": 1,
  "cropId": 2,
  "varietyId": 1,
  "plantingDate": "2026-12-01"
}
```
 
`varietyId` is optional. If given, it must belong to the selected crop.
 
---
 
## 5. Observations
 
| Method | Endpoint | Purpose | Access |
|---|---|---|---|
| `GET` | `/symptoms` | List selectable symptoms. | Authenticated |
| `GET` | `/observations` | View observation history. | Farmer |
| `POST` | `/observations` | Submit an observation. | Farmer |
 
```json
{
  "plantingCycleId": 1,
  "symptomIds": [3, 7],
  "measurements": [
    { "type": "SOIL_MOISTURE", "value": "VERY_WET" },
    { "type": "HUMIDITY", "value": "HIGH" },
    { "type": "GROWTH_CONDITION", "value": "SLOW" }
  ],
  "notes": "Leaves are becoming yellow."
}
```
 
Response (`201`):
 
```json
{
  "success": true,
  "message": "Observation submitted successfully.",
  "data": { "observationId": 101 }
}
```
 
At least one symptom or measurement is required. Numeric measurements also include a `unit`.
 
---
 
## 6. Diagnoses
 
| Method | Endpoint | Purpose | Access |
|---|---|---|---|
| `POST` | `/diagnoses` | Analyze a saved observation. | Farmer |
| `GET` | `/diagnoses/{diagnosisId}` | Retrieve a previous diagnosis. | Farmer |
 
Request:
 
```json
{ "observationId": 101 }
```
 
Response (`201`):
 
```json
{
  "success": true,
  "message": "Diagnosis completed.",
  "data": {
    "diagnosisId": 501,
    "results": [
      {
        "problemId": 1,
        "problemName": "Excessive watering",
        "matchScore": 85,
        "explanation": "Wet-soil and crop-symptom conditions matched."
      },
      {
        "problemId": 2,
        "problemName": "Nutrient deficiency",
        "matchScore": 60,
        "explanation": "Some recorded symptoms matched."
      }
    ]
  }
}
```
 
Results are sorted by `matchScore`, highest first. An empty `results` array means no known problem matched.
 
> **Note:** A match score is a rule-matching result, not a probability or a confirmed diagnosis.
 
---
 
## 7. Recommendations
 
| Method | Endpoint | Purpose | Access |
|---|---|---|---|
| `GET` | `/recommendations` | List recommendations. | Authenticated |
| `GET` | `/problems/{problemId}/recommendations` | List recommendations for a problem. | Authenticated |
 
---
 
## 8. Knowledge Management
 
| Method | Endpoint | Purpose | Access |
|---|---|---|---|
| `GET`, `POST` | `/problems` | List or create problems. | Expert |
| `PUT` | `/problems/{problemId}` | Update a problem. | Expert |
| `POST` | `/symptoms` | Create a symptom. | Expert |
| `GET`, `POST` | `/rules` | List or create rules. | Expert |
| `PUT` | `/rules/{ruleId}` | Update a rule. | Expert |
| `PATCH` | `/rules/{ruleId}/status` | Activate or deactivate a rule. | Expert |
| `GET`, `POST` | `/knowledge-sources` | List or add references. | Expert |
 
Create a rule:
 
```json
{
  "problemId": 1,
  "cropId": 2,
  "ruleName": "Waterlogging signs",
  "conditions": [
    { "type": "SOIL_MOISTURE", "operator": "EQUALS", "value": "VERY_WET", "weight": 60 },
    { "symptomId": 3, "weight": 40 }
  ]
}
```
 
*Values are illustrative and are not verified agricultural knowledge.*
 
---
 
## 9. Administration
 
| Method | Endpoint | Purpose | Access |
|---|---|---|---|
| `GET` | `/admin/users` | List users. | Admin |
| `PATCH` | `/admin/users/{userId}` | Update or deactivate a user. | Admin |
| `PUT` | `/admin/users/{userId}/roles` | Assign roles. | Admin |
| `GET` | `/admin/reports` | View system statistics. | Admin |
 
---
 
## 10. Dashboard and Contact
 
| Method | Endpoint | Purpose | Access |
|---|---|---|---|
| `GET` | `/dashboard/summary` | Get the farmer's totals. | Farmer |
| `POST` | `/contact` | Send a contact message. | Public |
 
Dashboard data:
 
```json
{ "farmCount": 3, "fieldCount": 8, "cropCount": 12, "observationCount": 15 }
```
 
Contact request:
 
```json
{
  "name": "Example User",
  "email": "user@example.com",
  "subject": "System question",
  "message": "I would like more information."
}
```
 
Messages are stored for an administrator to review.
 
---
 
## 11. Security
 
- The backend manages authentication and enforces authorization.
- Passwords are never returned in responses.
- All input is validated on the server.
- Database queries are parameterized.
- Session cookies use `HttpOnly`, `Secure` (over HTTPS) and `SameSite`.
- State-changing requests are protected against CSRF.
- Login and contact endpoints are rate-limited.
- Errors never expose credentials or internal details.
 
---
 
## 12. Frontend Integration
 
All requests go through `frontend/js/api.js`:
 
```javascript
const farms = await API.get("/farms");
 
const result = await API.post("/diagnoses", { observationId: 101 });
```
 
---
 
## 13. Implementation Checklist
 
For each endpoint:
 
- [ ] Implement the controller and service logic.
- [ ] Connect the repository to MySQL.
- [ ] Add authentication and authorization.
- [ ] Validate request data.
- [ ] Test successful and unsuccessful requests.
- [ ] Verify frontend integration.
 