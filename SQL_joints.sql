-- ==============================================
--   SQL JOINTS
-- ==============================================

-- ==================================================
--  USE CASE OF JOIN
-- ==================================================

-- ==>whenever we need to display combined data of more than one table in that case we can join

-- ==> it is used to marge data of two table 

-- =======================================
-- TYPES OF JOIN :-
-- =======================================

-- 1. Left join 

-- ==> In this case left table data in can't be null

-- 2. Right join

-- ==> In this case right table data can be null

-- 3. Inner Join

-- ==> In this case out put be only matched data according to the given condition

-- ==> In this case we can't show null data 

-- 4. Outer Join

-- ==> If no matching record is found in either table, NULL values are returned for the missing side.

-- ==> FULL OUTER JOIN returns all records from both tables.

-- IMPORTANT POINTS

-- JOIN combines data from multiple tables.

-- A common column is generally used to connect two tables.

-- ON keyword is used to specify the joining condition.

-- JOIN helps to retrieve related information from different tables.

-- =======================================
--  EXAMPLES
-- =======================================

-- =====================================================
-- Example 1 :- EMPLOYEE AND EMPLOYEE_SALARY TABLE
-- JOIN COMMANDS
-- =====================================================


-- STEP 1 :- DISPLAY EMPLOYEE TABLE

SELECT * FROM employee;


-- STEP 2 :- CREATE EMPLOYEE_SALARY TABLE

CREATE TABLE employee_salary (
    employee_id INT,
    salary INT,
    city VARCHAR(50)
);


-- STEP 3 :- INSERT DATA INTO EMPLOYEE_SALARY TABLE

INSERT INTO employee_salary (employee_id, salary, city)
VALUES
(1, 25000, 'Bhopal'),
(3, 30000, 'Indore'),
(4, 35000, 'Jabalpur'),
(5, 40000, 'Delhi'),
(6, 45000, 'Mumbai'),
(7, 50000, 'Pune'),
(20, 55000, 'Nagpur');


-- STEP 4 :- DISPLAY EMPLOYEE_SALARY TABLE

SELECT * FROM employee_salary;


-- STEP 5 :- LEFT JOIN

SELECT
    employee.employee_id,
    employee.employee_name,
    employee.department,
    employee_salary.salary,
    employee_salary.city
FROM employee
LEFT JOIN employee_salary
ON employee.employee_id = employee_salary.employee_id;


-- STEP 6 :- RIGHT JOIN

SELECT
    employee.employee_id,
    employee.employee_name,
    employee.department,
    employee_salary.salary,
    employee_salary.city
FROM employee
RIGHT JOIN employee_salary
ON employee.employee_id = employee_salary.employee_id;


-- STEP 7 :- INNER JOIN

SELECT
    employee.employee_id,
    employee.employee_name,
    employee.department,
    employee_salary.salary,
    employee_salary.city
FROM employee
INNER JOIN employee_salary
ON employee.employee_id = employee_salary.employee_id;

-- ________________________________________________________________________________________________________

-- =====================================================
-- Example 2 :- STUDENT AND STUDENT_MARKS TABLE
-- JOIN COMMANDS
-- =====================================================


-- STEP 1 :- DISPLAY STUDENT TABLE

SELECT * FROM student;


-- STEP 2 :- CREATE STUDENT_MARKS TABLE

CREATE TABLE student_marks (
    student_id INT,
    marks INT,
    subject VARCHAR(50)
);


-- STEP 3 :- INSERT DATA INTO STUDENT_MARKS TABLE

INSERT INTO student_marks (student_id, marks, subject)
VALUES
(1, 85, 'English'),
(3, 90, 'Maths'),
(4, 75, 'Science'),
(5, 88, 'Hindi'),
(6, 95, 'Computer'),
(7, 80, 'English'),
(20, 70, 'Maths');


-- STEP 4 :- DISPLAY STUDENT_MARKS TABLE

SELECT * FROM student_marks;


-- STEP 5 :- LEFT JOIN

SELECT
    student.student_id,
    student.student_name,
    student.city,
    student_marks.marks,
    student_marks.subject
