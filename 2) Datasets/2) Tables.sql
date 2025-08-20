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
-----------------------------------------------------------------------------
SELECT * FROM branch;
SELECT * FROM employee;
SELECT * FROM members;
SELECT * FROM books;
SELECT * FROM issued_status;
SELECT * FROM return_status;
