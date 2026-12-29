# APAAS — System Requirements Specification
 
**Project:** Agricultural Problem Analysis and Advisory System  
**Document:** System Requirements Specification  
**Version:** 1.0  
**Academic Context:** Internet Programming I and System Analysis and Modeling
 
---
 
## 1. Introduction
 
### 1.1 Purpose
 
This document defines the functional and non-functional requirements of the Agricultural Problem Analysis and Advisory System (APAAS).
 
It provides a shared understanding of the system's expected behavior, features, limitations, and quality requirements for developers, testers, project managers, and other stakeholders.
 
### 1.2 Project Background
 
Farmers may experience agricultural problems such as unusual leaf color, slow growth, poor soil conditions, and crop diseases. Identifying possible causes requires considering several factors together.
 
APAAS is designed to help users record agricultural observations and analyze them using predefined agricultural knowledge and diagnostic rules.
 
The system compares user-provided information with stored rules and presents possible agricultural problems with matching scores and relevant recommendations.
 
### 1.3 Project Objectives
 
The main objectives are:
 
1. Provide a structured platform for recording agricultural information.
2. Allow users to manage farms and crops.
3. Collect crop symptoms and environmental observations.
4. Analyze observations using predefined diagnostic rules.
5. Rank possible agricultural problems based on rule matching.
6. Present explanations and relevant recommendations.
7. Allow authorized experts to maintain agricultural knowledge.
8. Provide administrators with user and system management facilities.
 
### 1.4 Scope
 
APAAS includes:
 
- User registration and authentication.
- User and role management.
- Farm and field management.
- Crop and planting-cycle management.
- Agricultural observation management.
- Rule-based agricultural problem analysis.
- Diagnostic result presentation.
- Agricultural recommendations.
- Agricultural knowledge and diagnostic rule management.
- Administrative reporting and configuration.
 
The system is not intended to replace professional agricultural consultation or laboratory testing.
 
---
 
## 2. Stakeholders and Users
 
| Stakeholder | Responsibilities |
|---|---|
| Farmer | Manages farm information and submits observations. |
| Agricultural Expert | Maintains agricultural knowledge and diagnostic rules. |
| Administrator | Manages users, roles, and system configuration. |
| Project Manager | Coordinates development and evaluates project progress. |
| Development Team | Designs, implements, tests, and maintains the system. |
 
---
 
## 3. Functional Requirements
 
Functional requirements describe what the system must do.
 
### FR-01: User Registration
 
The system shall allow new users to create accounts by providing required registration information.
 
### FR-02: User Authentication
 
The system shall allow registered users to log in using valid credentials.
 
### FR-03: User Logout
 
The system shall allow authenticated users to terminate their sessions securely.
 
### FR-04: User Management
 
The system shall allow authorized administrators to view, manage, and update user accounts.
 
### FR-05: Role Management
 
The system shall support role-based access to application functionality.
 
### FR-06: Farm Management
 
The system shall allow farmers to register, view, update, and manage their farm information.
 
### FR-07: Field Management
 
The system shall allow users to organize fields under their farms.
 
### FR-08: Crop Management
 
The system shall allow users to record and manage crops, crop varieties, and planting information.
 
### FR-09: Agricultural Observation
 
The system shall allow users to record crop symptoms and relevant environmental conditions.
 
### FR-10: Observation History
 
The system shall allow users to view previously submitted observations.
 
### FR-11: Diagnostic Analysis
 
The system shall compare submitted observations with stored predefined diagnostic rules.
 
### FR-12: Problem Ranking
 
The system shall calculate and display rule-match scores for possible agricultural problems.
 
### FR-13: Diagnostic Explanation
 
The system shall provide explanations indicating why a particular agricultural problem matched the submitted observation.
 
### FR-14: Agricultural Recommendations
 
The system shall display relevant recommendations associated with possible agricultural problems.
 
### FR-15: Knowledge Management
 
The system shall allow authorized agricultural experts to manage agricultural problems, symptoms, and related knowledge.
 