FROM student
LEFT JOIN student_marks
ON student.student_id = student_marks.student_id;


-- STEP 6 :- RIGHT JOIN

SELECT
    student.student_id,
    student.student_name,
    student.city,
    student_marks.marks,
    student_marks.subject
FROM student
RIGHT JOIN student_marks
ON student.student_id = student_marks.student_id;


-- STEP 7 :- INNER JOIN

SELECT
    student.student_id,
    student.student_name,
    student.city,
    student_marks.marks,
    student_marks.subject
FROM student
INNER JOIN student_marks
ON student.student_id = student_marks.student_id;

-- _________________________________________________________________________________________________________


-- =====================================================
-- Example 3 :- CUSTOMER AND CUSTOMER_ORDER TABLE
-- JOIN COMMANDS
-- =====================================================


-- STEP 1 :- DISPLAY CUSTOMER TABLE

SELECT * FROM customer;


-- STEP 2 :- CREATE CUSTOMER_ORDER TABLE

CREATE TABLE customer_order (
    customer_id INT,
    order_id INT,
    product_name VARCHAR(50),
    amount INT
);


-- STEP 3 :- INSERT DATA INTO CUSTOMER_ORDER TABLE

INSERT INTO customer_order (customer_id, order_id, product_name, amount)
VALUES
(1, 101, 'Laptop', 45000),
(3, 102, 'Mobile', 25000),
(4, 103, 'Keyboard', 1500),
(5, 104, 'Mouse', 800),
(6, 105, 'Monitor', 12000),
(7, 106, 'Printer', 15000),
(20, 107, 'Headphones', 2000);


-- STEP 4 :- DISPLAY CUSTOMER_ORDER TABLE

SELECT * FROM customer_order;


-- STEP 5 :- LEFT JOIN

SELECT
    customer.customer_id,
    customer.customer_name,
    customer.city,
    customer_order.order_id,
    customer_order.product_name,
    customer_order.amount
FROM customer
LEFT JOIN customer_order
ON customer.customer_id = customer_order.customer_id;


-- STEP 6 :- RIGHT JOIN

SELECT
    customer.customer_id,
    customer.customer_name,
    customer.city,
    customer_order.order_id,
    customer_order.product_name,
    customer_order.amount
FROM customer
RIGHT JOIN customer_order
ON customer.customer_id = customer_order.customer_id;


-- STEP 7 :- INNER JOIN

SELECT
    customer.customer_id,
    customer.customer_name,
    customer.city,
    customer_order.order_id,
    customer_order.product_name,
    customer_order.amount
FROM customer
INNER JOIN customer_order
ON customer.customer_id = customer_order.customer_id;

--______________________________________________________________________________________________________


-- =====================================================
-- Example 4 :- TEACHER AND TEACHER_SALARY TABLE
-- JOIN COMMANDS
-- =====================================================


-- STEP 1 :- DISPLAY TEACHER TABLE

SELECT * FROM teacher;


-- STEP 2 :- CREATE TEACHER_SALARY TABLE

CREATE TABLE teacher_salary (
    teacher_id INT,
    salary INT,
    subject VARCHAR(50)
);


-- STEP 3 :- INSERT DATA INTO TEACHER_SALARY TABLE

INSERT INTO teacher_salary (teacher_id, salary, subject)
VALUES
(1, 25000, 'English'),
(3, 30000, 'Maths'),
(4, 35000, 'Science'),
(5, 40000, 'Computer'),
(6, 45000, 'Hindi'),
(7, 50000, 'Physics'),
(20, 55000, 'Chemistry');


-- STEP 4 :- DISPLAY TEACHER_SALARY TABLE

SELECT * FROM teacher_salary;


-- STEP 5 :- LEFT JOIN

SELECT
    teacher.teacher_id,
    teacher.teacher_name,
    teacher.department,
    teacher_salary.salary,
    teacher_salary.subject
FROM teacher
LEFT JOIN teacher_salary
ON teacher.teacher_id = teacher_salary.teacher_id;


-- STEP 6 :- RIGHT JOIN

