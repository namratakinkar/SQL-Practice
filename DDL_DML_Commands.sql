
-- =====================================================
-- SQL PRACTICE
-- DDL AND DML COMMANDS
-- =====================================================

-- =========================================================================
-- DML :- (DATA MANIPULATION LANGUAGE)
-- DML COMMANDS MANIPULATE ROW DATA OF ANY TABLE.
-- DML CPMMANDS :- UPDATE, INSERT, SELECT, DELETE
-- =========================================================================

-- =========================================================================
-- DDL :- (DATA DEFINATION LANGUAGE)
-- DDL COMMANDS MANIPULATE COLUMN DATA OF ANY TABLE.
-- DDL COMMANDS :- CREATE, ALTER, DROP, TRUNCATE, RENAME
-- =========================================================================


-- Example 1 :- WORKER TABLE


-- STEP 1 :- CREATE TABLE (DDL)

CREATE TABLE worker (
    worker_id INT,
    name VARCHAR(50),
    department VARCHAR(50)
);


-- STEP 2 :- INSERT DATA (DML)

INSERT INTO worker (worker_id, name, department)
VALUES
(1, 'Rahul', 'HR'),
(3, 'Amit', 'Sales'),
(4, 'Neha', 'Finance'),
(5, 'Rohit', 'Marketing');


-- STEP 3 :- DISPLAY DATA (DQL)

SELECT * FROM worker;


-- STEP 4 :- UPDATE DATA (DML)

UPDATE worker
SET department = 'IT'
WHERE name = 'Neha';

SELECT * FROM worker;


-- STEP 5 :- DELETE DATA (DML)

DELETE FROM worker
WHERE name = 'Neha';

SELECT * FROM worker;


-- STEP 6 :- ADD COLUMN (DDL)

ALTER TABLE worker
ADD COLUMN city VARCHAR(50);


-- STEP 7 :- UPDATE CITY (DML)

UPDATE worker
SET city = 'Pune'
WHERE name = 'Rahul';

SELECT * FROM worker;


-- STEP 8 :- RENAME COLUMN (DDL)

ALTER TABLE worker
RENAME COLUMN city TO worker_city;


-- STEP 9 :- RENAME TABLE (DDL)

ALTER TABLE worker
RENAME TO worker_details;


-- STEP 10 :- ALTER COLUMN TYPE (DDL)

ALTER TABLE worker_details
ALTER COLUMN name TYPE VARCHAR(100);


-- STEP 11 :- DROP COLUMN (DDL)

ALTER TABLE worker_details
DROP COLUMN worker_city;


-- STEP 12 :- TRUNCATE TABLE (DDL)

TRUNCATE TABLE worker_details;


-- STEP 13 :- CHECK TABLE (DQL)

SELECT * FROM worker_details;


-- STEP 14 :- DROP TABLE (DDL)

DROP TABLE worker_details;


-- ___________________________________________________________________________________________



-- =====================================================
-- Example 2 :- EMPLOYEE TABLE
-- DDL, DML AND DQL COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL)

CREATE TABLE employee(
    employee_id INT,
    employee_name VARCHAR(50),
    city VARCHAR(50)
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL)

SELECT * FROM employee;


-- STEP 3 :- INSERT DATA (DML)

INSERT INTO employee(employee_id, employee_name, city)
VALUES
(1, 'Riya', 'Bhopal'),
(2, 'Priya', 'Indore'),
(3, 'Pari', 'Pune'),
(4, 'Sakshi', 'Mumbai'),
(5, 'Sonam', 'Delhi');


-- STEP 4 :- DISPLAY INSERTED DATA (DQL)

SELECT * FROM employee;


-- STEP 5 :- UPDATE DATA (DML)

UPDATE employee
SET city = 'Pune'
WHERE employee_id = 1;


-- STEP 6 :- DISPLAY UPDATED DATA (DQL)

SELECT * FROM employee;


-- STEP 7 :- DELETE DATA (DML)

DELETE FROM employee
WHERE employee_id = 3;


-- STEP 8 :- DISPLAY FINAL DATA (DQL)

SELECT * FROM employee;


-- STEP 9 :- ADD COLUMN (DDL)

ALTER TABLE employee
ADD COLUMN salary INT;


-- STEP 10 :- DISPLAY TABLE WITH NEW COLUMN (DQL)

SELECT * FROM employee;


-- STEP 11 :- UPDATE SALARY (DML)

UPDATE employee
SET salary = 200000
WHERE employee_id = 4;


-- STEP 12 :- DISPLAY UPDATED SALARY (DQL)

SELECT * FROM employee;


-- STEP 13 :- RENAME COLUMN (DDL)

ALTER TABLE employee
RENAME COLUMN salary TO employee_salary;


-- STEP 14 :- DISPLAY RENAMED COLUMN (DQL)

SELECT * FROM employee;


-- STEP 15 :- ALTER COLUMN DATATYPE (DDL)

ALTER TABLE employee
ALTER COLUMN employee_name TYPE VARCHAR(100);


-- STEP 16 :- DISPLAY UPDATED TABLE (DQL)

SELECT * FROM employee;


-- STEP 17 :- DROP COLUMN (DDL)

ALTER TABLE employee
DROP COLUMN employee_salary;


-- STEP 18 :- DISPLAY TABLE (DQL)

SELECT * FROM employee;


-- STEP 19 :- RENAME TABLE (DDL)

ALTER TABLE employee
RENAME TO employee_details;


-- STEP 20 :- DISPLAY RENAMED TABLE (DQL)

SELECT * FROM employee_details;


-- STEP 21 :- TRUNCATE TABLE (DDL)

TRUNCATE TABLE employee_details;


-- STEP 22 :- DISPLAY EMPTY TABLE (DQL)

SELECT * FROM employee_details;


-- STEP 23 :- DROP TABLE (DDL)

DROP TABLE employee_details;

-- ________________________________________________________________________________________________


-- =====================================================
-- Example 3 :- STUDENT TABLE
-- DDL, DML AND DQL COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL)

CREATE TABLE student(
    student_id INT,
    student_name VARCHAR(50),
    course VARCHAR(50)
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL)

SELECT * FROM student;


-- STEP 3 :- INSERT DATA (DML)

INSERT INTO student(student_id, student_name, course)
VALUES
(1, 'Anjali', 'Python'),
(2, 'Rahul', 'Java'),
(3, 'Neha', 'SQL'),
(4, 'Amit', 'Python'),
(5, 'Priya', 'Web Development');


-- STEP 4 :- DISPLAY INSERTED DATA (DQL)

SELECT * FROM student;


-- STEP 5 :- UPDATE DATA (DML)

UPDATE student
SET course = 'Data Science'
WHERE student_id = 3;


-- STEP 6 :- DISPLAY UPDATED DATA (DQL)

SELECT * FROM student;


-- STEP 7 :- DELETE DATA (DML)

DELETE FROM student
WHERE student_id = 5;


-- STEP 8 :- DISPLAY FINAL DATA (DQL)

SELECT * FROM student;


-- STEP 9 :- ADD COLUMN (DDL)

ALTER TABLE student
ADD COLUMN marks INT;


-- STEP 10 :- DISPLAY TABLE WITH NEW COLUMN (DQL)

SELECT * FROM student;


-- STEP 11 :- UPDATE MARKS (DML)

UPDATE student
SET marks = 85
WHERE student_id = 1;


-- STEP 12 :- DISPLAY UPDATED MARKS (DQL)

SELECT * FROM student;


-- STEP 13 :- RENAME COLUMN (DDL)

ALTER TABLE student
RENAME COLUMN course TO student_course;


-- STEP 14 :- DISPLAY RENAMED COLUMN (DQL)

SELECT * FROM student;


-- STEP 15 :- ALTER COLUMN DATATYPE (DDL)

ALTER TABLE student
ALTER COLUMN student_name TYPE VARCHAR(100);


-- STEP 16 :- DISPLAY UPDATED TABLE (DQL)

SELECT * FROM student;


-- STEP 17 :- DROP COLUMN (DDL)

ALTER TABLE student
DROP COLUMN marks;


-- STEP 18 :- DISPLAY TABLE (DQL)

SELECT * FROM student;


-- STEP 19 :- RENAME TABLE (DDL)

ALTER TABLE student
RENAME TO student_details;


-- STEP 20 :- DISPLAY RENAMED TABLE (DQL)

SELECT * FROM student_details;


-- STEP 21 :- TRUNCATE TABLE (DDL)

TRUNCATE TABLE student_details;


-- STEP 22 :- DISPLAY EMPTY TABLE (DQL)

SELECT * FROM student_details;


-- STEP 23 :- DROP TABLE (DDL)

DROP TABLE student_details;

-- __________________________________________________________________________________________________



-- =====================================================
-- Example 4 :- SCHOOL TABLE
-- DDL, DML AND DQL COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL)

CREATE TABLE school(
    school_id INT,
    school_name VARCHAR(50),
    city VARCHAR(50)
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL)

SELECT * FROM school;


-- STEP 3 :- INSERT DATA (DML)

INSERT INTO school(school_id, school_name, city)
VALUES
(1, 'Sunrise School', 'Bhopal'),
(2, 'Bright Future School', 'Indore'),
(3, 'Green Valley School', 'Pune'),
(4, 'Royal Public School', 'Mumbai'),
(5, 'City Star School', 'Delhi');


