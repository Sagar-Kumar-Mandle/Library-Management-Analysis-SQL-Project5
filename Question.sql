SELECT * FROM branch
SELECT * FROM employee
SELECT * FROM members
SELECT * FROM books
SELECT * FROM issued_status
SELECT * FROM return_status
---------------------------------------------
Q1) Create a New Book Record
   '978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.'
   
Q2) Update an Existing Members Address
	123 Oak St for C103

Q3) Delete a Record from the Issued Status Table
    Objective: Delete the record with issued_id = 'IS121' from the issued_status table.

Q4) Retrieve All Books Issued by a Specific Employee
     Objective: Select all books issued by the employee with emp_id = 'E101'.
	 
Q5) List Members Who Have Issued More Than One Book

Q6) Create Summary Tables**: 
    Used CTAS to generate new tables based on query results - each book and total book_issued

Q7) Retrieve All Books in a Classic Category

Q8) Find Total Rental Income by Category

Q9) List Members Who Registered in the Last 180 Days ['2024-06-01']

Q10) List Employees with Their Branch Managers Name and their branch details 

Q11) Create a Table of Books with Rental Price Above a Certain Threshold [6.30]

Q12) Retrieve the List of Books Not Yet Returned

Q13) Create a query that generates a performance report for each branch, 
     showing the number of books issued, the number of books returned, 
	 and the total revenue generated from book rentals.
	 
Q14) Write a query to find the top 3 employees who have processed the most book issues. 
	 Display the employee name, number of books processed, and their branch.


