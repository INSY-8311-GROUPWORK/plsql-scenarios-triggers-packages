# PL/SQL Scenarios: Triggers & Packages

This repository contains two comprehensive PL/SQL implementations for Adventist University of Central Africa (AUCA) - INSY 8311 course. The project demonstrates real-world database security enforcement and HR management system automation.

## 📋 Table of Contents
- [Project Structure](#project-structure)
- [Question 1: AUCA System Access Policy](#question-1-auca-system-access-policy)
- [Question 2: HR Employee Management System Package](#question-2-hr-employee-management-system-package)
- [Prerequisites](#prerequisites)
- [Setup & Execution](#setup--execution)
- [Academic Notes](#academic-notes)

---

## 📁 Project Structure
```text
plsql-scenarios-triggers-packages/
├── question1/
│   ├── script/
│   │   ├── 01_create_audit_log_table.sql
│   │   ├── 02_create_logging_procedure.sql
│   │   ├── 03_create_enforcement_trigger.sql
│   │   ├── 04_test_cases.sql
│   │   └── 05_validation_queries.sql
│   └── screenshot/
│       ├── test1.png
│       ├── test2.png
│       └── test3.png
|       |__ test4.png
├── question2/
│   ├── script/
│   │   ├── 01_setup_tables.sql
│   │   ├── 02_package_specification.sql
│   │   ├── 03_package_body.sql
│   │   ├── 04_sample_data.sql
│   │   ├── 05_test_function_calls.sql
│   │   ├── 06_test_procedure_execution.sql
│   │   └── 07_audit_verification.sql
│   └── screenshot/
│       ├── net-salary-calculation.png
│       ├── salary-update-audit.png
│       └── security-context-demo.png
└── README.md

```
---

## 🔐 Question 1: AUCA System Access Policy

**Scenario**: Implement a Sabbath-aware access control system that prevents database modifications during religious observance hours.

### Business Rules
1. **Sabbath Restriction**: No access on Saturday (Sabbath) and Sunday  
2. **Working Hours**: Access allowed Monday-Friday, 8:00 AM - 5:00 PM only  
3. **Audit Requirement**: All violations must be blocked **and** logged  

### Implementation Architecture

**Trigger 1 (`trg_student_records_access`)** - Enforcement Layer  
- `BEFORE INSERT OR UPDATE OR DELETE` trigger on protected tables  
- Real-time validation using `SYSDATE` day/hour extraction  
- `RAISE_APPLICATION_ERROR` for immediate blocking  

**Trigger 2 (`log_access_violation`)** - Audit Layer  
- Autonomous transaction procedure (`PRAGMA AUTONOMOUS_TRANSACTION`)  
- Persists violation attempts regardless of main transaction rollback  
- Captures: username, timestamp, action type, table, row ID, error message  

### SQL Scripts

- **[01_create_audit_log_table.sql](./question1/script/01_create_audit_log_table.sql)** — Creates `access_violation_log` table  
- **[02_create_logging_procedure.sql](./question1/script/02_create_logging_procedure.sql)** — Implements autonomous transaction logging mechanism  
- **[03_create_enforcement_trigger.sql](./question1/script/03_create_enforcement_trigger.sql)** — Main BEFORE trigger enforcing Sabbath/working hours  
- **[04_test_cases.sql](./question1/script/04_test_cases.sql)** — Test scripts for weekend block, after-hours block, and valid operation  
- **[05_validation_queries.sql](./question1/script/05_validation_queries.sql)** — Query to verify audit trail entries  

### Screenshots
- **Test 1: Weekend Block Attempt**  
  ![Weekend Block](./question1/screenshots/test1.png)  
  **Expected:**ORA-20001: Access denied on Sabbath  

- **Test 2: Audit Log Verification**  
  ![Audit Log](./question1/screenshots/auditTrail.png)  
  Shows violation attempts persisted in `access_violation_log`  

- **Test 3: Valid Operation (Weekday 10 AM)**  
  ![Valid Operation](./question1/screenshots/test3.png)  
  **Expected:** 1 row created/updated successfully  

 - **Test 4: Attempt UPDATE Outside Working Hours (e.g., 7 AM or 6 PM)**  
 ![Outside Working Hours](./question1/screenshots/test2.png)  
 **Expected:** ORA-20002: Access denied. System access is allowed only Monday-Friday, 8:00 AM - 5:00 PM

---

## 💼 Question 2: HR Employee Management System Package

**Scenario**: Develop a secure PL/SQL package for employee salary management with RSSB tax calculations.

### Features Delivered
1️⃣ **Functions**  
- `calculate_rssb_contribution` — Returns 3% RSSB pension contribution  
- `calculate_net_salary` — Returns salary after RSSB deduction  

2️⃣ **Dynamic Procedure**  
- `update_employee_salary` — Uses `EXECUTE IMMEDIATE` for salary updates  
- Implements bind variables for SQL injection prevention  

3️⃣ **Security Context Demonstration**  
- `AUTHID DEFINER` — Package runs with HR_ADMIN privileges  
- `USER` — Returns package owner schema (DEFINER)  
- `SYS_CONTEXT('USERENV', 'CURRENT_USER')` — Returns actual session user (INVOKER)  

### SQL Scripts

- **[01_setup_tables.sql](./question2/script/01_setup_tables.sql)** — Creates employees and `hr_audit_log` tables + sequence  
- **[02_package_specification.sql](./question2/script/02_package_specification.sql)** — Package header with AUTHID DEFINER clause  
- **[03_package_body.sql](./question2/script/03_package_body.sql)** — Implementation with autonomous transaction logging  
- **[04_sample_data.sql](./question2/script/04_sample_data.sql)** — Inserts 3 sample employees with salary data  
- **[05_test_function_calls.sql](./question2/script/05_test_function_calls.sql)** — Demonstrates RSSB calculation and net salary queries  
- **[06_test_procedure_execution.sql](./question2/script/06_test_procedure_execution.sql)** — Executes dynamic salary update procedure  
- **[07_audit_verification.sql](./question2/script/07_audit_verification.sql)** — Queries `hr_audit_log` showing security context separation  

### Screenshots
- **Net Salary Calculation**  
  ![Net Salary](./question2/screenshots/net-salary-calculation.png)  

- **Procedure Execution & Audit**  
  ![Salary Update Audit](./question2/screenshots/net-salary-calculation.png)  

- **Security Context Demonstration**  
  ![Security Context](./question2/screenshots/security-context-demo.png)  

---

## ⚙️ Prerequisites
- Oracle Database: 11g Release 2 or higher  
- Privileges Required:  
  ```sql
  CREATE SESSION
  CREATE TABLE
  CREATE SEQUENCE
  CREATE PROCEDURE
  CREATE TRIGGER
NLS Settings: Ensure NLS_DATE_LANGUAGE=ENGLISH for day name validation

# 🚀 Setup & Execution

## 🔧 Quick Start (Run in order)

### **Question 1 – Access Policy**
```bash
sqlplus username/password@database @question1/script/01_create_audit_log_table.sql
sqlplus username/password@database @question1/script/02_create_logging_procedure.sql
sqlplus username/password@database @question1/script/03_create_enforcement_trigger.sql


# Question 2 - HR Package
sqlplus username/password@database @question2/script/01_setup_tables.sql
sqlplus username/password@database @question2/script/02_package_specification.sql
sqlplus username/password@database @question2/script/03_package_body.sql
sqlplus username/password@database @question2/script/04_sample_data.sql
sqlplus username/password@database @question2/script/05_test_function_calls.sql
sqlplus username/password@database @question2/script/06_test_procedure_execution.sql
sqlplus username/password@database @question2/script/07_audit_verification.sql

```
## 🎓 Key Learning Outcomes

- ✅ Database security enforcement using **DDL triggers**
- ✅ Use of **autonomous transactions** for audit persistence
- ✅ Understanding the Oracle **AUTHID security model** (DEFINER vs INVOKER)
- ✅ Safe **Dynamic SQL** implementation with bind variables
- ✅ Real-world **RSSB (Rwanda Social Security Board)** salary calculation logic

---

## 🗂️ Version Control Notes

- **Oracle 11g Compatible:** All code tested on **11gR2** environment  
- **Production Ready:** Includes  
  - Exception handling  
  - Autonomous logging  
  - SQL injection prevention  
  ## 👥 Individual Contributions (Required for INSY 8311)

Each member’s contribution is documented below:

### 👨‍💻 Turikumana Jean Claude (ID: 26986)
- Implemented audit logging procedure (`02_create_logging_procedure.sql`)
- Helped design system access restriction logic
- Performed testing for after-hours restrictions
- Added README sections related to triggers

### 👨‍💻 Mugenga Divin (ID: 27163)
- Created project folder structure and organized scripts
- Wrote major parts of the README documentation
- Implemented enforcement trigger (`03_create_enforcement_trigger.sql`)
- Ran and validated all test cases for both Question 1 & 2

### 👨‍💻 Ishimwe Eric (ID: 27744)
- Developed HR package specification and body
- Wrote dynamic SQL salary update procedure
- Added screenshots for HR calculations
- Contributed to RSSB calculation functions

### 👨‍💻 Habanabashaka Philimin (ID: 27487)
- Created test scripts for both questions
- Performed audit verification queries
- Prepared SQL setup files (`01_setup_tables.sql`)
- Assisted with validation and documentation formatting