SELECT
    teacher.teacher_id,
    teacher.teacher_name,
    teacher.department,
    teacher_salary.salary,
    teacher_salary.subject
FROM teacher
RIGHT JOIN teacher_salary
ON teacher.teacher_id = teacher_salary.teacher_id;


-- STEP 7 :- INNER JOIN

SELECT
    teacher.teacher_id,
    teacher.teacher_name,
    teacher.department,
    teacher_salary.salary,
    teacher_salary.subject
FROM teacher
INNER JOIN teacher_salary
ON teacher.teacher_id = teacher_salary.teacher_id;

-- _________________________________________________________________________________________________________

-- =====================================================
-- Example 5 :- LOAN AND LOAN_CUSTOMER TABLE
-- JOIN COMMANDS
-- =====================================================

CREATE TABLE loan(
    loan_id INT,
    loan_type VARCHAR(50),
    loan_status VARCHAR(50)
);

SELECT * FROM loan;

INSERT INTO loan(loan_id, loan_type, loan_status)
VALUES
(1, 'Home Loan', 'Approved'),
(2, 'Car Loan', 'Pending'),
(3, 'Personal Loan', 'Approved'),
(4, 'Education Loan', 'Rejected'),
(5, 'Business Loan', 'Pending');

SELECT * FROM loan;

CREATE TABLE loan_customer(
    loan_id INT,
    customer_name VARCHAR(50),
    loan_amount INT
);

SELECT * FROM loan_customer;

INSERT INTO loan_customer(loan_id, customer_name, loan_amount)
VALUES
(1, 'Rahul Sharma', 50000),
(2, 'Priya Verma', 75000),
(3, 'Amit Patel', 100000),
(5, 'Neha Singh', 25000),
(6, 'Rohit Kumar', 150000);

SELECT * FROM loan_customer;

-- LEFT JOIN (ALL RECORDS FROM LEFT TABLE)

SELECT
    loan.loan_id,
    loan.loan_type,
    loan.loan_status,
    loan_customer.customer_name,
    loan_customer.loan_amount
FROM loan
LEFT JOIN loan_customer
ON loan.loan_id = loan_customer.loan_id;

-- RIGHT JOIN (ALL RECORDS FROM RIGHT TABLE)

SELECT
    loan.loan_id,
    loan.loan_type,
    loan.loan_status,
    loan_customer.customer_name,
    loan_customer.loan_amount
FROM loan
RIGHT JOIN loan_customer
ON loan.loan_id = loan_customer.loan_id;

-- INNER JOIN (ONLY MATCHED RECORDS)

SELECT
    loan.loan_id,
    loan.loan_type,
    loan.loan_status,
    loan_customer.customer_name,
    loan_customer.loan_amount
FROM loan
INNER JOIN loan_customer
ON loan.loan_id = loan_customer.loan_id;

-- FULL OUTER JOIN (ALL MATCHED AND UNMATCHED RECORDS)

SELECT
    loan.loan_id,
    loan.loan_type,
    loan.loan_status,
    loan_customer.customer_name,
    loan_customer.loan_amount
FROM loan
FULL OUTER JOIN loan_customer
ON loan.loan_id = loan_customer.loan_id;

-- ______________________________________________________________________________________________________

-- =====================================================
-- END OF CUSTOMER AND CUSTOMER_ORDER TABLE
-- =====================================================

-- =====================================================
-- Example 6 :- SUBJECT AND SUBJECT_TEACHER TABLE
-- JOIN COMMANDS
-- =====================================================

CREATE TABLE subject(
    subject_id INT,
    subject_name VARCHAR(50),
    subject_code INT
);

SELECT * FROM subject;

INSERT INTO subject(subject_id, subject_name, subject_code)
VALUES
(1, 'Python', 101),
(2, 'Java', 102),
(3, 'SQL', 103),
(4, 'C Programming', 104),
(5, 'Web Development', 105);

SELECT * FROM subject;

CREATE TABLE subject_teacher(
    subject_id INT,
    teacher_name VARCHAR(50),
    subject_fee INT
);

SELECT * FROM subject_teacher;

