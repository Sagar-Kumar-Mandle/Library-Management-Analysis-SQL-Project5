# Library System Management - SQL

## 📌Table of Contents
- [Overview](#overview)
- [Objective](#objective)
- [Project Structure](#project-structure)
- [SQL Database](#sql-database)
    - [Database Schema](#database-schema)
    - [ERD Diagram](#erd-diagram)
    - [Data Analysis](#data-analysis)
- [Conclusion](#conclusion)
- [Tools & Technologies](#tools--technologies)
- [How to Run This Project](#how-to-run-this-project)
- [Next Steps](#next-steps)
- [Author & Contact](#author--contact)

---

## Overview
<p align="justify">
This project focuses on analyzing a Spotify dataset that contains information about tracks, albums, and artists. The goal is not only to gain hands-on experience with SQL but also to uncover interesting patterns and insights from the dataset, such as popular artists and track features. This project allows me to connect what I am learning about databases to a real-world dataset, making the practice more engaging.
</p>

---

## Objective
1. Database Setup: Designed and populated a relational database with tables for branches, employees, members, books, issued status, and return status.
2. CRUD Operations: Implemented Create, Read, Update, and Delete functionalities for efficient data management.
3. CTAS (Create Table As Select): Used CTAS to generate new tables dynamically from query results.
4. Advanced SQL Queries: Developed complex queries to analyze data, retrieve insights, and support decision-making.

--- 

## Project Structure
```
Library-Management-Analysis-SQL-Project5/
│
├── 1) CSV File /           #CSV Data
│      ├── branch.csv
│      ├── employees.csv
│      ├── members.csv
│      ├── books.csv
│      ├── issued_status.csv
│      └── return_status.csv
│
├── 2) Datasets /           #Database
│       ├── 1) Database.sql
│       └── 2) Table.sql   
│   
├── libary_erd.png
├── Questions.sql           
├── README.md
├── Library_Data_SQL_Analysis.sql
│

```

---

## SQL Database

### Database Schema
- Database Creation

```sql
CREATE DATABASE libary_management_system;
```

- Table Creation

```sql
-- 1) Branch Table
DROP TABLE IF EXISTS branch;

CREATE TABLE IF NOT EXISTS branch(
	branch_id 			VARCHAR(8) 	PRIMARY KEY,
	manager_id 			VARCHAR(8),
	branch_address 		TEXT,
	contact_no 			VARCHAR(16)	
);

COPY branch(branch_id,manager_id,branch_address,contact_no)
FROM 'D:\VCE\Sagar BCC\1) GIT HUB\2) SQL\1) Data Analysis Portifolio\5) Library Management System\1) CSV Files\branch.csv'
DELIMITER','
HEADER CSV

SELECT * FROM branch;

-- 2) Employee Table
DROP TABLE IF EXISTS employee;

CREATE TABLE IF NOT EXISTS employee(
	emp_id 			VARCHAR(8) PRIMARY KEY, 
	emp_name 		TEXT,
	position 		VARCHAR(16),
	salary 			NUMERIC,
	branch_id 		VARCHAR(8),

	FOREIGN KEY (branch_id) REFERENCES branch(branch_id) 
);


COPY employee(emp_id,emp_name,position,salary,branch_id)
FROM 'D:\VCE\Sagar BCC\1) GIT HUB\2) SQL\1) Data Analysis Portifolio\5) Library Management System\1) CSV Files\employees.csv'
DELIMITER','
HEADER CSV

SELECT * FROM employee;

-- 3) Member Table
DROP TABLE IF EXISTS members;

CREATE TABLE IF NOT EXISTS members(
	member_id 			VARCHAR(8) PRIMARY KEY,
	member_name 		TEXT,
	member_address  	TEXT,
	reg_date 			DATE
);


COPY members(member_id,member_name,member_address,reg_date)
FROM 'D:\VCE\Sagar BCC\1) GIT HUB\2) SQL\1) Data Analysis Portifolio\5) Library Management System\1) CSV Files\members.csv'
DELIMITER','
HEADER CSV

SELECT * FROM members;

-- 4) Book Table
DROP TABLE IF EXISTS books;

CREATE TABLE IF NOT EXISTS books(
	isbn 				VARCHAR(32) PRIMARY KEY,
	book_title 			TEXT,
	category 			VARCHAR(16),
	rental_price 		NUMERIC,
	status 				VARCHAR(4),
    author 				TEXT,
    publisher 			TEXT
);


COPY books(isbn,book_title,category,rental_price,status,author,publisher)
FROM 'D:\VCE\Sagar BCC\1) GIT HUB\2) SQL\1) Data Analysis Portifolio\5) Library Management System\1) CSV Files\books.csv'
DELIMITER','
HEADER CSV

SELECT * FROM books;

-- 5) Issued Status Table
DROP TABLE IF EXISTS issued_status;

CREATE TABLE IF NOT EXISTS issued_status(
	issued_id 				VARCHAR(8) PRIMARY KEY,
	issued_member_id 		VARCHAR(8),
	issued_book_name 		TEXT,
	issued_date 			DATE,
	issued_book_isbn 		VARCHAR(32),
    issued_emp_id 			VARCHAR(8),

	FOREIGN KEY (issued_member_id) REFERENCES members(member_id),
	FOREIGN KEY (issued_book_isbn) REFERENCES books(isbn),
	FOREIGN KEY (issued_emp_id)    REFERENCES employee(emp_id)	
);


COPY issued_status(issued_id,issued_member_id,issued_book_name,issued_date,issued_book_isbn,issued_emp_id)
FROM 'D:\VCE\Sagar BCC\1) GIT HUB\2) SQL\1) Data Analysis Portifolio\5) Library Management System\1) CSV Files\issued_status.csv'
DELIMITER','
HEADER CSV

SELECT * FROM issued_status;

-- 6) Return Status Table
DROP TABLE IF EXISTS return_status;

CREATE TABLE IF NOT EXISTS return_status(
	return_id 				VARCHAR(8) PRIMARY KEY,
	issued_id 				VARCHAR(8),
	return_book_name 		TEXT,
	return_date 			DATE,
	return_book_isbn 		VARCHAR(32)
);


COPY return_status(return_id,issued_id,return_book_name,return_date,return_book_isbn)
FROM 'D:\VCE\Sagar BCC\1) GIT HUB\2) SQL\1) Data Analysis Portifolio\5) Library Management System\1) CSV Files\return_status.csv'
DELIMITER','
HEADER CSV

SELECT * FROM return_status;

```


### ERD Diagram

![ERD Diagram](libary_erd.png)

---

### Data Analysis

1. **Create a New Book Record**
- '978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.'

```sql
INSERT INTO books(isbn,book_title,category,rental_price,status,author,publisher)
VALUES
('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');
```

2. **Update an Existing Members Address**
- 123 Oak St for C103

```sql
UPDATE members
SET member_address='123 Oak St'
WHERE member_id='C103';

SELECT * FROM members
ORDER BY member_id ASC;
```

3. **Delete the record with issued_id = 'IS121' from the issued_status table.**

```sql
DELETE FROM issued_status
WHERE issued_id = 'IS121';

SELECT * FROM issued_status;
```

4. **Select all books issued by the employee with emp_id = 'E101'.**

```sql
SELECT 
	* 
FROM issued_status
WHERE issued_emp_id IN('E101');
```

5. **List Members Who Have Issued More Than One Book**

```sql
SELECT
	issued_member_id,
	COUNT(issued_member_id)
FROM issued_status
GROUP BY 1
HAVING COUNT(issued_member_id) > 1;
```

6. **Used CTAS to generate new tables based on query results**
- Each book and total book_issued

```sql
CREATE TABLE book_issued_count AS
(
SELECT 
	b.isbn,
	b.book_title,
	COUNT(i.issued_id) AS issue_count
FROM books b JOIN issued_status i ON b.isbn=i.issued_book_isbn 
GROUP BY 1,2
ORDER BY 3 DESC, 1 ASC
);

SELECT * FROM book_issued_count;
```

7. **Retrieve All Books in a Classic Category**

```sql
SELECT 
	* 
FROM books
WHERE category IN ('Classic');
```

8. **Find Total Rental Income by Category**

```sql
SELECT 
	b.category,
	COUNT(i.issued_id) AS issue_count,
	SUM(b.rental_price) AS rental_price	
FROM books b JOIN issued_status i ON b.isbn=i.issued_book_isbn 
GROUP BY 1
ORDER BY 2 DESC;
```

9. **List Members Who Registered in the Last 180 Days ['2024-06-01']**

```sql
SELECT
	* 
FROM members
WHERE reg_date >= '2024-06-01'::DATE - INTERVAL '180 DAYS'
```

10. **List Employees with Their Branch Managers Name and their branch details**

```sql
WITH manager AS
(
SELECT
	bch.*,
    e.emp_name AS manager_name
FROM branch bch JOIN employee e ON bch.manager_id=e.emp_id
)
SELECT
	m.branch_id,
	m.manager_id,
	m.manager_name,
	m.branch_address,
	m.contact_no,
	e.emp_id,
	e.emp_name,
	e.position
FROM manager m JOIN employee e ON m.branch_id=e.branch_id
WHERE position NOT IN ('Manager');
```

11. **Create a Table of Books with Rental Price Above a Certain Threshold [6.30]**

```sql
CREATE TABLE expensive_books AS
(
SELECT 
	*
FROM books
WHERE rental_price > 6.30
);

SELECT  * FROM expensive_books;
```

12. **Retrieve the List of Books Not Yet Returned**

```sql
SELECT 
	r.return_id,
	i.issued_id,
	i.issued_book_name,
	i.issued_date,
	r.return_date
FROM issued_status i LEFT JOIN return_status r ON r.issued_id=i.issued_id
WHERE r.return_id IS NULL;
```

13. **Create a query that generates a performance report for each branch**
-  showing the number of books issued
-  the number of books returned
-  the total revenue generated from book rentals.

```sql
SELECT
	e.branch_id,
	COUNT(i.issued_id)  AS issued_counts,
	SUM(b.rental_price) AS total_revenue,
	COUNT(r.return_id)  AS return_counts
FROM issued_status i LEFT JOIN employee e 		ON i.issued_emp_id=e.emp_id
					 LEFT JOIN books b    		ON i.issued_book_isbn=b.isbn
					 LEFT JOIN return_status r  ON i.issued_id=r.issued_id
GROUP BY 1;
```

14. **Write a query to find the top 3 employees who have processed the most book issues.**
- Display the employee name, number of books processed, and their branch.

```sql
SELECT
	e.emp_id,
	e.emp_name,
	e.branch_id,
	COUNT(i.issued_id)  AS issued_counts,
	SUM(b.rental_price) AS total_revenue
FROM issued_status i LEFT JOIN employee e ON i.issued_emp_id=e.emp_id
					 LEFT JOIN books b    ON i.issued_book_isbn=b.isbn

GROUP BY 1,2,3
ORDER BY total_revenue DESC
LIMIT 3;
```

---

## Conclusion

<p align="justify">
This project showcases the application of SQL in building and managing a Library Management System. It covers database design and setup, data manipulation through CRUD operations, and advanced querying techniques, establishing a strong foundation in database management and analytical skills.
</p>

---

## Tools & Technologies

- Database: Local Database
- SQL Queries: DDL, DML, Aggregations, and Window Functions.
- Tools 
    - DBMS: PostGres SQL
    - SQL Editor: pgAdmin4

---

## How to run this project

- Install a Postgres SQL.
- Create a Database Schema and tables using the relational structure.
- Insert CSV data into the Database.
- Use SQL queries to solve the provided tasks.

---

## Next Steps
- Visualize the Results: Import your query outputs into tools like Tableau or Power BI to build interactive dashboards.
- Grow the Dataset: Add more sample records to the database.

---

## Author & Contact

**Sagar Kumar Mandle**   
📧 Email: sagarmandle11135@gmail.com 

🔗 [LinkedIn](https://www.linkedin.com/in/sagar-kumar-mandle-7086ba366/)

