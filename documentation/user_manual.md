# APAAS — User Manual
 
| Item | Detail |
|---|---|
| **Project** | Agricultural Problem Analysis and Advisory System |
| **Document** | User Manual |
| **Version** | 1.0 |
| **Audience** | Farmers, Agricultural Experts and Administrators |
 
## Contents
 
1. [Introduction](#1-introduction)
2. [Getting Started](#2-getting-started)
3. [Farms and Fields](#3-farms-and-fields)
4. [Crops and Planting Cycles](#4-crops-and-planting-cycles)
5. [Recording Observations](#5-recording-observations)
6. [Diagnosis and Recommendations](#6-diagnosis-and-recommendations)
7. [Expert Functions](#7-expert-functions)
8. [Administrator Functions](#8-administrator-functions)
9. [Account Security](#9-account-security)
10. [Troubleshooting](#10-troubleshooting)
11. [Limitations](#11-limitations)
12. [Frequently Asked Questions](#12-frequently-asked-questions)
 
---
 
## 1. Introduction
 
APAAS is a web application for recording crop observations, identifying possible problems and obtaining recommendations. It compares what you record with predefined agricultural rules.
 
> **Important:** APAAS gives guidance, not a confirmed diagnosis. It does not replace an agricultural expert or laboratory testing.
 
### 1.1 User Roles
 
| Role | Main tasks | Sections |
|---|---|---|
| Farmer | Manage farms and crops, record observations, view results. | 2 to 6 |
| Agricultural Expert | Maintain agricultural knowledge and diagnostic rules. | 2, 7 |
| Administrator | Manage users, roles and reports. | 2, 8 |
 
---
 
## 2. Getting Started
 
### 2.1 Open the Application
 
Use a modern web browser and go to the address given by your administrator. During local development this may be:
 
```text
http://localhost:5500/public/
```
 
The homepage links to **Home**, **About**, **How It Works**, **Knowledge Center**, **Contact**, **Login** and **Register**.
 
### 2.2 Register
 
1. Select **Register**.
2. Enter your full name, a valid email address and a password.
3. Submit the form.
4. Follow the confirmation message.
 
New accounts are Farmer accounts. An administrator assigns other roles.
 
### 2.3 Log In and Log Out
 
1. Select **Login**.
2. Enter your email address and password.
3. Select **Login**. Your workspace opens.
 
When you finish, log out, especially on a shared computer.
 
### 2.4 Dashboard
 
The dashboard summarizes your farms, fields, crops and observations, and gives quick access to recent activity and main functions.
 
### 2.5 Typical Workflow
 
```text
Add farm → Add field → Record planting → Submit observation → Request diagnosis → Review recommendations
```
 
---
 
## 3. Farms and Fields
 
### 3.1 Add a Farm
 
1. Open **Farms** and choose to add a farm.
2. Enter the farm name, location and size in hectares.
3. Add a description if you wish.
4. Submit the form.
 
### 3.2 Add a Field
 
1. Open the farm.
2. Choose to add a field.
3. Enter the field name and area.
4. Save.
 
### 3.3 View, Edit or Delete
 
- **View:** open **Farms** to see your records.
- **Edit:** select the edit option, change the details and save.
- **Delete:** select the delete option and confirm. A record with related data may not be deletable.
 
---
 
## 4. Crops and Planting Cycles
 
A *planting cycle* is one period of growing a crop in a particular field.
 
1. Open **Crops**.
2. Select the farm and field.
3. Select the crop and, if applicable, its variety.
4. Enter the planting date.
5. Save.
 
To change a record, select it, edit the details and save.
 
---
 
## 5. Recording Observations
 
1. Open **Observations**.
2. Select the planting cycle.
3. Select the symptoms you see.
4. Enter conditions such as soil moisture, humidity and growth condition.
5. Add notes if useful.
6. Review the form and submit.
7. Wait for the confirmation message.
 
Provide at least one symptom or condition.
 
**Example**
 
| Field | Value |
|---|---|
| Crop | Tomato |
| Symptom | Yellow leaves |
| Soil moisture | Very wet |
| Humidity | High |
| Growth condition | Slow |
| Notes | Some leaves are turning yellow. |
 
**Tips for useful results**
 
- Inspect several plants, not only one.
- Record what you actually see, not what you suspect.
- Submit observations soon after inspecting the crop.
 
---
 
## 6. Diagnosis and Recommendations
 
### 6.1 Request a Diagnosis
 
1. Open **Diagnosis**.
2. Select a saved observation.
3. Request the diagnosis.
4. Review the ranked results.
 
### 6.2 Read the Results
 
| Possible Problem | Rule-Match Score |
|---|---:|
| Excessive watering | 85% |
| Nutrient deficiency | 60% |
| Fungal problem | 40% |
 
*Values are illustrative.*
 
A higher score means your observation matches more of the rule's weighted conditions. An 85% score does **not** mean an 85% chance that the crop has the problem. Read the explanation to see which conditions matched.
 
If no problem matches, check your entries and consult an agricultural expert.
 
### 6.3 View Recommendations
 
1. Open **Recommendations**.
2. Select the diagnosis or problem.
3. Read the advice and any cautions.
 
Compare the advice with actual field conditions. Consult a qualified specialist before costly or risky action, such as applying chemicals.
 
---
 
## 7. Expert Functions
 
*Requires the Expert role.*
 
### 7.1 Manage Knowledge
 
Maintain problems, problem categories, symptoms, recommendations and crop-related information.
 
### 7.2 Manage Diagnostic Rules
 
1. Review reliable agricultural knowledge.
2. Select the crop and problem.
3. Define the conditions and their weights.
4. Test how the rule matches sample observations.
5. Activate the rule. Deactivate it if it is outdated or wrong.
 
### 7.3 Manage Knowledge Sources
 
Record the references that support each problem and rule.
 
---
 
## 8. Administrator Functions
 
*Requires the Administrator role.*
 
- View, update and deactivate user accounts.
- Assign roles.
- Review system reports and activity.
- Review contact messages.
- Configure system settings.
 
---
 
## 9. Account Security
 
- Use a strong password that you do not use elsewhere.
- Do not share your account.
- Log out on shared computers.
- Do not access records you are not authorized to see.
- Report suspicious activity to the administrator.
 
---
 
## 10. Troubleshooting
 
| Problem | What to do |
|---|---|
| Application does not open | Check the address and that the servers are running. |
| Cannot log in | Check your email and password, then try again. |
| Cannot register | Complete all required fields with a valid, unused email. |
| Farm information is missing | Refresh the page and confirm you are using the correct account. |
| Cannot submit an observation | Correct the fields marked as invalid. |
| Diagnosis fails | Confirm the observation was saved, then retry. |
| No results appear | There may be no active rule matching your crop and observation. |
| No recommendations | None may be recorded yet for that problem. |
 
If a problem continues, contact the administrator. State what you were doing and the message shown.
 
---
 
## 11. Limitations
 
- Results depend on the accuracy of your observations and the quality of the rules.
- Only problems covered by the rules can be identified.
- APAAS does not use artificial intelligence or machine learning.
- A match score is not a confirmed diagnosis.
 
---
 
## 12. Frequently Asked Questions
 
**Does APAAS identify every crop disease?**
No. It only compares observations with problems covered by its rules.
 
**Does APAAS use artificial intelligence?**
No. It uses predefined rule matching.
 
**Can I manage more than one farm?**
Yes, subject to your permissions.
 
**Can I view previous observations?**
Yes. Open **Observations** to see your history.
 
**Who maintains the diagnostic rules?**
Authorized agricultural experts.
 