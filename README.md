# SQL Final Project

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Relational%20DB-orange?style=for-the-badge&logo=databricks&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)
![Level](https://img.shields.io/badge/Level-Final%20Project-blueviolet?style=for-the-badge)
![License](https://img.shields.io/badge/License-Academic-lightgrey?style=for-the-badge)

> *"Data is the new oil — and SQL is how you refine it."*

Every great database starts with a single table. This project is a testament to the power of structured thinking, clean design, and the art of asking the right questions from your data. Built with dedication, curiosity, and a drive to turn raw records into meaningful insights.

---

## 📋 Table of Contents

- [Overview](#overview)
- [Database Schema](#database-schema)
- [Tables](#tables)
- [Relationships](#relationships)
- [Features](#features)
- [Getting Started](#getting-started)
- [Technologies Used](#technologies-used)

---

## Overview

The **University Management System** is a structured relational database engineered to handle the full spectrum of core academic data. This project goes beyond simple table creation — it models real-world university entities, enforces data integrity through foreign key constraints, and unlocks insights through powerful SQL queries.

From managing student enrollments to analyzing instructor salaries and tracking course credits, this database demonstrates how thoughtful schema design and precise querying can transform raw data into actionable knowledge. Whether you're a beginner finding your footing or a developer sharpening your skills, this project is proof that mastering SQL opens doors to every data-driven field in the world.

---

## Database Schema

The database `FinalProject` consists of **5 interrelated tables**:

```
Departments ──< Courses ──< Enrollments >── Students
Departments ──< Instructors
```

---

## Tables

### 🏛️ Departments
Stores the list of academic departments offered by the university.

| Column | Type | Description |
|---|---|---|
| DepartmentID | INT (PK) | Unique department identifier |
| DepartmentName | VARCHAR(50) | Name of the department |

**Departments included:** Computer Science, Mathematics, Physics, Commerce, Biology, Statistics, AI (Data Science)

---

### 🎓 Students
Contains personal and enrollment information for all registered students.

| Column | Type | Description |
|---|---|---|
| StudentID | INT (PK) | Unique student identifier |
| FirstName | VARCHAR(50) | Student's first name |
| LastName | VARCHAR(50) | Student's last name |
| Email | VARCHAR(100) | Unique contact email |
| BirthDate | DATE | Date of birth |
| EnrollmentDate | DATE | Date of university enrollment |

---

### 📚 Courses
Lists all courses available across departments.

| Column | Type | Description |
|---|---|---|
| CourseID | INT (PK) | Unique course identifier |
| CourseName | VARCHAR(100) | Name of the course |
| DepartmentID | INT (FK) | Linked department |
| Credits | INT | Credit hours for the course |

**Sample courses:** Introduction to SQL, Machine Learning, Quantum Physics, Linear Algebra, Genetics, and more.

---

### 👨‍🏫 Instructors
Holds information about the faculty members and their department affiliations.

| Column | Type | Description |
|---|---|---|
| InstructorID | INT (PK) | Unique instructor identifier |
| FirstName | VARCHAR(50) | Instructor's first name |
| LastName | VARCHAR(50) | Instructor's last name |
| Email | VARCHAR(100) | Contact email |
| DepartmentID | INT (FK) | Department the instructor belongs to |
| Salary | DECIMAL(10,2) | Monthly salary |

---

### 📝 Enrollments
Junction table linking students to their enrolled courses.

| Column | Type | Description |
|---|---|---|
| EnrollmentID | INT (PK) | Unique enrollment record |
| StudentID | INT (FK) | Linked student |
| CourseID | INT (FK) | Linked course |
| EnrollmentDate | DATE | Date of course enrollment |

---

## Relationships

| Relationship | Type |
|---|---|
| Departments → Courses | One-to-Many |
| Departments → Instructors | One-to-Many |
| Students → Enrollments | One-to-Many |
| Courses → Enrollments | One-to-Many |

---

## Features

The project demonstrates a comprehensive range of SQL capabilities:

- ✅ **CRUD Operations** — Create, Read, Update, and Delete across all tables
- ✅ **Filtering & Sorting** — Date-based filters, department-based filters with `LIMIT`
- ✅ **Aggregate Functions** — `COUNT`, `AVG`, `MAX`, `SUM` with `GROUP BY` and `HAVING`
- ✅ **Joins** — `INNER JOIN` and `LEFT JOIN` across multiple tables
- ✅ **Subqueries** — Nested queries for advanced filtering
- ✅ **String Functions** — `CONCAT` for full name formatting
- ✅ **Date Functions** — `YEAR()`, `DATE_SUB()`, `CURDATE()` for date extraction and comparison
- ✅ **Window Functions** — Running totals using `SUM() OVER()`
- ✅ **Conditional Logic** — `CASE WHEN` statements for dynamic labeling (Senior/Junior)

---

## Getting Started

### Prerequisites

- MySQL 8.0 or higher
- MySQL Workbench or any compatible SQL client

### Setup Instructions

1. Clone or download the project repository.
2. Open your SQL client and connect to your MySQL server.
3. Run the `SQL_Final_Project.sql` file:

```bash
mysql -u your_username -p < SQL_Final_Project.sql
```

Or execute it directly in MySQL Workbench by opening the file and clicking **Run**.

4. The script will automatically:
   - Create the `FinalProject` database
   - Create all 5 tables with proper constraints
   - Insert sample data
   - Execute CRUD operations and analytical queries

---

## Technologies Used

| Technology | Purpose |
|---|---|
| MySQL 8.0+ | Relational database engine |
| SQL | Data definition, manipulation, and querying |
| MySQL Workbench | GUI for database design and query execution |

---

## 📁 Project Structure

```
SQL_Final_Project/
│
└── SQL_Final_Project.sql    # Main SQL script (DDL + DML + Queries)
```

---


> 💡 **Note:** Some DELETE operations in the script remove records that have foreign key dependencies. Ensure referential integrity constraints are handled before running deletions in a production environment.

---

## ✍️ Author

<div align="center">

### RENSEE GAJIPARA

![Author](https://img.shields.io/badge/Author-Rensee%20Gajipara-blue?style=for-the-badge&logo=person&logoColor=white)

*"The journey of a thousand queries begins with a single CREATE TABLE."*

*Crafted with passion, precision, and a deep love for data.*
*Every line of SQL in this project represents a step forward — toward clarity, toward mastery, toward a future built on data.*

---

*© 2026 Rensee Gajipara — SQL Final Project*

</div>
