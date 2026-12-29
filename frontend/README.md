# APAAS — Frontend

**Agricultural Problem Analysis and Advisory System**

The frontend is the user-facing part of APAAS. It provides a responsive web interface through which farmers, agricultural experts, and administrators can interact with the system.

It is developed using **HTML5, CSS3, and JavaScript** and is designed to communicate with a Java backend and MySQL Server 8.0 database.

---

## 1. Project Overview

APAAS helps users record agricultural observations, identify possible crop problems, and receive relevant recommendations.

The frontend supports the following activities:

- User registration and login.
- Farm, field, and crop management.
- Recording crop symptoms and environmental conditions.
- Submitting observations for analysis.
- Viewing ranked possible agricultural problems.
- Reviewing recommendations.
- Managing agricultural knowledge and diagnostic rules through appropriate interfaces.

**Important:** APAAS uses predefined agricultural knowledge and rule-based matching. It does not use Artificial Intelligence or Machine Learning.

---

## 2. Technology Stack

| Technology | Responsibility |
|---|---|
| HTML5 | Defines page structure and content. |
| CSS3 | Controls visual presentation and responsive layouts. |
| JavaScript | Handles user interactions and frontend logic. |
| Fetch API | Sends HTTP requests to the Java backend. |
| Java | Provides backend services and business logic. |
| MySQL Server 8.0 | Stores application data. |

---

## 3. Frontend Directory Structure

```text
frontend/
│
├── public/
│   ├── index.html
│   ├── about.html
│   ├── how-it-works.html
│   ├── knowledge.html
│   └── contact.html
│
├── auth/
│   ├── login.html
│   └── register.html
│
├── dashboard/
│   ├── overview.html
│   ├── farms.html
│   ├── crops.html
│   ├── observations.html
│   ├── diagnosis.html
│   └── recommendations.html
│
├── expert/
│   ├── agricultural-knowledge.html
│   ├── diagnostic-rules.html
│   └── knowledge-sources.html
│
├── admin/
│   ├── users.html
│   ├── roles.html
│   ├── reports.html
│   └── settings.html
│
├── css/
│   ├── style.css
│   ├── public.css
│   ├── dashboard.css
│   ├── forms.css
│   └── responsive.css
│
├── js/
│   ├── main.js
│   ├── navigation.js
│   ├── auth.js
│   ├── dashboard.js
│   ├── farms.js
│   ├── crops.js
│   ├── observations.js
│   ├── diagnosis.js
│   ├── api.js
│   └── script.js
│
└── assets/
    ├── images/
    ├── icons/
    └── fonts/
```

---

## 4. Frontend Page Responsibilities

### 4.1 Public Website

These pages introduce APAAS to visitors before they enter the application.

| File | Responsibility |
|---|---|
| `public/index.html` | Homepage and introduction to APAAS. |
| `public/about.html` | Explains the system's purpose and objectives. |
| `public/how-it-works.html` | Explains the agricultural observation and diagnosis workflow. |
| `public/knowledge.html` | Introduces agricultural knowledge and diagnostic concepts. |
| `public/contact.html` | Provides contact information and a contact form. |

### 4.2 Authentication

| File | Responsibility |
|---|---|
| `auth/login.html` | Allows existing users to sign in. |
| `auth/register.html` | Provides the user registration interface. |

### 4.3 Application Dashboard

| File | Responsibility |
|---|---|
| `dashboard/overview.html` | Displays application statistics and recent activities. |
| `dashboard/farms.html` | Manages farms and their information. |
| `dashboard/crops.html` | Manages crops, varieties, and planting cycles. |
| `dashboard/observations.html` | Records crop symptoms and environmental conditions. |
| `dashboard/diagnosis.html` | Displays possible problems and rule-match results. |
| `dashboard/recommendations.html` | Displays recommendations associated with identified problems. |

### 4.4 Agricultural Expert Section

| File | Responsibility |
|---|---|
| `expert/agricultural-knowledge.html` | Manages agricultural problems, symptoms, and related knowledge. |
| `expert/diagnostic-rules.html` | Provides an interface for managing diagnostic rules. |
| `expert/knowledge-sources.html` | Manages agricultural knowledge references and sources. |

### 4.5 Administration Section

| File | Responsibility |
|---|---|
| `admin/users.html` | Manages registered users. |
| `admin/roles.html` | Manages user roles and permissions. |
| `admin/reports.html` | Displays system reports and statistics. |
| `admin/settings.html` | Provides system configuration interfaces. |

---

## 5. CSS File Responsibilities

CSS files separate visual responsibilities so the interface can be maintained consistently.

| File | Responsibility |
|---|---|
| `style.css` | Global styles, typography, colors, buttons, cards, tables, and common components. |
| `public.css` | Styling for public website pages. |
| `dashboard.css` | Styling for the authenticated application workspace. |
| `forms.css` | Shared styling for login, registration, contact, and application forms. |
| `responsive.css` | Responsive layouts for desktop, tablet, and mobile screens. |

### Design Direction

APAAS follows a modern agricultural decision-support design.

| Design Element | Value |
|---|---|
| Primary forest green | `#173F35` |
| Agricultural green | `#477B57` |
| Background | `#F6F8F4` |
| White | `#FFFFFF` |
| Dark text | `#26382F` |
| Heading font | Manrope |
| Body font | DM Sans |

The interface should prioritize readability, accessibility, consistency, and ease of use.