-- STEP 4 :- DISPLAY INSERTED DATA (DQL)

SELECT * FROM school;


-- STEP 5 :- UPDATE DATA (DML)

UPDATE school
SET city = 'Bhopal'
WHERE school_id = 3;


-- STEP 6 :- DISPLAY UPDATED DATA (DQL)

SELECT * FROM school;


-- STEP 7 :- DELETE DATA (DML)

DELETE FROM school
WHERE school_id = 3;


-- STEP 8 :- DISPLAY REMAINING DATA (DQL)

SELECT * FROM school;


-- STEP 9 :- ADD COLUMN (DDL)

ALTER TABLE school
ADD COLUMN total_students INT;


-- STEP 10 :- DISPLAY TABLE WITH NEW COLUMN (DQL)

SELECT * FROM school;


-- STEP 11 :- UPDATE STUDENT COUNT (DML)

UPDATE school
SET total_students = 150
WHERE school_id = 4;


-- STEP 12 :- DISPLAY UPDATED STUDENT COUNT (DQL)

SELECT * FROM school;


-- STEP 13 :- RENAME COLUMN (DDL)

ALTER TABLE school
RENAME COLUMN city TO school_city;


-- STEP 14 :- DISPLAY RENAMED COLUMN (DQL)

SELECT * FROM school;


-- STEP 15 :- ALTER COLUMN TYPE (DDL)

ALTER TABLE school
ALTER COLUMN school_name TYPE VARCHAR(100);


-- STEP 16 :- DISPLAY UPDATED TABLE (DQL)

SELECT * FROM school;


-- STEP 17 :- DROP COLUMN (DDL)

ALTER TABLE school
DROP COLUMN school_city;


-- STEP 18 :- DISPLAY TABLE (DQL)

SELECT * FROM school;


-- STEP 19 :- RENAME TABLE (DDL)

ALTER TABLE school
RENAME TO school_details;


-- STEP 20 :- DISPLAY RENAMED TABLE (DQL)

SELECT * FROM school_details;


-- STEP 21 :- TRUNCATE TABLE (DDL)

TRUNCATE TABLE school_details;


-- STEP 22 :- DISPLAY EMPTY TABLE (DQL)

SELECT * FROM school_details;


-- STEP 23 :- DROP TABLE (DDL)

DROP TABLE school_details;

-- _________________________________________________________________________________________________


-- =====================================================
-- Example 5 :- BANK TABLE
-- DDL, DML AND DQL COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL)

CREATE TABLE bank(
    account_id INT,
    customer_name VARCHAR(50),
    bank_name VARCHAR(50)
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL)

SELECT * FROM bank;


-- STEP 3 :- INSERT DATA (DML)

INSERT INTO bank(account_id, customer_name, bank_name)
VALUES
(1, 'Radhika', 'BOB'),
(2, 'Neharika', 'SBI'),
(3, 'Sakshi', 'HDFC'),
(4, 'Siya', 'ICICI');


-- STEP 4 :- DISPLAY INSERTED DATA (DQL)

SELECT * FROM bank;


-- STEP 5 :- UPDATE DATA (DML)

UPDATE bank
SET bank_name = 'BOB'
WHERE account_id = 3;


-- STEP 6 :- DISPLAY UPDATED DATA (DQL)

SELECT * FROM bank;


-- STEP 7 :- DELETE DATA (DML)

DELETE FROM bank
WHERE account_id = 3;


-- STEP 8 :- DISPLAY REMAINING DATA (DQL)

SELECT * FROM bank;


-- STEP 9 :- ADD COLUMN (DDL)

ALTER TABLE bank
ADD COLUMN branch VARCHAR(100);


-- STEP 10 :- DISPLAY TABLE WITH NEW COLUMN (DQL)

SELECT * FROM bank;


-- STEP 11 :- RENAME COLUMN (DDL)

ALTER TABLE bank
RENAME COLUMN bank_name TO bank;


-- STEP 12 :- DISPLAY RENAMED COLUMN (DQL)

SELECT * FROM bank;


-- STEP 13 :- ALTER COLUMN TYPE (DDL)

ALTER TABLE bank
ALTER COLUMN customer_name TYPE VARCHAR(100);


-- STEP 14 :- DISPLAY UPDATED TABLE (DQL)

SELECT * FROM bank;


-- STEP 15 :- DROP COLUMN (DDL)

ALTER TABLE bank
DROP COLUMN branch;


-- STEP 16 :- DISPLAY TABLE (DQL)

SELECT * FROM bank;


-- STEP 17 :- RENAME TABLE (DDL)

ALTER TABLE bank
RENAME TO bank_details;


-- STEP 18 :- DISPLAY RENAMED TABLE (DQL)

SELECT * FROM bank_details;


-- STEP 19 :- TRUNCATE TABLE (DDL)

TRUNCATE TABLE bank_details;


-- STEP 20 :- DISPLAY EMPTY TABLE (DQL)

SELECT * FROM bank_details;


-- STEP 21 :- DROP TABLE (DDL)

DROP TABLE bank_details;

-- _____________________________________________________________________________________________________



-- =====================================================
-- Example 6 :- PRODUCT TABLE
-- DDL, DML AND DQL COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL)

CREATE TABLE product(
    product_id INT,
    product_name VARCHAR(50),
    category VARCHAR(50)
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL)

SELECT * FROM product;


-- STEP 3 :- INSERT DATA (DML)

INSERT INTO product(product_id, product_name, category)
VALUES
(1, 'Laptop', 'Electronics'),
(2, 'Mobile', 'Electronics'),
(3, 'Chair', 'Furniture'),
(4, 'Table', 'Furniture'),
(5, 'Shoes', 'Fashion');


-- STEP 4 :- DISPLAY INSERTED DATA (DQL)

SELECT * FROM product;


-- STEP 5 :- UPDATE DATA (DML)

UPDATE product
SET category = 'Technology'
WHERE product_id = 1;


-- STEP 6 :- DISPLAY UPDATED DATA (DQL)

SELECT * FROM product;


-- STEP 7 :- DELETE DATA (DML)

DELETE FROM product
WHERE product_id = 3;


-- STEP 8 :- DISPLAY REMAINING DATA (DQL)

SELECT * FROM product;


-- STEP 9 :- ADD COLUMN (DDL)

ALTER TABLE product
ADD COLUMN price INT;


-- STEP 10 :- DISPLAY TABLE WITH NEW COLUMN (DQL)

SELECT * FROM product;


-- STEP 11 :- UPDATE PRODUCT PRICE (DML)

UPDATE product
SET price = 25000
WHERE product_id = 1;


-- STEP 12 :- DISPLAY UPDATED PRODUCT PRICE (DQL)

SELECT * FROM product;


-- STEP 13 :- RENAME COLUMN (DDL)

ALTER TABLE product
RENAME COLUMN category TO product_category;


-- STEP 14 :- DISPLAY RENAMED COLUMN (DQL)

SELECT * FROM product;


-- STEP 15 :- ALTER COLUMN TYPE (DDL)

ALTER TABLE product
ALTER COLUMN product_name TYPE VARCHAR(100);


-- STEP 16 :- DISPLAY UPDATED TABLE (DQL)

SELECT * FROM product;


-- STEP 17 :- DROP COLUMN (DDL)

ALTER TABLE product
DROP COLUMN price;


-- STEP 18 :- DISPLAY TABLE (DQL)

SELECT * FROM product;


-- STEP 19 :- RENAME TABLE (DDL)

ALTER TABLE product
RENAME TO product_details;


-- STEP 20 :- DISPLAY RENAMED TABLE (DQL)

SELECT * FROM product_details;


-- STEP 21 :- TRUNCATE TABLE (DDL)

TRUNCATE TABLE product_details;


-- STEP 22 :- DISPLAY EMPTY TABLE (DQL)

SELECT * FROM product_details;


-- STEP 23 :- DROP TABLE (DDL)

DROP TABLE product_details;

-- ____________________________________________________________________________________________________


-- =====================================================
-- Example 7 :- HOSPITAL TABLE
-- DDL, DML AND DQL COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL)

CREATE TABLE hospital(
    patient_id INT,
    patient_name VARCHAR(50),
    doctor_name VARCHAR(50)
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL)

SELECT * FROM hospital;


-- STEP 3 :- INSERT DATA (DML)

INSERT INTO hospital(patient_id, patient_name, doctor_name)
VALUES
(1, 'Rahul', 'Dr. Sharma'),
(2, 'Amit', 'Dr. Verma'),
(3, 'Neha', 'Dr. Gupta'),
(4, 'Priya', 'Dr. Singh');


-- STEP 4 :- DISPLAY INSERTED DATA (DQL)

SELECT * FROM hospital;


-- STEP 5 :- UPDATE DATA (DML)

UPDATE hospital
SET doctor_name = 'Dr. Mehta'
WHERE patient_id = 3;


-- STEP 6 :- DISPLAY UPDATED DATA (DQL)

SELECT * FROM hospital;


-- STEP 7 :- DELETE DATA (DML)

DELETE FROM hospital
WHERE patient_id = 2;


-- STEP 8 :- DISPLAY REMAINING DATA (DQL)