INSERT INTO subject_teacher(subject_id, teacher_name, subject_fee)
VALUES
(1, 'Amit Sharma', 5000),
(2, 'Priya Verma', 4500),
(3, 'Rahul Patel', 3000),
(5, 'Neha Singh', 6000),
(6, 'Rohit Kumar', 3500);

SELECT * FROM subject_teacher;


-- LEFT JOIN (ALL RECORDS FROM LEFT TABLE)

SELECT
    subject.subject_id,
    subject.subject_name,
    subject.subject_code,
    subject_teacher.teacher_name,
    subject_teacher.subject_fee
FROM subject
LEFT JOIN subject_teacher
ON subject.subject_id = subject_teacher.subject_id;


-- RIGHT JOIN (ALL RECORDS FROM RIGHT TABLE)

SELECT
    subject.subject_id,
    subject.subject_name,
    subject.subject_code,
    subject_teacher.teacher_name,
    subject_teacher.subject_fee
FROM subject
RIGHT JOIN subject_teacher
ON subject.subject_id = subject_teacher.subject_id;


-- INNER JOIN (ONLY MATCHED RECORDS)

SELECT
    subject.subject_id,
    subject.subject_name,
    subject.subject_code,
    subject_teacher.teacher_name,
    subject_teacher.subject_fee
FROM subject
INNER JOIN subject_teacher
ON subject.subject_id = subject_teacher.subject_id;


-- FULL OUTER JOIN (ALL MATCHED AND UNMATCHED RECORDS)

SELECT
    subject.subject_id,
    subject.subject_name,
    subject.subject_code,
    subject_teacher.teacher_name,
    subject_teacher.subject_fee
FROM subject
FULL OUTER JOIN subject_teacher
ON subject.subject_id = subject_teacher.subject_id;


-- ______________________________________________________________________________________________________

-- =====================================================
-- Example 7 :- SHOP AND SHOP_EMPLOYEE TABLE
-- JOIN COMMANDS
-- =====================================================


-- STEP 1 :- CREATE SHOP TABLE

CREATE TABLE shop(
    shop_id INT,
    shop_name VARCHAR(50),
    shop_type VARCHAR(50)
);

SELECT * FROM shop;


-- STEP 2 :- INSERT DATA INTO SHOP TABLE

INSERT INTO shop(shop_id, shop_name, shop_type)
VALUES
(1, 'Fashion Store', 'Clothing'),
(2, 'Fresh Mart', 'Grocery'),
(3, 'Mobile World', 'Electronics'),
(4, 'Book House', 'Books'),
(5, 'Royal Footwear', 'Footwear');

SELECT * FROM shop;


-- STEP 3 :- CREATE SHOP_EMPLOYEE TABLE

CREATE TABLE shop_employee(
    shop_id INT,
    employee_name VARCHAR(50),
    employee_salary INT
);

SELECT * FROM shop_employee;


-- STEP 4 :- INSERT DATA INTO SHOP_EMPLOYEE TABLE

INSERT INTO shop_employee(shop_id, employee_name, employee_salary)
VALUES
(1, 'Rahul Sharma', 25000),
(2, 'Amit Verma', 20000),
(3, 'Neha Singh', 30000),
(5, 'Priya Patel', 22000),
(6, 'Rohit Kumar', 18000);

SELECT * FROM shop_employee;


-- STEP 5 :- LEFT JOIN (ALL RECORDS FROM LEFT TABLE)

SELECT
    shop.shop_id,
    shop.shop_name,
    shop.shop_type,
    shop_employee.employee_name,
    shop_employee.employee_salary
FROM shop
LEFT JOIN shop_employee
ON shop.shop_id = shop_employee.shop_id;


-- STEP 6 :- RIGHT JOIN (ALL RECORDS FROM RIGHT TABLE)

SELECT
    shop.shop_id,
    shop.shop_name,
    shop.shop_type,
    shop_employee.employee_name,
    shop_employee.employee_salary
FROM shop
RIGHT JOIN shop_employee
ON shop.shop_id = shop_employee.shop_id;


-- STEP 7 :- INNER JOIN (ONLY MATCHED RECORDS)