---

## 6. JavaScript File Responsibilities

JavaScript handles frontend behavior, form interactions, navigation, and communication with backend services.

| File | Responsibility |
|---|---|
| `main.js` | Common frontend utilities and shared functionality. |
| `navigation.js` | Navigation behavior and mobile menu interactions. |
| `auth.js` | Login, registration, and logout interactions. |
| `dashboard.js` | Loads and displays dashboard information. |
| `farms.js` | Handles farm-related operations. |
| `crops.js` | Handles crop and planting-cycle operations. |
| `observations.js` | Handles agricultural observation submission. |
| `diagnosis.js` | Requests diagnosis and displays analysis results. |
| `api.js` | Centralizes HTTP requests to backend endpoints. |
| `script.js` | General frontend initialization and shared page behavior. |

### JavaScript Architecture

The frontend follows a modular approach:

1. HTML defines the page structure.
2. CSS controls the appearance.
3. JavaScript handles user interactions.
4. `api.js` provides a common communication interface.
5. The Java backend processes requests and applies business rules.
6. MySQL stores and retrieves persistent application data.

---

## 7. Running the Frontend

### Requirements

- Visual Studio Code or another code editor.
- A modern web browser.
- Live Server extension for Visual Studio Code.

### Steps

1. Open the APAAS project folder in Visual Studio Code.
2. Open the `frontend` directory.
3. Locate the desired HTML page.
4. Right-click the HTML file.
5. Select **Open with Live Server**.
6. The page will open in your default browser.

For example, start with:

```text
frontend/public/index.html
```

The frontend can be viewed independently during development. Backend-dependent features require the Java backend to be running.

---

## 8. Backend Integration

The frontend is designed to communicate with the Java backend through HTTP requests.

The current API configuration is:

```javascript
const API_BASE_URL = "http://localhost:8080/api";
```

The shared API module provides methods such as:

```javascript
API.get("/farms");

API.post("/farms", farmData);

API.put("/farms/1", updatedFarmData);

API.delete("/farms/1");
```

These examples represent planned API communication. The corresponding Java endpoints must be implemented before the operations can work.

### Integration Responsibilities

| Frontend Module | Backend Responsibility |
|---|---|
| Authentication | Registration, login, logout, and authorization. |
| Farms | Farm and field management. |
| Crops | Crop and planting-cycle management. |
| Observations | Saving crop observations and measurements. |
| Diagnosis | Executing predefined diagnostic rules and returning results. |
| Recommendations | Retrieving relevant agricultural recommendations. |
| Administration | User, role, and system management. |

---

## 9. Agricultural Diagnosis Presentation

The frontend displays the results returned by the backend rule engine.

An illustrative result might look like this:

| Possible Problem | Rule-Match Score |
|---|---:|
| Excessive watering | 85% |
| Nutrient deficiency | 60% |
| Fungal problem | 40% |

These percentages represent **rule-match scores**, not scientifically established probabilities or confirmed diagnoses.

The interface should also display explanations and relevant recommendations where available.

---

## 10. Development and Integration Guidelines

To maintain consistency across the frontend:

1. Keep HTML structure separate from CSS and JavaScript.
2. Use shared CSS files for common components.
3. Use the central `api.js` module for backend communication.
4. Keep JavaScript modules focused on their assigned responsibilities.
5. Use consistent naming conventions for HTML IDs, CSS classes, and JavaScript selectors.
6. Validate user input before submitting requests.
7. Display meaningful success and error messages.
8. Make every page responsive.
9. Coordinate API endpoint names and JSON formats with the backend developer.
10. Do not store sensitive authentication information in frontend code.

---

## 11. Current Implementation Status

The frontend is under development.

The HTML page structure, styling, and JavaScript modules are intended to form the complete frontend architecture. Some pages and backend-dependent operations may still require implementation and integration.

The following items must be verified before considering the frontend complete:

- [ ] All planned HTML pages have been created.
- [ ] All CSS files are connected to the appropriate pages.
- [ ] All JavaScript modules are loaded in the correct order.
- [ ] Navigation links work correctly.
- [ ] Forms have appropriate validation.
- [ ] Responsive layouts work on different screen sizes.
- [ ] Frontend API requests match the implemented Java endpoints.
- [ ] Authentication and authorization work through the backend.
- [ ] Data is stored and retrieved through MySQL.
- [ ] Diagnosis results are supplied by the rule engine.

---

## 12. Important Notes

- The frontend does not independently perform the agricultural diagnosis.
- Diagnostic evaluation belongs to the Java backend rule engine.
- MySQL is responsible for persistent data storage.
- Demo data must not be confused with verified agricultural knowledge.
- Agricultural recommendations should be reviewed by qualified agricultural specialists before production use.
- External Google Fonts imports require an internet connection unless font files are bundled locally.

---

## 13. Project Information

**Project:** Agricultural Problem Analysis and Advisory System (APAAS)

**Academic Context:** Internet Programming I, integrating concepts and deliverables from System Analysis and Modeling.

**Frontend Technologies:** HTML5, CSS3, JavaScript

**Backend Technology:** Java

**Database:** MySQL Server 8.0

**Architecture:** Frontend – Backend – Database

**Diagnostic Approach:** Predefined agricultural rules and matching logic

---

**APAAS — Supporting structured agricultural observation, problem analysis, and informed decision-making.**