SELECT * FROM hospital;


-- STEP 9 :- ADD COLUMN (DDL)

ALTER TABLE hospital
ADD COLUMN disease VARCHAR(100);


-- STEP 10 :- DISPLAY TABLE WITH NEW COLUMN (DQL)

SELECT * FROM hospital;


-- STEP 11 :- RENAME COLUMN (DDL)

ALTER TABLE hospital
RENAME COLUMN doctor_name TO assigned_doctor;


-- STEP 12 :- DISPLAY RENAMED COLUMN (DQL)

SELECT * FROM hospital;


-- STEP 13 :- ALTER COLUMN TYPE (DDL)

ALTER TABLE hospital
ALTER COLUMN patient_name TYPE VARCHAR(100);


-- STEP 14 :- DISPLAY UPDATED TABLE (DQL)

SELECT * FROM hospital;


-- STEP 15 :- DROP COLUMN (DDL)

ALTER TABLE hospital
DROP COLUMN disease;


-- STEP 16 :- DISPLAY TABLE (DQL)

SELECT * FROM hospital;


-- STEP 17 :- RENAME TABLE (DDL)

ALTER TABLE hospital
RENAME TO hospital_records;


-- STEP 18 :- DISPLAY RENAMED TABLE (DQL)

SELECT * FROM hospital_records;


-- STEP 19 :- TRUNCATE TABLE (DDL)

TRUNCATE TABLE hospital_records;


-- STEP 20 :- DISPLAY EMPTY TABLE (DQL)

SELECT * FROM hospital_records;


-- STEP 21 :- DROP TABLE (DDL)

DROP TABLE hospital_records;

-- ____________________________________________________________________________________________________


- =====================================================
-- Example 8 :- LIBRARY TABLE
-- DDL, DML AND DQL COMMANDS
-- ====================================================


-- STEP 1 :- CREATE TABLE (DDL)

CREATE TABLE library(
    book_id INT,
    book_name VARCHAR(50),
    author_name VARCHAR(50)
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL)

SELECT * FROM library;


-- STEP 3 :- INSERT DATA (DML)

INSERT INTO library(book_id, book_name, author_name)
VALUES
(1, 'Python Basics', 'Rahul Sharma'),
(2, 'SQL Guide', 'Amit Verma'),
(3, 'Java Programming', 'Neha Gupta'),
(4, 'Data Science', 'Priya Singh');


-- STEP 4 :- DISPLAY INSERTED DATA (DQL)

SELECT * FROM library;


-- STEP 5 :- UPDATE DATA (DML)

UPDATE library
SET author_name = 'Rohit Mehta'
WHERE book_id = 3;


-- STEP 6 :- DISPLAY UPDATED DATA (DQL)

SELECT * FROM library;


-- STEP 7 :- DELETE DATA (DML)

DELETE FROM library
WHERE book_id = 2;


-- STEP 8 :- DISPLAY REMAINING DATA (DQL)

SELECT * FROM library;


-- STEP 9 :- ADD COLUMN (DDL)

ALTER TABLE library
ADD COLUMN price INT;


-- STEP 10 :- DISPLAY TABLE WITH NEW COLUMN (DQL)

SELECT * FROM library;


-- STEP 11 :- RENAME COLUMN (DDL)

ALTER TABLE library
RENAME COLUMN author_name TO writer_name;


-- STEP 12 :- DISPLAY RENAMED COLUMN (DQL)

SELECT * FROM library;


-- STEP 13 :- ALTER COLUMN TYPE (DDL)

ALTER TABLE library
ALTER COLUMN book_name TYPE VARCHAR(100);


-- STEP 14 :- DISPLAY UPDATED TABLE (DQL)

SELECT * FROM library;


-- STEP 15 :- DROP COLUMN (DDL)

ALTER TABLE library
DROP COLUMN price;


-- STEP 16 :- DISPLAY TABLE (DQL)

SELECT * FROM library;


-- STEP 17 :- RENAME TABLE (DDL)

ALTER TABLE library
RENAME TO library_books;


-- STEP 18 :- DISPLAY RENAMED TABLE (DQL)

SELECT * FROM library_books;


-- STEP 19 :- TRUNCATE TABLE (DDL)

TRUNCATE TABLE library_books;


-- STEP 20 :- DISPLAY EMPTY TABLE (DQL)

SELECT * FROM library_books;


-- STEP 21 :- DROP TABLE (DDL)

DROP TABLE library_books;

-- ______________________________________________________________________________________________________


-- =====================================================
-- Example 9 :- STORE TABLE
-- DDL AND DML COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL COMMAND)

CREATE TABLE store(
    store_id INT,
    store_name VARCHAR(50),
    city VARCHAR(50),
    owner_name VARCHAR(50),
    contact_number VARCHAR(15)
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL COMMAND)

SELECT * FROM store;


-- STEP 3 :- INSERT DATA (DML COMMAND)

INSERT INTO store(store_id, store_name, city, owner_name, contact_number)
VALUES
(1, 'Sharma General Store', 'Bhopal', 'Rahul Sharma', '9876543210'),
(2, 'Fresh Mart', 'Indore', 'Amit Verma', '9876543211'),
(3, 'City Super Store', 'Jabalpur', 'Neha Patel', '9876543212'),
(4, 'Smart Shopping Center', 'Delhi', 'Rohit Kumar', '9876543213'),
(5, 'Royal Departmental Store', 'Mumbai', 'Priya Singh', '9876543214');


-- STEP 4 :- DISPLAY INSERTED DATA (DQL COMMAND)

SELECT * FROM store;


-- STEP 5 :- UPDATE CITY (DML COMMAND)

UPDATE store
SET city = 'Pune'
WHERE store_id = 2;

SELECT * FROM store;


-- STEP 6 :- UPDATE OWNER NAME (DML COMMAND)

UPDATE store
SET owner_name = 'Gitanjali Patel'
WHERE store_id = 4;

SELECT * FROM store;


-- STEP 7 :- UPDATE CONTACT NUMBER (DML COMMAND)

UPDATE store
SET contact_number = '7639451267'
WHERE store_id = 5;

SELECT * FROM store;


-- STEP 8 :- UPDATE STORE NAME (DML COMMAND)

UPDATE store
SET store_name = 'Shilpa General Store'
WHERE store_id = 3;

SELECT * FROM store;


-- STEP 9 :- DELETE STORE RECORD (DML COMMAND)

DELETE FROM store
WHERE store_id = 3;

SELECT * FROM store;


-- STEP 10 :- DELETE ANOTHER STORE RECORD (DML COMMAND)

DELETE FROM store
WHERE store_id = 5;

SELECT * FROM store;


-- STEP 11 :- ADD NEW COLUMN (DDL COMMAND)

ALTER TABLE store
ADD COLUMN pincode INT;

SELECT * FROM store;


-- STEP 12 :- RENAME CITY COLUMN (DDL COMMAND)

ALTER TABLE store
RENAME COLUMN city TO store_city;

SELECT * FROM store;


-- STEP 13 :- RENAME OWNER_NAME COLUMN (DDL COMMAND)

ALTER TABLE store
RENAME COLUMN owner_name TO owner;

SELECT * FROM store;


-- STEP 14 :- CHANGE STORE_NAME DATA TYPE (DDL COMMAND)

ALTER TABLE store
ALTER COLUMN store_name TYPE VARCHAR(100);

SELECT * FROM store;


-- STEP 15 :- CHANGE OWNER DATA TYPE (DDL COMMAND)

ALTER TABLE store
ALTER COLUMN owner TYPE VARCHAR(100);

SELECT * FROM store;


-- STEP 16 :- DROP PINCODE COLUMN (DDL COMMAND)

ALTER TABLE store
DROP COLUMN pincode;

SELECT * FROM store;


-- STEP 17 :- RENAME TABLE (DDL COMMAND)

ALTER TABLE store
RENAME TO store_details;

SELECT * FROM store_details;


-- STEP 18 :- DELETE ALL TABLE RECORDS (DDL COMMAND)

TRUNCATE TABLE store_details;

SELECT * FROM store_details;


-- STEP 19 :- DROP TABLE (DDL COMMAND)

DROP TABLE store_details;

-- _______________________________________________________________________________________________________


-- =====================================================
-- Example 10 :- INSTITUTE TABLE
-- DDL AND DML COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL COMMAND)

CREATE TABLE institute(
    institute_id INT,
    institute_name VARCHAR(50),
    course_name VARCHAR(50),
    city VARCHAR(50),
    fees INT,
    duration VARCHAR(20)
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL COMMAND)

SELECT * FROM institute;


-- STEP 3 :- INSERT DATA (DML COMMAND)

INSERT INTO institute(institute_id, institute_name, course_name, city, fees, duration)
VALUES
(1, 'Yunova Institute', 'Python', 'Bhopal', 8000, '3 Months'),
(2, 'Tech Academy', 'Web Development', 'Indore', 12000, '6 Months'),
(3, 'Bright Institute', 'Tally', 'Jabalpur', 5000, '2 Months'),
(4, 'Digital Learning Center', 'Graphic Design', 'Delhi', 7000, '4 Months'),
(5, 'Future Skills Academy', 'Data Science', 'Mumbai', 15000, '8 Months');