SELECT
    shop.shop_id,
    shop.shop_name,
    shop.shop_type,
    shop_employee.employee_name,
    shop_employee.employee_salary
FROM shop
INNER JOIN shop_employee
ON shop.shop_id = shop_employee.shop_id;


-- STEP 8 :- FULL OUTER JOIN (ALL MATCHED AND UNMATCHED RECORDS)

SELECT
    shop.shop_id,
    shop.shop_name,
    shop.shop_type,
    shop_employee.employee_name,
    shop_employee.employee_salary
FROM shop
FULL OUTER JOIN shop_employee
ON shop.shop_id = shop_employee.shop_id;


-- ______________________________________________________________________________________________________


-- =====================================================
-- Example 8 :- HOSPITAL AND HOSPITAL_DOCTOR TABLE
-- JOIN COMMANDS
-- =====================================================


-- STEP 1 :- CREATE HOSPITAL TABLE

CREATE TABLE hospital(
    hospital_id INT,
    hospital_name VARCHAR(50),
    hospital_city VARCHAR(50)
);

SELECT * FROM hospital;


-- STEP 2 :- INSERT DATA INTO HOSPITAL TABLE

INSERT INTO hospital(hospital_id, hospital_name, hospital_city)
VALUES
(1, 'City Hospital', 'Gwalior'),
(2, 'Life Care Hospital', 'Delhi'),
(3, 'Sunrise Hospital', 'Mumbai'),
(4, 'Apex Hospital', 'Bhopal'),
(5, 'Medicare Hospital', 'Jaipur');

SELECT * FROM hospital;


-- STEP 3 :- CREATE HOSPITAL_DOCTOR TABLE

CREATE TABLE hospital_doctor(
    hospital_id INT,
    doctor_name VARCHAR(50),
    doctor_salary INT
);

SELECT * FROM hospital_doctor;


-- STEP 4 :- INSERT DATA INTO HOSPITAL_DOCTOR TABLE

INSERT INTO hospital_doctor(hospital_id, doctor_name, doctor_salary)
VALUES
(1, 'Dr. Amit Sharma', 80000),
(2, 'Dr. Priya Verma', 75000),
(3, 'Dr. Rahul Patel', 90000),
(5, 'Dr. Neha Singh', 85000),
(6, 'Dr. Rohit Kumar', 70000);

SELECT * FROM hospital_doctor;


-- STEP 5 :- LEFT JOIN (ALL RECORDS FROM LEFT TABLE)

SELECT
    hospital.hospital_id,
    hospital.hospital_name,
    hospital.hospital_city,
    hospital_doctor.doctor_name,
    hospital_doctor.doctor_salary
FROM hospital
LEFT JOIN hospital_doctor
ON hospital.hospital_id = hospital_doctor.hospital_id;


-- STEP 6 :- RIGHT JOIN (ALL RECORDS FROM RIGHT TABLE)

SELECT
    hospital.hospital_id,
    hospital.hospital_name,
    hospital.hospital_city,
    hospital_doctor.doctor_name,
    hospital_doctor.doctor_salary
FROM hospital
RIGHT JOIN hospital_doctor
ON hospital.hospital_id = hospital_doctor.hospital_id;


-- STEP 7 :- INNER JOIN (ONLY MATCHED RECORDS)

SELECT
    hospital.hospital_id,
    hospital.hospital_name,
    hospital.hospital_city,
    hospital_doctor.doctor_name,
    hospital_doctor.doctor_salary
FROM hospital
INNER JOIN hospital_doctor
ON hospital.hospital_id = hospital_doctor.hospital_id;


-- STEP 8 :- FULL OUTER JOIN (ALL MATCHED AND UNMATCHED RECORDS)

SELECT
    hospital.hospital_id,
    hospital.hospital_name,
    hospital.hospital_city,
    hospital_doctor.doctor_name,
    hospital_doctor.doctor_salary
FROM hospital
FULL OUTER JOIN hospital_doctor
ON hospital.hospital_id = hospital_doctor.hospital_id;

--________________________________________________________________________________________________

