# Student Database (MySQL / MariaDB)

A relational database for managing students, courses, and enrollments.

## Tables
- **students**: student details (name, email, age, city)
- **courses**: course list with credits
- **enrollments**: links students to courses, with marks (foreign keys to both tables)

## What this project covers
- Creating a database and tables with primary and foreign keys
- Inserting sample data
- Queries: SELECT, WHERE, ORDER BY, UPDATE, DELETE
- JOINs across three tables
- GROUP BY with AVG and COUNT

## How to run
1. Open phpMyAdmin or MySQL Workbench
2. Import `student_db.sql` (it creates the database, tables and sample data)
3. Run the queries from `queries.sql`

## Screenshots
![Tables overview](screenshots/tables_overview.png)

## Tools used
MariaDB, phpMyAdmin (XAMPP)

## Note
All data in this project is fake sample data.