-- STEP 4 :- DISPLAY INSERTED DATA (DQL COMMAND)

SELECT * FROM institute;


-- STEP 5 :- UPDATE CITY (DML COMMAND)

UPDATE institute
SET city = 'Nagpur'
WHERE institute_id = 3;

SELECT * FROM institute;


-- STEP 6 :- UPDATE COURSE NAME (DML COMMAND)

UPDATE institute
SET course_name = 'Video Editing'
WHERE institute_id = 3;

SELECT * FROM institute;


-- STEP 7 :- UPDATE COURSE FEES (DML COMMAND)

UPDATE institute
SET fees = 6000
WHERE institute_id = 3;

SELECT * FROM institute;


-- STEP 8 :- UPDATE COURSE DURATION (DML COMMAND)

UPDATE institute
SET duration = '3 Months'
WHERE institute_id = 3;

SELECT * FROM institute;


-- STEP 9 :- DELETE INSTITUTE RECORD (DML COMMAND)

DELETE FROM institute
WHERE institute_id = 5;

SELECT * FROM institute;


-- STEP 10 :- DELETE ANOTHER INSTITUTE RECORD (DML COMMAND)

DELETE FROM institute
WHERE institute_id = 4;

SELECT * FROM institute;


-- STEP 11 :- ADD NEW COLUMN (DDL COMMAND)

ALTER TABLE institute
ADD COLUMN trainer_name VARCHAR(50);

SELECT * FROM institute;


-- STEP 12 :- RENAME CITY COLUMN (DDL COMMAND)

ALTER TABLE institute
RENAME COLUMN city TO institute_city;

SELECT * FROM institute;


-- STEP 13 :- RENAME FEES COLUMN (DDL COMMAND)

ALTER TABLE institute
RENAME COLUMN fees TO course_fees;

SELECT * FROM institute;


-- STEP 14 :- RENAME DURATION COLUMN (DDL COMMAND)

ALTER TABLE institute
RENAME COLUMN duration TO course_duration;

SELECT * FROM institute;


-- STEP 15 :- CHANGE INSTITUTE_NAME DATA TYPE (DDL COMMAND)

ALTER TABLE institute
ALTER COLUMN institute_name TYPE VARCHAR(100);

SELECT * FROM institute;


-- STEP 16 :- DROP TRAINER_NAME COLUMN (DDL COMMAND)

ALTER TABLE institute
DROP COLUMN trainer_name;

SELECT * FROM institute;


-- STEP 17 :- RENAME TABLE (DDL COMMAND)

ALTER TABLE institute
RENAME TO institute_details;

SELECT * FROM institute_details;


-- STEP 18 :- DELETE ALL TABLE RECORDS (DDL COMMAND)

TRUNCATE TABLE institute_details;

SELECT * FROM institute_details;


-- STEP 19 :- DROP TABLE (DDL COMMAND)

DROP TABLE institute_details;

-- _______________________________________________________________________________________________________


-- =====================================================
-- Example 11 :- LABORATORY TABLE
-- DDL AND DML COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL COMMAND)

CREATE TABLE laboratory(
    lab_id INT,
    lab_name VARCHAR(50),
    test_name VARCHAR(50),
    city VARCHAR(50),
    test_fees INT,
    test_duration VARCHAR(20)
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL COMMAND)

SELECT * FROM laboratory;


-- STEP 3 :- INSERT DATA (DML COMMAND)

INSERT INTO laboratory(lab_id, lab_name, test_name, city, test_fees, test_duration)
VALUES
(1, 'Life Care Laboratory', 'Blood Test', 'Bhopal', 500, '30 Minutes'),
(2, 'City Diagnostic Center', 'Sugar Test', 'Indore', 300, '20 Minutes'),
(3, 'Health Plus Lab', 'Thyroid Test', 'Jabalpur', 700, '45 Minutes'),
(4, 'Modern Pathology Lab', 'Urine Test', 'Delhi', 400, '25 Minutes'),
(5, 'Shree Diagnostic Lab', 'CBC Test', 'Mumbai', 600, '35 Minutes');


-- STEP 4 :- DISPLAY INSERTED DATA (DQL COMMAND)

SELECT * FROM laboratory;


-- STEP 5 :- UPDATE CITY (DML COMMAND)

UPDATE laboratory
SET city = 'Nagpur'
WHERE lab_id = 3;

SELECT * FROM laboratory;


-- STEP 6 :- UPDATE TEST NAME (DML COMMAND)

UPDATE laboratory
SET test_name = 'Liver Function Test'
WHERE lab_id = 3;

SELECT * FROM laboratory;


-- STEP 7 :- UPDATE TEST FEES (DML COMMAND)

UPDATE laboratory
SET test_fees = 800
WHERE lab_id = 3;

SELECT * FROM laboratory;


-- STEP 8 :- UPDATE TEST DURATION (DML COMMAND)

UPDATE laboratory
SET test_duration = '60 Minutes'
WHERE lab_id = 3;

SELECT * FROM laboratory;


-- STEP 9 :- DELETE LABORATORY RECORD (DML COMMAND)

DELETE FROM laboratory
WHERE lab_id = 5;

SELECT * FROM laboratory;


-- STEP 10 :- DELETE ANOTHER LABORATORY RECORD (DML COMMAND)

DELETE FROM laboratory
WHERE lab_id = 4;

SELECT * FROM laboratory;


-- STEP 11 :- ADD NEW COLUMN (DDL COMMAND)

ALTER TABLE laboratory
ADD COLUMN technician_name VARCHAR(50);

SELECT * FROM laboratory;


-- STEP 12 :- RENAME CITY COLUMN (DDL COMMAND)

ALTER TABLE laboratory
RENAME COLUMN city TO lab_city;

SELECT * FROM laboratory;


-- STEP 13 :- RENAME TEST FEES COLUMN (DDL COMMAND)

ALTER TABLE laboratory
RENAME COLUMN test_fees TO test_charges;

SELECT * FROM laboratory;


-- STEP 14 :- RENAME TEST DURATION COLUMN (DDL COMMAND)

ALTER TABLE laboratory
RENAME COLUMN test_duration TO test_time;

SELECT * FROM laboratory;


-- STEP 15 :- CHANGE LAB_NAME DATA TYPE (DDL COMMAND)

ALTER TABLE laboratory
ALTER COLUMN lab_name TYPE VARCHAR(100);

SELECT * FROM laboratory;


-- STEP 16 :- DROP TECHNICIAN_NAME COLUMN (DDL COMMAND)

ALTER TABLE laboratory
DROP COLUMN technician_name;

SELECT * FROM laboratory;


-- STEP 17 :- RENAME TABLE (DDL COMMAND)

ALTER TABLE laboratory
RENAME TO laboratory_details;

SELECT * FROM laboratory_details;


-- STEP 18 :- DELETE ALL TABLE RECORDS (DDL COMMAND)

TRUNCATE TABLE laboratory_details;

SELECT * FROM laboratory_details;


-- STEP 19 :- DROP TABLE (DDL COMMAND)

DROP TABLE laboratory_details;

-- ____________________________________________________________________________________________________

-- =====================================================
-- Example 12 :- HOUSE TABLE
-- DDL AND DML COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL COMMAND)

CREATE TABLE house(
    house_number INT,
    house_name VARCHAR(50),
    village_name VARCHAR(50),
    address VARCHAR(50),
    pincode INT
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL COMMAND)

SELECT * FROM house;


-- STEP 3 :- INSERT DATA (DML COMMAND)

INSERT INTO house(house_number, house_name, village_name, address, pincode)
VALUES
(1, 'Sharma House', 'Rampur', 'Near Hanuman Temple', 462001),
(2, 'Verma House', 'Sundarpur', 'Near Government School', 452001),
(3, 'Patel House', 'Rajpur', 'Main Road', 482001),
(4, 'Kumar House', 'Shivpur', 'Near Bus Stand', 474001),
(5, 'Singh House', 'Krishnapur', 'Near Railway Station', 110001);


-- STEP 4 :- DISPLAY INSERTED DATA (DQL COMMAND)

SELECT * FROM house;


-- STEP 5 :- UPDATE VILLAGE NAME (DML COMMAND)

UPDATE house
SET village_name = 'Govindpur'
WHERE house_number = 4;

SELECT * FROM house;


-- STEP 6 :- UPDATE HOUSE NAME (DML COMMAND)

UPDATE house
SET house_name = 'Thakur House'
WHERE house_number = 3;

SELECT * FROM house;


-- STEP 7 :- UPDATE HOUSE ADDRESS (DML COMMAND)

UPDATE house
SET address = 'Main Road'
WHERE house_number = 5;

SELECT * FROM house;


-- STEP 8 :- UPDATE PINCODE (DML COMMAND)

UPDATE house
SET pincode = 470336
WHERE house_number = 1;

SELECT * FROM house;


-- STEP 9 :- DELETE HOUSE RECORD (DML COMMAND)

DELETE FROM house
WHERE house_number = 4;

SELECT * FROM house;


-- STEP 10 :- DELETE ANOTHER HOUSE RECORD (DML COMMAND)

DELETE FROM house
WHERE house_number = 5;

SELECT * FROM house;


-- STEP 11 :- ADD NEW COLUMN (DDL COMMAND)