-- =====================================================
-- Example 9 :- MANAGER_TABLE AND  DEPARTMENT_TABLE
-- JOIN COMMANDS
-- =====================================================


-- STEP 1 :- CREATE MANAGER TABLE

CREATE TABLE Manager_Table(
    Manager_Id INT,
    Manager_Name VARCHAR(50),
    Department_Id INT
);


-- STEP 2 :- DISPLAY MANAGER TABLE

SELECT * FROM Manager_Table;


-- STEP 3 :- INSERT VALUES INTO MANAGER TABLE

INSERT INTO Manager_Table(Manager_Id, Manager_Name, Department_Id)
VALUES
(1, 'Rahul', 101),
(2, 'Priya', 102),
(3, 'Amit', 103),
(4, 'Neha', 104),
(5, 'Vikas', 105);


-- STEP 4 :- DISPLAY MANAGER RECORDS

SELECT * FROM Manager_Table;


-- STEP 5 :- CREATE DEPARTMENT TABLE

CREATE TABLE Department_Table(
    Department_Id INT,
    Department_Name VARCHAR(50)
);


-- STEP 6 :- DISPLAY DEPARTMENT TABLE

SELECT * FROM Department_Table;


-- STEP 7 :- INSERT VALUES INTO DEPARTMENT TABLE

INSERT INTO Department_Table(Department_Id, Department_Name)
VALUES
(101, 'HR'),
(102, 'IT'),
(103, 'Finance'),
(104, 'Marketing'),
(105, 'Sales');


-- STEP 8 :- DISPLAY DEPARTMENT RECORDS

SELECT * FROM Department_Table;


-- =====================================================
-- STEP 9 :- LEFT JOIN
-- Returns all records from Left Table
-- =====================================================

SELECT
    Manager_Table.Manager_Id,
    Manager_Table.Manager_Name,
    Manager_Table.Department_Id,
    Department_Table.Department_Id,
    Department_Table.Department_Name
FROM Manager_Table
LEFT JOIN Department_Table
ON Manager_Table.Department_Id = Department_Table.Department_Id;


-- =====================================================
-- STEP 10 :- RIGHT JOIN
-- Returns all records from Right Table
-- =====================================================

SELECT
    Manager_Table.Manager_Id,
    Manager_Table.Manager_Name,
    Manager_Table.Department_Id,
    Department_Table.Department_Id,
    Department_Table.Department_Name
FROM Manager_Table
RIGHT JOIN Department_Table
ON Manager_Table.Department_Id = Department_Table.Department_Id;


-- =====================================================
-- STEP 11 :- INNER JOIN
-- Returns Matching Records From Both Tables
-- =====================================================

SELECT
    Manager_Table.Manager_Id,
    Manager_Table.Manager_Name,
    Manager_Table.Department_Id,
    Department_Table.Department_Id,
    Department_Table.Department_Name
FROM Manager_Table
INNER JOIN Department_Table
ON Manager_Table.Department_Id = Department_Table.Department_Id;


-- =====================================================
-- STEP 12 :- FULL OUTER JOIN
-- Returns All Records From Both Tables
-- =====================================================

SELECT
    Manager_Table.Manager_Id,
    Manager_Table.Manager_Name,
    Manager_Table.Department_Id,
    Department_Table.Department_Id,
    Department_Table.Department_Name
FROM Manager_Table
FULL OUTER JOIN Department_Table
ON Manager_Table.Department_Id = Department_Table.Department_Id;


-- =====================================================
-- END OF MANAGER AND DEPARTMENT JOIN EXAMPLE
-- =====================================================

-- _______________________________________________________________________________________________________

-- =====================================================
-- Example 10 :- HOSTEL_TABLE AND ROOM_TABLE
-- JOIN COMMANDS
-- =====================================================


-- STEP 1 :- CREATE HOSTEL TABLE

CREATE TABLE Hostel_Table(
    Hostel_Id INT,
    Student_Name VARCHAR(50),
    Room_Id INT
);


-- STEP 2 :- DISPLAY HOSTEL TABLE

SELECT * FROM Hostel_Table;