### FR-16: Diagnostic Rule Management
 
The system shall allow authorized experts to create, update, activate, and deactivate diagnostic rules.
 
### FR-17: Knowledge Source Management
 
The system shall allow authorized users to maintain references and sources supporting agricultural knowledge.
 
### FR-18: Reporting
 
The system shall provide authorized administrators with relevant system reports and statistics.
 
---
 
## 4. Non-Functional Requirements
 
Non-functional requirements describe how well the system should operate.
 
### 4.1 Usability
 
- The interface should be understandable and easy to navigate.
- Forms should provide clear labels and validation messages.
- Diagnostic results should be presented in a readable format.
 
### 4.2 Performance
 
- Common application operations should respond within a reasonable time.
- Database queries should be designed efficiently.
- Diagnostic rules should be evaluated without unnecessary processing.
 
### 4.3 Security
 
- Passwords must be securely hashed on the backend.
- Protected operations must require authentication.
- Role-based authorization must be enforced by the backend.
- User input must be validated.
- Database access must use appropriate access controls.
- Sensitive information must not be exposed in frontend code.
 
### 4.4 Reliability
 
- The system should handle invalid input without crashing.
- Database failures should produce meaningful error responses.
- Important user operations should preserve data integrity.
 
### 4.5 Maintainability
 
- Frontend, backend, and database responsibilities should remain separated.
- JavaScript modules should have clear responsibilities.
- Backend functionality should be organized into appropriate layers.
- Database changes should be documented.
 
### 4.6 Compatibility
 
- The frontend should support modern web browsers.
- The interface should adapt to desktop, tablet, and mobile screens.
 
### 4.7 Scalability
 
- The architecture should allow additional crops, agricultural problems, diagnostic rules, and users to be introduced without redesigning the entire system.
 
---
 
## 5. Business Rules
 
1. A user must authenticate before accessing protected application functions.
2. A farmer can manage only farms and records they are authorized to access.
3. A field must belong to an existing farm.
4. Crop planting information must reference valid agricultural records.
5. An observation must contain the required crop and condition information.
6. Diagnostic analysis must use active predefined rules.
7. Diagnostic results must be based on rule matching, not machine learning.
8. A rule-match score must not be presented as a confirmed probability or diagnosis.
9. Only authorized experts can maintain diagnostic knowledge and rules.
10. Only authorized administrators can perform administrative operations.
 
---
 
## 6. System Constraints
 
- Frontend technologies: HTML5, CSS3, JavaScript.
- Backend technology: Java.
- Database technology: MySQL Server 8.0.
- Diagnostic approach: predefined agricultural rules and matching logic.
- The application uses a frontend–backend–database architecture.
- Backend and database operations must not be performed directly by browser-side JavaScript.
 
---
 
## 7. Assumptions and Dependencies
 
- Users have access to a modern web browser.
- The application server can communicate with the MySQL database.
- Agricultural knowledge and diagnostic rules are supplied and reviewed by appropriate experts.
- The backend exposes the API endpoints required by the frontend.
- Users provide sufficiently accurate observation information.
 
---
 
## 8. Acceptance Criteria
 
APAAS can be considered functionally complete when:
 
- [ ] Users can register, log in, and log out.
- [ ] Authorized users can manage farm information.
- [ ] Users can manage crop and planting information.
- [ ] Users can submit agricultural observations.
- [ ] The backend evaluates observations using predefined rules.
- [ ] The system displays ranked possible problems.
- [ ] Diagnostic explanations and recommendations are displayed.
- [ ] Experts can manage agricultural knowledge and rules.
- [ ] Administrators can manage users and roles.
- [ ] Application data is stored in MySQL.
- [ ] Frontend and backend integration works correctly.
- [ ] Main application workflows have been tested.
 
---
 
## 9. Conclusion
 
This requirements specification establishes the expected capabilities and quality characteristics of APAAS.
 
It serves as a reference for system analysis, design, implementation, testing, and project evaluation.