ALTER TABLE house
ADD COLUMN city VARCHAR(50);

SELECT * FROM house;


-- STEP 12 :- UPDATE CITY (DML COMMAND)

UPDATE house
SET city = 'Bhopal'
WHERE house_number = 1;

SELECT * FROM house;


-- STEP 13 :- UPDATE CITY (DML COMMAND)

UPDATE house
SET city = 'Indore'
WHERE house_number = 2;

SELECT * FROM house;


-- STEP 14 :- UPDATE CITY (DML COMMAND)

UPDATE house
SET city = 'Pune'
WHERE house_number = 3;

SELECT * FROM house;


-- STEP 15 :- RENAME VILLAGE_NAME COLUMN (DDL COMMAND)

ALTER TABLE house
RENAME COLUMN village_name TO village;

SELECT * FROM house;


-- STEP 16 :- RENAME ADDRESS COLUMN (DDL COMMAND)

ALTER TABLE house
RENAME COLUMN address TO house_address;

SELECT * FROM house;


-- STEP 17 :- RENAME CITY COLUMN (DDL COMMAND)

ALTER TABLE house
RENAME COLUMN city TO house_city;

SELECT * FROM house;


-- STEP 18 :- CHANGE HOUSE_NAME DATA TYPE (DDL COMMAND)

ALTER TABLE house
ALTER COLUMN house_name TYPE VARCHAR(100);

SELECT * FROM house;


-- STEP 19 :- CHANGE HOUSE_ADDRESS DATA TYPE (DDL COMMAND)

ALTER TABLE house
ALTER COLUMN house_address TYPE VARCHAR(100);

SELECT * FROM house;


-- STEP 20 :- CHANGE VILLAGE DATA TYPE (DDL COMMAND)

ALTER TABLE house
ALTER COLUMN village TYPE VARCHAR(100);

SELECT * FROM house;


-- STEP 21 :- DROP HOUSE_CITY COLUMN (DDL COMMAND)

ALTER TABLE house
DROP COLUMN house_city;

SELECT * FROM house;


-- STEP 22 :- DROP PINCODE COLUMN (DDL COMMAND)

ALTER TABLE house
DROP COLUMN pincode;

SELECT * FROM house;


-- STEP 23 :- RENAME TABLE (DDL COMMAND)

ALTER TABLE house
RENAME TO house_details;

SELECT * FROM house_details;


-- STEP 24 :- DELETE ALL TABLE RECORDS (DDL COMMAND)

TRUNCATE TABLE house_details;

SELECT * FROM house_details;


-- STEP 25 :- DROP TABLE (DDL COMMAND)

DROP TABLE house_details;

--____________________________________________________________________________________________________

-- =====================================================
-- Example 13 :- LOAN TABLE
-- DDL AND DML COMMANDS
-- =====================================================

-- CREATE TABLE (DDL COMMAND)

CREATE TABLE loan(
    loan_id INT,
    customer_name VARCHAR(100),
    loan_amount INT,
    loan_date DATE,
    loan_status VARCHAR(50),
    loan_type VARCHAR(50)
);

-- INSERT DATA (DML COMMAND)

INSERT INTO loan(loan_id, customer_name, loan_amount, loan_date, loan_status, loan_type)
VALUES
(1, 'Rahul Sharma', 50000, '2025-01-10', 'Approved', 'Home Loan'),
(2, 'Priya Verma', 75000, '2025-01-15', 'Pending', 'Car Loan'),
(3, 'Amit Patel', 100000, '2025-02-05', 'Approved', 'Personal Loan'),
(4, 'Neha Singh', 25000, '2025-02-12', 'Rejected', 'Education Loan'),
(5, 'Rohit Kumar', 150000, '2025-03-01', 'Approved', 'Business Loan'),
(6, 'Pooja Gupta', 60000, '2025-03-10', 'Pending', 'Home Loan'),
(7, 'Vikas Yadav', 90000, '2025-03-18', 'Approved', 'Car Loan'),
(8, 'Anjali Mehta', 40000, '2025-04-02', 'Rejected', 'Personal Loan'),
(9, 'Suresh Jain', 200000, '2025-04-15', 'Approved', 'Home Loan'),
(10, 'Kavita Joshi', 85000, '2025-05-05', 'Pending', 'Car Loan'),
(11, 'Deepak Verma', 120000, '2025-05-20', 'Approved', 'Business Loan'),
(12, 'Sneha Patel', 55000, '2025-06-01', 'Rejected', 'Education Loan'),
(13, 'Manish Sharma', 175000, '2025-06-15', 'Approved', 'Personal Loan'),
(14, 'Riya Agarwal', 30000, '2025-07-10', 'Pending', 'Home Loan'),
(15, 'Karan Malhotra', 95000, '2025-07-25', 'Approved', 'Car Loan');

-- DISPLAY DATA (DQL COMMAND)

SELECT * FROM loan;

-- UPDATE DATA (DML COMMAND)

UPDATE loan
SET loan_amount = 250000
WHERE loan_id = 2;

SELECT * FROM loan;

UPDATE loan
SET loan_status = 'Pending'
WHERE loan_id = 1;

SELECT * FROM loan;

-- DELETE DATA (DML COMMAND)

DELETE FROM loan
WHERE loan_id = 1;

SELECT * FROM loan;

-- ADD NEW COLUMN (DDL COMMAND)

ALTER TABLE loan
ADD COLUMN branch_name VARCHAR(50);

SELECT * FROM loan;

-- RENAME COLUMN (DDL COMMAND)

ALTER TABLE loan
RENAME COLUMN loan_amount TO amount;

SELECT * FROM loan;

-- CHANGE COLUMN DATA TYPE (DDL COMMAND)

ALTER TABLE loan
ALTER COLUMN customer_name TYPE VARCHAR(150);

SELECT * FROM loan;

-- DROP COLUMN (DDL COMMAND)

ALTER TABLE loan
RENAME TO loan_details;

-- RENAME TABLE (DDL COMMAND)

SELECT * FROM loan_details;

-- DELETE ALL TABLE RECORDS (DDL COMMAND)

TRUNCATE TABLE loan_details;

SELECT * FROM loan_details;


-- DROP TABLE (DDL COMMAND)

DROP TABLE loan_details;

-- ___________________________________________________________________________________________________

-- =====================================================
-- Example 14 :- SUBJECT TABLE
-- DDL AND DML COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL COMMAND)

CREATE TABLE subject(
    subject_id INT,
    subject_name VARCHAR(50),
    subject_code INT,
    teacher_name VARCHAR(50),
    subject_fee INT
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL COMMAND)

SELECT * FROM subject;


-- STEP 3 :- INSERT DATA (DML COMMAND)

INSERT INTO subject(subject_id, subject_name, subject_code, teacher_name, subject_fee)
VALUES
(1, 'Python', 101, 'Amit Sharma', 5000),
(2, 'Java', 102, 'Neha Verma', 4500),
(3, 'SQL', 103, 'Rahul Patel', 3000),
(4, 'C Programming', 104, 'Priya Singh', 3500),
(5, 'Web Development', 105, 'Ankit Kumar', 6000);


-- STEP 4 :- DISPLAY INSERTED DATA (DQL COMMAND)

SELECT * FROM subject;


-- STEP 5 :- UPDATE SUBJECT NAME (DML COMMAND)

UPDATE subject
SET subject_name = 'Advanced Python'
WHERE subject_id = 1;

SELECT * FROM subject;


-- STEP 6 :- UPDATE TEACHER NAME (DML COMMAND)

UPDATE subject
SET teacher_name = 'Pooja Verma'
WHERE subject_id = 2;

SELECT * FROM subject;


-- STEP 7 :- UPDATE SUBJECT CODE (DML COMMAND)

UPDATE subject
SET subject_code = 110
WHERE subject_id = 3;

SELECT * FROM subject;


-- STEP 8 :- UPDATE SUBJECT FEE (DML COMMAND)

UPDATE subject
SET subject_fee = 4000
WHERE subject_id = 4;

SELECT * FROM subject;


-- STEP 9 :- UPDATE SUBJECT FEE (DML COMMAND)

UPDATE subject
SET subject_fee = 7000
WHERE subject_id = 5;

SELECT * FROM subject;


-- STEP 10 :- DELETE SUBJECT RECORD (DML COMMAND)

DELETE FROM subject
WHERE subject_id = 4;

SELECT * FROM subject;


-- STEP 11 :- DELETE ANOTHER SUBJECT RECORD (DML COMMAND)

DELETE FROM subject
WHERE subject_id = 5;

SELECT * FROM subject;


-- STEP 12 :- ADD NEW COLUMN (DDL COMMAND)

ALTER TABLE subject
ADD COLUMN subject_duration VARCHAR(50);

SELECT * FROM subject;


-- STEP 13 :- UPDATE SUBJECT DURATION (DML COMMAND)

UPDATE subject
SET subject_duration = '6 Months'
WHERE subject_id = 1;

SELECT * FROM subject;


-- STEP 14 :- UPDATE SUBJECT DURATION (DML COMMAND)

UPDATE subject
SET subject_duration = '4 Months'
WHERE subject_id = 2;

SELECT * FROM subject;


-- STEP 15 :- UPDATE SUBJECT DURATION (DML COMMAND)