-- STEP 3 :- INSERT VALUES INTO HOSTEL TABLE

INSERT INTO Hostel_Table(Hostel_Id, Student_Name, Room_Id)
VALUES
(1, 'Rahul', 101),
(2, 'Priya', 102),
(3, 'Amit', 103),
(4, 'Neha', 104),
(5, 'Vikas', 105);


-- STEP 4 :- DISPLAY HOSTEL RECORDS

SELECT * FROM Hostel_Table;


-- STEP 5 :- CREATE ROOM TABLE

CREATE TABLE Room_Table(
    Room_Id INT,
    Room_Type VARCHAR(50),
    Room_Fees INT
);


-- STEP 6 :- DISPLAY ROOM TABLE

SELECT * FROM Room_Table;


-- STEP 7 :- INSERT VALUES INTO ROOM TABLE

INSERT INTO Room_Table(Room_Id, Room_Type, Room_Fees)
VALUES
(101, 'Single Sharing', 8000),
(102, 'Double Sharing', 6000),
(103, 'Triple Sharing', 5000),
(104, 'Single Sharing', 8500),
(105, 'Double Sharing', 6500);


-- STEP 8 :- DISPLAY ROOM RECORDS

SELECT * FROM Room_Table;


-- =====================================================
-- STEP 9 :- LEFT JOIN
-- Returns all records from Left Table
-- =====================================================

SELECT
    Hostel_Table.Hostel_Id,
    Hostel_Table.Student_Name,
    Hostel_Table.Room_Id,
    Room_Table.Room_Id,
    Room_Table.Room_Type,
    Room_Table.Room_Fees
FROM Hostel_Table
LEFT JOIN Room_Table
ON Hostel_Table.Room_Id = Room_Table.Room_Id;


-- =====================================================
-- STEP 10 :- RIGHT JOIN
-- Returns all records from Right Table
-- =====================================================

SELECT
    Hostel_Table.Hostel_Id,
    Hostel_Table.Student_Name,
    Hostel_Table.Room_Id,
    Room_Table.Room_Id,
    Room_Table.Room_Type,
    Room_Table.Room_Fees
FROM Hostel_Table
RIGHT JOIN Room_Table
ON Hostel_Table.Room_Id = Room_Table.Room_Id;


-- =====================================================
-- STEP 11 :- INNER JOIN
-- Returns Matching Records From Both Tables
-- =====================================================

SELECT
    Hostel_Table.Hostel_Id,
    Hostel_Table.Student_Name,
    Hostel_Table.Room_Id,
    Room_Table.Room_Id,
    Room_Table.Room_Type,
    Room_Table.Room_Fees
FROM Hostel_Table
INNER JOIN Room_Table
ON Hostel_Table.Room_Id = Room_Table.Room_Id;


-- =====================================================
-- STEP 12 :- FULL OUTER JOIN
-- Returns All Records From Both Tables
-- =====================================================

SELECT
    Hostel_Table.Hostel_Id,
    Hostel_Table.Student_Name,
    Hostel_Table.Room_Id,
    Room_Table.Room_Id,
    Room_Table.Room_Type,
    Room_Table.Room_Fees
FROM Hostel_Table
FULL OUTER JOIN Room_Table
ON Hostel_Table.Room_Id = Room_Table.Room_Id;


-- =====================================================
-- END OF HOSTEL AND ROOM JOIN EXAMPLE
-- =====================================================

-- ___________________________________________________________________________________________________


-- =====================================================
-- Example 11 :- BOOKS AND ISSUED_BOOKS
-- JOIN COMMANDS
-- =====================================================


-- =====================================================
-- STEP 1 :- CREATE BOOKS TABLE (DDL COMMAND)
-- =====================================================

CREATE TABLE books(
    book_id INT PRIMARY KEY,
    title VARCHAR(50),
    auther VARCHAR(50),
    category VARCHAR(50),
    copies_available INT
);

-- PRIMARY KEY :- book_id
-- book_id uniquely identifies each book.

-- DISPLAY ALL RECORDS

SELECT * FROM books;


