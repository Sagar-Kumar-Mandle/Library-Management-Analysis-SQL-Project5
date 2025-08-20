SELECT * FROM branch;
SELECT * FROM employee;
SELECT * FROM members;
SELECT * FROM books;
SELECT * FROM issued_status;
SELECT * FROM return_status;
-----------------------------------------------------------------------------

-- 1.Create a New Book Record
     '978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.'

INSERT INTO books(isbn,book_title,category,rental_price,status,author,publisher)
VALUES
('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');

SELECT * FROM books;

-- 2.Update an Existing Members Address
     123 Oak St for C103

UPDATE members
SET member_address='123 Oak St'
WHERE member_id='C103';

SELECT * FROM members
ORDER BY member_id ASC;

-- 3.Delete a Record from the Issued Status Table
     Objective: Delete the record with issued_id = 'IS121' from the issued_status table.

DELETE FROM issued_status
WHERE issued_id = 'IS121';

SELECT * FROM issued_status;

-- 4.Retrieve All Books Issued by a Specific Employee
     Objective: Select all books issued by the employee with emp_id = 'E101'.

SELECT 
	* 
FROM issued_status
WHERE issued_emp_id IN('E101');

-- 5.List Members Who Have Issued More Than One Book

SELECT
	issued_member_id,
	COUNT(issued_member_id)
FROM issued_status
GROUP BY 1
HAVING COUNT(issued_member_id) > 1;

-- 6.Create Summary Tables: 
    Used CTAS to generate new tables based on query results - each book and total book_issued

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

-- 7.Retrieve All Books in a Classic Category

SELECT 
	* 
FROM books
WHERE category IN ('Classic');

-- 8.Find Total Rental Income by Category

SELECT 
	b.category,
	COUNT(i.issued_id) AS issue_count,
	SUM(b.rental_price) AS rental_price	
FROM books b JOIN issued_status i ON b.isbn=i.issued_book_isbn 
GROUP BY 1
ORDER BY 2 DESC;

-- 9.List Members Who Registered in the Last 180 Days ['2024-06-01']

SELECT
	* 
FROM members
WHERE reg_date >= '2024-06-01'::DATE - INTERVAL '180 DAYS'

-- 10.List Employees with Their Branch Managers Name and their branch details 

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

-- 11.Create a Table of Books with Rental Price Above a Certain Threshold [6.30]

CREATE TABLE expensive_books AS
(
SELECT 
	*
FROM books
WHERE rental_price > 6.30
);

SELECT  * FROM expensive_books;


-- 12.Retrieve the List of Books Not Yet Returned

SELECT 
	r.return_id,
	i.issued_id,
	i.issued_book_name,
	i.issued_date,
	r.return_date
FROM issued_status i LEFT JOIN return_status r ON r.issued_id=i.issued_id
WHERE r.return_id IS NULL;

-- 13.Create a query that generates a performance report for each branch, 
      showing the number of books issued, the number of books returned, 
	  and the total revenue generated from book rentals.

SELECT
	e.branch_id,
	COUNT(i.issued_id)  AS issued_counts,
	SUM(b.rental_price) AS total_revenue,
	COUNT(r.return_id)  AS return_counts
FROM issued_status i LEFT JOIN employee e 		ON i.issued_emp_id=e.emp_id
					 LEFT JOIN books b    		ON i.issued_book_isbn=b.isbn
					 LEFT JOIN return_status r  ON i.issued_id=r.issued_id
GROUP BY 1;

-- 14.Write a query to find the top 3 employees who have processed the most book issues. 
	  Display the employee name, number of books processed, and their branch.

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