UPDATE subject
SET subject_duration = '3 Months'
WHERE subject_id = 3;

SELECT * FROM subject;


-- STEP 16 :- RENAME SUBJECT_NAME COLUMN (DDL COMMAND)

ALTER TABLE subject
RENAME COLUMN subject_name TO name;

SELECT * FROM subject;


-- STEP 17 :- RENAME TEACHER_NAME COLUMN (DDL COMMAND)

ALTER TABLE subject
RENAME COLUMN teacher_name TO faculty_name;

SELECT * FROM subject;


-- STEP 18 :- RENAME SUBJECT_DURATION COLUMN (DDL COMMAND)

ALTER TABLE subject
RENAME COLUMN subject_duration TO duration;

SELECT * FROM subject;


-- STEP 19 :- CHANGE NAME DATA TYPE (DDL COMMAND)

ALTER TABLE subject
ALTER COLUMN name TYPE VARCHAR(100);

SELECT * FROM subject;


-- STEP 20 :- CHANGE FACULTY_NAME DATA TYPE (DDL COMMAND)

ALTER TABLE subject
ALTER COLUMN faculty_name TYPE VARCHAR(100);

SELECT * FROM subject;


-- STEP 21 :- CHANGE DURATION DATA TYPE (DDL COMMAND)

ALTER TABLE subject
ALTER COLUMN duration TYPE VARCHAR(100);

SELECT * FROM subject;


-- STEP 22 :- DROP DURATION COLUMN (DDL COMMAND)

ALTER TABLE subject
DROP COLUMN duration;

SELECT * FROM subject;


-- STEP 23 :- DROP SUBJECT_CODE COLUMN (DDL COMMAND)

ALTER TABLE subject
DROP COLUMN subject_code;

SELECT * FROM subject;


-- STEP 24 :- RENAME TABLE (DDL COMMAND)

ALTER TABLE subject
RENAME TO subject_details;

SELECT * FROM subject_details;


-- STEP 25 :- DELETE ALL TABLE RECORDS (DDL COMMAND)

TRUNCATE TABLE subject_details;

SELECT * FROM subject_details;


-- STEP 26 :- DROP TABLE (DDL COMMAND)

DROP TABLE subject_details;

-- _____________________________________________________________________________________________________________________________

-- =====================================================
-- Example 15 :- SHOP TABLE
-- DDL AND DML COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL COMMAND)

CREATE TABLE shop(
    shop_id INT,
    shop_name VARCHAR(50),
    owner_name VARCHAR(50),
    shop_type VARCHAR(50),
    shop_mobile BIGINT,
    shop_address VARCHAR(100),
    shop_income INT
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL COMMAND)

SELECT * FROM shop;


-- STEP 3 :- INSERT DATA (DML COMMAND)

INSERT INTO shop(shop_id, shop_name, owner_name, shop_type, shop_mobile, shop_address, shop_income)
VALUES
(1, 'Fashion Store', 'Rahul Sharma', 'Clothing', 9876543210, 'Bhopal', 50000),
(2, 'Fresh Mart', 'Amit Verma', 'Grocery', 9876543211, 'Indore', 40000),
(3, 'Mobile World', 'Neha Singh', 'Electronics', 9876543212, 'Delhi', 75000),
(4, 'Book House', 'Priya Patel', 'Books', 9876543213, 'Mumbai', 30000),
(5, 'Royal Footwear', 'Ankit Kumar', 'Footwear', 9876543214, 'Pune', 60000);


-- STEP 4 :- DISPLAY INSERTED DATA (DQL COMMAND)

SELECT * FROM shop;


-- STEP 5 :- UPDATE SHOP NAME (DML COMMAND)

UPDATE shop
SET shop_name = 'New Fashion Store'
WHERE shop_id = 1;

SELECT * FROM shop;


-- STEP 6 :- UPDATE OWNER NAME (DML COMMAND)

UPDATE shop
SET owner_name = 'Pooja Verma'
WHERE shop_id = 2;

SELECT * FROM shop;


-- STEP 7 :- UPDATE SHOP TYPE (DML COMMAND)

UPDATE shop
SET shop_type = 'Mobile Accessories'
WHERE shop_id = 3;

SELECT * FROM shop;


-- STEP 8 :- UPDATE SHOP INCOME (DML COMMAND)

UPDATE shop
SET shop_income = 35000
WHERE shop_id = 4;

SELECT * FROM shop;


-- STEP 9 :- UPDATE SHOP INCOME (DML COMMAND)

UPDATE shop
SET shop_income = 80000
WHERE shop_id = 5;

SELECT * FROM shop;


-- STEP 10 :- DELETE SHOP RECORD (DML COMMAND)

DELETE FROM shop
WHERE shop_id = 4;

SELECT * FROM shop;


-- STEP 11 :- DELETE ANOTHER SHOP RECORD (DML COMMAND)

DELETE FROM shop
WHERE shop_id = 5;

SELECT * FROM shop;


-- STEP 12 :- ADD NEW COLUMN (DDL COMMAND)

ALTER TABLE shop
ADD COLUMN shop_email VARCHAR(100);

SELECT * FROM shop;


-- STEP 13 :- UPDATE SHOP EMAIL (DML COMMAND)

UPDATE shop
SET shop_email = 'fashion@gmail.com'
WHERE shop_id = 1;

SELECT * FROM shop;


-- STEP 14 :- UPDATE SHOP EMAIL (DML COMMAND)

UPDATE shop
SET shop_email = 'freshmart@gmail.com'
WHERE shop_id = 2;

SELECT * FROM shop;


-- STEP 15 :- UPDATE SHOP EMAIL (DML COMMAND)

UPDATE shop
SET shop_email = 'mobileworld@gmail.com'
WHERE shop_id = 3;

SELECT * FROM shop;


-- STEP 16 :- RENAME SHOP_NAME COLUMN (DDL COMMAND)

ALTER TABLE shop
RENAME COLUMN shop_name TO name;

SELECT * FROM shop;


-- STEP 17 :- RENAME OWNER_NAME COLUMN (DDL COMMAND)

ALTER TABLE shop
RENAME COLUMN owner_name TO shop_owner;

SELECT * FROM shop;


-- STEP 18 :- RENAME SHOP_TYPE COLUMN (DDL COMMAND)

ALTER TABLE shop
RENAME COLUMN shop_type TO category;

SELECT * FROM shop;


-- STEP 19 :- CHANGE NAME DATA TYPE (DDL COMMAND)

ALTER TABLE shop
ALTER COLUMN name TYPE VARCHAR(100);

SELECT * FROM shop;


-- STEP 20 :- CHANGE SHOP_OWNER DATA TYPE (DDL COMMAND)

ALTER TABLE shop
ALTER COLUMN shop_owner TYPE VARCHAR(100);

SELECT * FROM shop;


-- STEP 21 :- CHANGE CATEGORY DATA TYPE (DDL COMMAND)

ALTER TABLE shop
ALTER COLUMN category TYPE VARCHAR(100);

SELECT * FROM shop;


-- STEP 22 :- DROP SHOP_EMAIL COLUMN (DDL COMMAND)

ALTER TABLE shop
DROP COLUMN shop_email;

SELECT * FROM shop;


-- STEP 23 :- DROP SHOP_ADDRESS COLUMN (DDL COMMAND)

ALTER TABLE shop
DROP COLUMN shop_address;

SELECT * FROM shop;


-- STEP 24 :- RENAME TABLE (DDL COMMAND)

ALTER TABLE shop
RENAME TO shop_details;

SELECT * FROM shop_details;


-- STEP 25 :- DELETE ALL TABLE RECORDS (DDL COMMAND)

TRUNCATE TABLE shop_details;

SELECT * FROM shop_details;


-- STEP 26 :- DROP TABLE (DDL COMMAND)

DROP TABLE shop_details;


-- ________________________________________________________________________________________________________________


-- =====================================================
-- Example 16 :- HOSPITAL_DOCTOR TABLE
-- DDL AND DML COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE (DDL COMMAND)

CREATE TABLE hospital_doctor(
    doctor_id INT,
    doctor_name VARCHAR(50),
    specialization VARCHAR(50),
    doctor_mobile BIGINT,
    doctor_address VARCHAR(100),
    doctor_salary INT
);


-- STEP 2 :- DISPLAY TABLE DATA (DQL COMMAND)

SELECT * FROM hospital_doctor;


-- STEP 3 :- INSERT DATA (DML COMMAND)

INSERT INTO hospital_doctor(doctor_id, doctor_name, specialization, doctor_mobile, doctor_address, doctor_salary)
VALUES
(1, 'Amit Sharma', 'Cardiologist', 9876543210, 'Bhopal', 80000),
(2, 'Priya Verma', 'Neurologist', 9876543211, 'Indore', 75000),
(3, 'Rahul Singh', 'Dentist', 9876543212, 'Delhi', 60000),
(4, 'Neha Patel', 'Dermatologist', 9876543213, 'Mumbai', 70000),
(5, 'Rohit Kumar', 'Orthopedic', 9876543214, 'Pune', 85000);


-- STEP 4 :- DISPLAY INSERTED DATA (DQL COMMAND)

SELECT * FROM hospital_doctor;


-- STEP 5 :- UPDATE DOCTOR NAME (DML COMMAND)