-- =====================================================
-- STEP 2 :- INSERT DATA INTO BOOKS TABLE (DML COMMAND)
-- =====================================================

INSERT INTO books(book_id, title, auther, category, copies_available)
VALUES
(101, 'Harry Potter', 'J.K. Rowling', 'Fantasy', 10),
(102, 'The Hobbit', 'J.R.R. Tolkien', 'Adventure', 8),
(103, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 12),
(104, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 15),
(105, 'The Alchemist', 'Paulo Coelho', 'Fiction', 7);

-- DISPLAY ALL RECORDS

SELECT * FROM books;


-- =====================================================
-- STEP 3 :- CREATE ISSUED_BOOKS TABLE (DDL COMMAND)
-- =====================================================

CREATE TABLE issued_books(
    issue_id INT PRIMARY KEY,
    book_id INT,
    student_name VARCHAR(50),
    return_date DATE,
    status VARCHAR(50),

    -- FOREIGN KEY :- book_id
    -- REFERENCES :- books(book_id)

    FOREIGN KEY (book_id)
    REFERENCES books(book_id)
);

-- PRIMARY KEY :- issue_id
-- FOREIGN KEY :- book_id
-- issue_id uniquely identifies each issued book record.
-- book_id connects issued_books with books table.

-- DISPLAY ALL RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 4 :- INSERT DATA INTO ISSUED_BOOKS TABLE
-- (DML COMMAND)
-- =====================================================

INSERT INTO issued_books(issue_id, book_id, student_name, return_date, status)
VALUES
(1, 101, 'Rahul Sharma', '2026-12-05', 'Issued'),
(2, 102, 'Priya Verma', '2026-12-07', 'Issued'),
(3, 103, 'Amit Kumar', '2026-12-10', 'Returned'),
(4, 104, 'Neha Singh', '2026-12-12', 'Issued'),
(5, 105, 'Pooja Patel', '2026-12-15', 'Returned');

-- DISPLAY ALL RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 5 :- LEFT JOIN
-- =====================================================

-- LEFT JOIN :- Returns all records from the left table
-- and matching records from the right table.

SELECT
    books.book_id,
    books.title,
    books.auther,
    books.category,
    books.copies_available,
    issued_books.issue_id,
    issued_books.book_id,
    issued_books.student_name,
    issued_books.return_date,
    issued_books.status
FROM books
LEFT JOIN issued_books
ON books.book_id = issued_books.book_id;


-- =====================================================
-- STEP 6 :- RIGHT JOIN
-- =====================================================

-- RIGHT JOIN :- Returns all records from the right table
-- and matching records from the left table.

SELECT
    books.book_id,
    books.title,
    books.auther,
    books.category,
    books.copies_available,
    issued_books.issue_id,
    issued_books.book_id,
    issued_books.student_name,
    issued_books.return_date,
    issued_books.status
FROM books
RIGHT JOIN issued_books
ON books.book_id = issued_books.book_id;


-- =====================================================
-- STEP 7 :- INNER JOIN
-- =====================================================

-- INNER JOIN :- Returns only matching records
-- from both tables.

SELECT
    books.book_id,
    books.title,
    books.auther,
    books.category,
    books.copies_available,
    issued_books.issue_id,
    issued_books.book_id,
    issued_books.student_name,
    issued_books.return_date,
    issued_books.status
FROM books
INNER JOIN issued_books
ON books.book_id = issued_books.book_id;


-- =====================================================
-- STEP 8 :- FULL OUTER JOIN
-- =====================================================

-- FULL OUTER JOIN :- Returns all records from both tables.
-- Matching records are combined.
-- Non-matching records contain NULL values.

SELECT
    books.book_id,
    books.title,
    books.auther,
    books.category,
    books.copies_available,
    issued_books.issue_id,
    issued_books.book_id,
    issued_books.student_name,
    issued_books.return_date,
    issued_books.status
FROM books
FULL OUTER JOIN issued_books
ON books.book_id = issued_books.book_id;


-- =====================================================
-- END OF LIBRARY MANAGEMENT SYSTEM
-- =====================================================

-- _________________________________________________________________________________________________