UPDATE hospital_doctor
SET doctor_name = 'Pooja Sharma'
WHERE doctor_id = 1;

SELECT * FROM hospital_doctor;


-- STEP 6 :- UPDATE SPECIALIZATION (DML COMMAND)

UPDATE hospital_doctor
SET specialization = 'Pediatrician'
WHERE doctor_id = 2;

SELECT * FROM hospital_doctor;


-- STEP 7 :- UPDATE DOCTOR ADDRESS (DML COMMAND)

UPDATE hospital_doctor
SET doctor_address = 'Jaipur'
WHERE doctor_id = 3;

SELECT * FROM hospital_doctor;


-- STEP 8 :- UPDATE DOCTOR SALARY (DML COMMAND)

UPDATE hospital_doctor
SET doctor_salary = 75000
WHERE doctor_id = 4;

SELECT * FROM hospital_doctor;


-- STEP 9 :- UPDATE DOCTOR SALARY (DML COMMAND)

UPDATE hospital_doctor
SET doctor_salary = 95000
WHERE doctor_id = 5;

SELECT * FROM hospital_doctor;


-- STEP 10 :- DELETE DOCTOR RECORD (DML COMMAND)

DELETE FROM hospital_doctor
WHERE doctor_id = 4;

SELECT * FROM hospital_doctor;


-- STEP 11 :- DELETE ANOTHER DOCTOR RECORD (DML COMMAND)

DELETE FROM hospital_doctor
WHERE doctor_id = 5;

SELECT * FROM hospital_doctor;


-- STEP 12 :- ADD NEW COLUMN (DDL COMMAND)

ALTER TABLE hospital_doctor
ADD COLUMN doctor_email VARCHAR(100);

SELECT * FROM hospital_doctor;


-- STEP 13 :- UPDATE DOCTOR EMAIL (DML COMMAND)

UPDATE hospital_doctor
SET doctor_email = 'amit@gmail.com'
WHERE doctor_id = 1;

SELECT * FROM hospital_doctor;


-- STEP 14 :- UPDATE DOCTOR EMAIL (DML COMMAND)

UPDATE hospital_doctor
SET doctor_email = 'priya@gmail.com'
WHERE doctor_id = 2;

SELECT * FROM hospital_doctor;


-- STEP 15 :- UPDATE DOCTOR EMAIL (DML COMMAND)

UPDATE hospital_doctor
SET doctor_email = 'rahul@gmail.com'
WHERE doctor_id = 3;

SELECT * FROM hospital_doctor;


-- STEP 16 :- RENAME DOCTOR_NAME COLUMN (DDL COMMAND)

ALTER TABLE hospital_doctor
RENAME COLUMN doctor_name TO doctor_full_name;

SELECT * FROM hospital_doctor;


-- STEP 17 :- RENAME SPECIALIZATION COLUMN (DDL COMMAND)

ALTER TABLE hospital_doctor
RENAME COLUMN specialization TO department;

SELECT * FROM hospital_doctor;


-- STEP 18 :- RENAME DOCTOR_ADDRESS COLUMN (DDL COMMAND)

ALTER TABLE hospital_doctor
RENAME COLUMN doctor_address TO city;

SELECT * FROM hospital_doctor;


-- STEP 19 :- CHANGE DOCTOR_FULL_NAME DATA TYPE (DDL COMMAND)

ALTER TABLE hospital_doctor
ALTER COLUMN doctor_full_name TYPE VARCHAR(100);

SELECT * FROM hospital_doctor;


-- STEP 20 :- CHANGE DEPARTMENT DATA TYPE (DDL COMMAND)

ALTER TABLE hospital_doctor
ALTER COLUMN department TYPE VARCHAR(100);

SELECT * FROM hospital_doctor;


-- STEP 21 :- CHANGE CITY DATA TYPE (DDL COMMAND)

ALTER TABLE hospital_doctor
ALTER COLUMN city TYPE VARCHAR(150);

SELECT * FROM hospital_doctor;


-- STEP 22 :- DROP DOCTOR_EMAIL COLUMN (DDL COMMAND)

ALTER TABLE hospital_doctor
DROP COLUMN doctor_email;

SELECT * FROM hospital_doctor;


-- STEP 23 :- DROP CITY COLUMN (DDL COMMAND)

ALTER TABLE hospital_doctor
DROP COLUMN city;

SELECT * FROM hospital_doctor;


-- STEP 24 :- RENAME TABLE (DDL COMMAND)

ALTER TABLE hospital_doctor
RENAME TO hospital_doctor_details;

SELECT * FROM hospital_doctor_details;


-- STEP 25 :- DELETE ALL TABLE RECORDS (DDL COMMAND)

TRUNCATE TABLE hospital_doctor_details;

SELECT * FROM hospital_doctor_details;


-- STEP 26 :- DROP TABLE (DDL COMMAND)

DROP TABLE hospital_doctor_details;


-- ________________________________________________________________________________________________________________

-- ============================================
--  Example 17 :- MANAGER TABLE
-- DDL AND DML COMMANDS
-- ============================================


-- =====================================================
-- Example :- MANAGER TABLE
-- DDL AND DML COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE

CREATE TABLE Manager_Table(
    Manager_Id INT,
    Manager_Name VARCHAR(50),
    Age INT,
    Department VARCHAR(50),
    Salary INT
);

-- STEP 2 :- DISPLAY TABLE

SELECT * FROM Manager_Table;


-- STEP 3 :- INSERT VALUES

INSERT INTO Manager_Table(Manager_Id, Manager_Name, Age, Department, Salary)
VALUES
(101, 'Rohit', 28, 'IT', 55000),
(102, 'Amit', 35, 'HR', 50000),
(103, 'Priya', 27, 'Finance', 40000),
(104, 'Sneha', 32, 'Marketing', 45000),
(105, 'Shubham', 38, 'Sales', 60000);

-- STEP 4 :- DISPLAY INSERTED RECORDS

SELECT * FROM Manager_Table;


-- STEP 5 :- UPDATE MANAGER SALARY

UPDATE Manager_Table
SET Salary = 65000
WHERE Manager_Id = 105;

SELECT * FROM Manager_Table;


-- STEP 6 :- UPDATE MANAGER DEPARTMENT

UPDATE Manager_Table
SET Department = 'HR'
WHERE Manager_Id = 102;

SELECT * FROM Manager_Table;


-- STEP 7 :- UPDATE MANAGER AGE

UPDATE Manager_Table
SET Age = 32
WHERE Manager_Id = 103;

SELECT * FROM Manager_Table;


-- STEP 8 :- UPDATE MANAGER NAME

UPDATE Manager_Table
SET Manager_Name = 'Devid'
WHERE Manager_Id = 104;

SELECT * FROM Manager_Table;


-- STEP 9 :- DELETE MANAGER RECORD

DELETE FROM Manager_Table
WHERE Manager_Id = 102;

SELECT * FROM Manager_Table;


-- STEP 10 :- ADD NEW COLUMN (CITY)

ALTER TABLE Manager_Table
ADD COLUMN City VARCHAR(50);

SELECT * FROM Manager_Table;


-- STEP 11 :- DISPLAY TABLE

SELECT * FROM Manager_Table;


-- STEP 12 :- UPDATE CITY (BHOPAL)

UPDATE Manager_Table
SET City = 'Bhopal'
WHERE Manager_Id = 104;

SELECT * FROM Manager_Table;


-- STEP 13 :- UPDATE CITY (INDORE)

UPDATE Manager_Table
SET City = 'Indore'
WHERE Manager_Id = 105;

SELECT * FROM Manager_Table;


-- STEP 14 :- UPDATE CITY (MUMBAI)

UPDATE Manager_Table
SET City = 'Mumbai'
WHERE Manager_Id = 103;

SELECT * FROM Manager_Table;


-- STEP 15 :- UPDATE CITY (DELHI)

UPDATE Manager_Table
SET City = 'Delhi'
WHERE Manager_Id = 101;

SELECT * FROM Manager_Table;


-- STEP 16 :- RENAME COLUMN AGE TO MANAGER_AGE

ALTER TABLE Manager_Table
RENAME COLUMN Age TO Manager_Age;

SELECT * FROM Manager_Table;


-- STEP 17 :- RENAME COLUMN DEPARTMENT TO MANAGER_DEPARTMENT

ALTER TABLE Manager_Table
RENAME COLUMN Department TO Manager_Department;

SELECT * FROM Manager_Table;


-- STEP 18 :- RENAME COLUMN SALARY TO MANAGER_SALARY

ALTER TABLE Manager_Table
RENAME COLUMN Salary TO Manager_Salary;

SELECT * FROM Manager_Table;


-- STEP 19 :- ALTER COLUMN MANAGER_NAME DATA TYPE

ALTER TABLE Manager_Table
ALTER COLUMN Manager_Name TYPE VARCHAR(100);

SELECT * FROM Manager_Table;


-- STEP 20 :- ALTER COLUMN MANAGER_DEPARTMENT DATA TYPE

ALTER TABLE Manager_Table
ALTER COLUMN Manager_Department TYPE VARCHAR(100);

SELECT * FROM Manager_Table;


-- STEP 21 :- DROP CITY COLUMN

ALTER TABLE Manager_Table
DROP COLUMN City;

SELECT * FROM Manager_Table;


-- STEP 22 :- RENAME TABLE

ALTER TABLE Manager_Table
RENAME TO Manager_Details;

SELECT * FROM Manager_Details;


-- STEP 23 :- TRUNCATE TABLE

TRUNCATE TABLE Manager_Details;

SELECT * FROM Manager_Details;


-- STEP 24 :- DROP TABLE

DROP TABLE Manager_Details;


-- =====================================================
-- END OF MANAGER TABLE EXAMPLE
-- =====================================================

-- ________________________________________________________________________________________________________

-- =====================================================
-- Example 18 :- HOSTEL TABLE
-- DDL AND DML COMMANDS
-- =====================================================


-- STEP 1 :- CREATE TABLE

CREATE TABLE Hostel_Table(
    Hostel_Id INT,
    Student_Name VARCHAR(50),
    Age INT,
    Room_Number INT,
    Fees INT
);


-- STEP 2 :- DISPLAY TABLE

SELECT * FROM Hostel_Table;


-- STEP 3 :- INSERT VALUES

INSERT INTO Hostel_Table(Hostel_Id, Student_Name, Age, Room_Number, Fees)
VALUES
(301, 'Rahul', 20, 101, 5000),
(302, 'Priya', 21, 102, 5500),
(303, 'Amit', 22, 103, 6000),
(304, 'Sneha', 19, 104, 4500),
(305, 'Rohit', 23, 105, 6500);


-- STEP 4 :- DISPLAY INSERTED RECORDS

SELECT * FROM Hostel_Table;


-- STEP 5 :- UPDATE STUDENT FEES

UPDATE Hostel_Table
SET Fees = 7000
WHERE Hostel_Id = 305;

SELECT * FROM Hostel_Table;


-- STEP 6 :- UPDATE ROOM NUMBER

UPDATE Hostel_Table
SET Room_Number = 110
WHERE Hostel_Id = 302;

SELECT * FROM Hostel_Table;


-- STEP 7 :- UPDATE STUDENT AGE

UPDATE Hostel_Table
SET Age = 23
WHERE Hostel_Id = 303;

SELECT * FROM Hostel_Table;


-- STEP 8 :- UPDATE STUDENT NAME

UPDATE Hostel_Table
SET Student_Name = 'Vikash'
WHERE Hostel_Id = 304;

SELECT * FROM Hostel_Table;


-- STEP 9 :- DELETE STUDENT RECORD

DELETE FROM Hostel_Table
WHERE Hostel_Id = 302;

SELECT * FROM Hostel_Table;


-- STEP 10 :- ADD NEW COLUMN (CITY)

ALTER TABLE Hostel_Table
ADD COLUMN City VARCHAR(50);

SELECT * FROM Hostel_Table;


-- STEP 11 :- DISPLAY TABLE

SELECT * FROM Hostel_Table;


-- STEP 12 :- UPDATE CITY (BHOPAL)

UPDATE Hostel_Table
SET City = 'Bhopal'
WHERE Hostel_Id = 304;

SELECT * FROM Hostel_Table;


-- STEP 13 :- UPDATE CITY (INDORE)

UPDATE Hostel_Table
SET City = 'Indore'
WHERE Hostel_Id = 305;

SELECT * FROM Hostel_Table;


-- STEP 14 :- UPDATE CITY (MUMBAI)

UPDATE Hostel_Table
SET City = 'Mumbai'
WHERE Hostel_Id = 303;

SELECT * FROM Hostel_Table;


-- STEP 15 :- UPDATE CITY (DELHI)

UPDATE Hostel_Table
SET City = 'Delhi'
WHERE Hostel_Id = 301;

SELECT * FROM Hostel_Table;


-- STEP 16 :- RENAME COLUMN AGE TO STUDENT_AGE

ALTER TABLE Hostel_Table
RENAME COLUMN Age TO Student_Age;

SELECT * FROM Hostel_Table;


-- STEP 17 :- RENAME COLUMN ROOM_NUMBER TO HOSTEL_ROOM_NUMBER

ALTER TABLE Hostel_Table
RENAME COLUMN Room_Number TO Hostel_Room_Number;

SELECT * FROM Hostel_Table;


-- STEP 18 :- RENAME COLUMN FEES TO HOSTEL_FEES

ALTER TABLE Hostel_Table
RENAME COLUMN Fees TO Hostel_Fees;

SELECT * FROM Hostel_Table;


-- STEP 19 :- ALTER COLUMN STUDENT_NAME DATA TYPE

ALTER TABLE Hostel_Table
ALTER COLUMN Student_Name TYPE VARCHAR(100);

SELECT * FROM Hostel_Table;


-- STEP 20 :- ALTER COLUMN CITY DATA TYPE

ALTER TABLE Hostel_Table
ALTER COLUMN City TYPE VARCHAR(100);

SELECT * FROM Hostel_Table;


-- STEP 21 :- DROP CITY COLUMN

ALTER TABLE Hostel_Table
DROP COLUMN City;

SELECT * FROM Hostel_Table;


-- STEP 22 :- RENAME TABLE

ALTER TABLE Hostel_Table
RENAME TO Hostel_Details;

SELECT * FROM Hostel_Details;


-- STEP 23 :- TRUNCATE TABLE

TRUNCATE TABLE Hostel_Details;

SELECT * FROM Hostel_Details;


-- STEP 24 :- DROP TABLE

DROP TABLE Hostel_Details;


-- =====================================================
-- END OF HOSTEL TABLE EXAMPLE
-- =====================================================

-- ____________________________________________________________________________________________________________________

-- =====================================================
-- Example 19 :- ISSUED BOOKS TABLE
-- DDL AND DML COMMANDS
-- =====================================================


-- =====================================================
-- STEP 1 :- CREATE ISSUED_BOOKS TABLE (DDL)
-- =====================================================

CREATE TABLE issued_books(
    issue_id INT PRIMARY KEY,
    book_id INT,
    student_name VARCHAR(50),
    return_date DATE,
    status VARCHAR(50)
);

-- PRIMARY KEY :- issue_id
-- CANDIDATE KEY :- issue_id
-- issue_id uniquely identifies each issued book record.

-- DISPLAY ALL RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 2 :- INSERT DATA INTO ISSUED_BOOKS TABLE (DML)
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
-- STEP 3 :- UPDATE STUDENT NAME (DML)
-- =====================================================

UPDATE issued_books
SET student_name = 'Diya Patel'
WHERE issue_id = 2;

-- DISPLAY UPDATED RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 4 :- UPDATE RETURN DATE (DML)
-- =====================================================

UPDATE issued_books
SET return_date = '2026-12-04'
WHERE issue_id = 1;

-- DISPLAY UPDATED RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 5 :- UPDATE STATUS (DML)
-- =====================================================

UPDATE issued_books
SET status = 'Issued'
WHERE issue_id = 2;

-- DISPLAY UPDATED RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 6 :- DELETE RECORD (DML)
-- =====================================================

DELETE FROM issued_books
WHERE issue_id = 1;

-- DISPLAY REMAINING RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 7 :- ADD NEW COLUMN (DDL)
-- =====================================================

ALTER TABLE issued_books
ADD COLUMN copies_available INT;

-- DISPLAY ALL RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 8 :- UPDATE COPIES AVAILABLE (DML)
-- =====================================================

UPDATE issued_books
SET copies_available = 10
WHERE issue_id = 2;

UPDATE issued_books
SET copies_available = 13
WHERE issue_id = 3;

UPDATE issued_books
SET copies_available = 15
WHERE issue_id = 4;

UPDATE issued_books
SET copies_available = 18
WHERE issue_id = 5;

-- DISPLAY UPDATED RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 9 :- RENAME COLUMN (DDL)
-- =====================================================

ALTER TABLE issued_books
RENAME COLUMN student_name TO name;

-- DISPLAY ALL RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 10 :- MODIFY COLUMN DATA TYPE (DDL)
-- =====================================================

ALTER TABLE issued_books
ALTER COLUMN status TYPE VARCHAR(100);

-- DISPLAY ALL RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 11 :- DROP COLUMN (DDL)
-- =====================================================

ALTER TABLE issued_books
DROP COLUMN copies_available;

-- DISPLAY ALL RECORDS

SELECT * FROM issued_books;


-- =====================================================
-- STEP 12 :- RENAME TABLE (DDL)
-- =====================================================

ALTER TABLE issued_books
RENAME TO issued_books_details;

-- DISPLAY ALL RECORDS

SELECT * FROM issued_books_details;


-- =====================================================
-- STEP 13 :- TRUNCATE TABLE (DDL)
-- =====================================================

TRUNCATE TABLE issued_books_details;

-- DISPLAY ALL RECORDS
-- TABLE STRUCTURE REMAINS BUT ALL RECORDS ARE DELETED.

SELECT * FROM issued_books_details;


-- =====================================================
-- STEP 14 :- DROP TABLE (DDL)
-- =====================================================

DROP TABLE issued_books_details;

-- TABLE DELETED SUCCESSFULLY
-- TABLE STRUCTURE AND DATA BOTH ARE DELETED.


-- =====================================================
-- END OF ISSUED_BOOKS TABLE PROJECT
-- =====================================================
-- __________________________________________________________________________________________________________
