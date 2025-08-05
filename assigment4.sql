Create database assigment4project

use assigment4project

---1 .  Students table

CREATE TABLE students (
    studentId INT PRIMARY KEY,
    name VARCHAR(50),
    surname VARCHAR(50),
    birthdate DATE,
    gender VARCHAR(10),
    class VARCHAR(10),
    point INT);

----2. Authors Table

CREATE TABLE authors (
    authorId INT PRIMARY KEY,
    name VARCHAR(50),
    surname VARCHAR(50));

	
3---types table
CREATE TABLE types (
    typeId INT PRIMARY KEY,
    name VARCHAR(50));

4--books table (references authors and types)

CREATE TABLE books (
    bookId INT PRIMARY KEY,
    name VARCHAR(100),
    pagecount INT,
    point INT,
    authorId INT,
    typeId INT,
    FOREIGN KEY (authorId) REFERENCES authors(authorId),
    FOREIGN KEY (typeId) REFERENCES types(typeId));

-- 5. borrows table (references students and books)
CREATE TABLE borrows (
    borrowId INT PRIMARY KEY,
    studentId INT,  
    bookId INT,
    takenDate DATE,
    broughtDate DATE,
    FOREIGN KEY (studentId) REFERENCES students(studentId),
    FOREIGN KEY (bookId) REFERENCES books(bookId));

INSERT INTO students (studentId, name, surname, birthdate, gender, class, point) VALUES
(1, 'John', 'Doe', '2005-01-15', 'M', '10A', 85),
(2, 'Jane', 'Smith', '2006-03-22', 'F', '10B', 90),
(3, 'Alice', 'Johnson', '2005-07-12', 'F', '10A', 88),
(4, 'Bob', 'Brown', '2006-11-30', 'M', '10C', 76),
(5, 'Charlie', 'Davis', '2005-05-05', 'M', '10B', 92),
(6, 'Diana', 'Miller', '2006-06-25', 'F', '10C', 81),
(7, 'Eve', 'Wilson', '2005-09-18', 'F', '10A', 87),
(8, 'Frank', 'Moore', '2006-12-02', 'M', '10B', 80);
INSERT INTO students (studentId, name, surname, birthdate, gender, class, point) VALUES
(9, 'Grace', 'Taylor', '2005-04-17', 'F', '10C', 83),
(10, 'Hank', 'Anderson', '2006-10-20', 'M', '10A', 78);


--Authors Table
INSERT INTO authors (authorId, name, surname) VALUES
(1, 'F. Scott', 'Fitzgerald'),
(2, 'Harper', 'Lee'),
(3, 'George', 'Orwell'),
(4, 'Jane', 'Austen'),
(5, 'J.D.', 'Salinger'),
(6, 'J.R.R.', 'Tolkien'),
(7, 'Herman', 'Melville'),
(8, 'Leo', 'Tolstoy'),
(9, 'James', 'Joyce'),
(10, 'Homer', '');

--Types Table
INSERT INTO types (typeId, name) VALUES
(1, 'Fiction'),
(2, 'Classic'),
(3, 'Dystopian'),
(4, 'Literature'),
(5, 'Fantasy'),
(6, 'Adventure'),
(7, 'Historical Fiction'),
(8, 'Science Fiction'),
(9, 'Mythology'),
(10, 'Philosophy');

--Books Table
INSERT INTO books (bookId, name, pagecount, point,
authorId, typeId) VALUES
(1, 'The Great Gatsby', 180, 95, 1, 1),
(2, 'To Kill a Mockingbird', 281, 90, 2, 2),
(3, '1984', 328, 88, 3, 3),
(4, 'Pride and Prejudice', 279, 93, 4, 4),
(5, 'The Catcher in the Rye', 214, 85, 5, 1),
(6, 'The Hobbit', 310, 91, 6, 2),
(7, 'Moby-Dick', 635, 80, 7, 3),
(8, 'War and Peace', 1225, 92, 8, 4),
(9, 'Ulysses', 730, 89, 9, 1),
(10, 'The Odyssey', 541, 87, 10, 2);

--Borrows Table
INSERT INTO borrows (borrowId, studentId, bookId,
takenDate, broughtDate) VALUES
(1, 1, 3, '2024-01-10', '2024-01-20'),
(2, 2, 5, '2024-01-12', '2024-01-22'),
(3, 3, 7, '2024-01-15', '2024-01-25'),
(4, 4, 2, '2024-01-18', '2024-01-28'),
(5, 5, 1, '2024-01-20', '2024-01-30'),
(6, 6, 4, '2024-01-22', '2024-02-01'),
(7, 7, 6, '2024-01-24', '2024-02-03'),
(8, 8, 8, '2024-01-26', '2024-02-05'),
(9, 9, 10, '2024-01-28', '2024-02-07'),
(10, 10, 9, '2024-01-30', '2024-02-09');

/* the order of creating tables in SQL is important when ywe're working with foreign keys and table relationships.
1. students
No dependencies It's a standalone table. So we can create this first.

2. authors
No dependencies No foreign key in this table. We can safely create this next.

3. types
No dependencies,No foreign key in this table either, Safe to create before other dependent tables.

4.Books
Depends on: authors and types ,It has authorId → references authors
It has typeId → references types
we must create authors and types before books.
So books comes after them

5. borrows
Depends on: students and books
It has studentId → references students
It has bookId → references books
we must create students and books before borrows.
So borrows is created last.

Use the foreign key dependency rule:
A table must be created after any tables it references via foreign keys*/


--Example 1: List all the records in the student table
SELECT * FROM students;

--Example 2: List the name surname and class of the student in the student table
SELECT name, surname, class FROM students;

--Example 3: List the gender Female (F) records in the student table
SELECT * FROM students
WHERE gender = 'F';

--Example 4 : List the names of each class in the way of being seen once in the student table?
( List each unique class only once)

SELECT DISTINCT class FROM students;


--Example 5: List the students with Female gender and the class 10A in the student table
SELECT * FROM students
WHERE gender = 'F' AND class = '10A';


--Example 6: List the names, surnames and classes of the students in the class 10A or 10B in the student table

SELECT name, surname, class FROM students
WHERE class IN ('10A', '10B');

--Example 7: List the students name surname and school number in the student table

SELECT name, surname, studentId AS school_number FROM students;

--Example 8: List the students name and surname by combining them as name surname in the student table

SELECT CONCAT(name, ' ', surname) AS full_name FROM students;


or SELECT name + ' ' + surname AS full_name FROM students;

--Example 9: List the students with the names starting with “A” letter in the student table

SELECT * FROM students
WHERE name LIKE 'A%';

--Example 10: List the book names and pages count with number of pages between 50 and 200 in the book table
SELECT name, pagecount FROM books
WHERE pagecount BETWEEN 50 AND 200;

--Example 11: List the students with names Emma Sophia and Robert in the student table

SELECT * FROM students
WHERE name IN ('Doe', 'Brown', 'Davis')

--Example 12: List the students with names starting with A D and K in the student table

SELECT * FROM students
WHERE name LIKE 'A%' OR name LIKE 'D%' OR name LIKE 'K%';

--Example 13: List the names surnames classes and genders of males in 10c or females in 10B in the student table

SELECT name, surname, class, gender FROM students
WHERE (gender = 'M' AND class = '10c') OR (gender = 'F' AND class = '10B');

--Example 14: List the males whose classes are 10A or 10B

SELECT * FROM students
WHERE gender = 'M' AND class IN ('10A', '10B');

--Example 15: List the students with birth year 2006 in the student table

SELECT * FROM students
WHERE YEAR(birthdate) = 2006;

--Example 16: List the female students with student numbers between 5 and 9

SELECT * FROM students
WHERE gender = 'F' AND studentId BETWEEN 5 AND 9;


--Example 17: List the students according to their names

SELECT * FROM students
ORDER BY name;

--Example 18: List the students by names for those with same names. List them by their surnames

SELECT * FROM students
ORDER BY name, surname;

--Example 19: List the students in 10A by decreasing school numbers

SELECT * FROM students
WHERE class = '10A'
ORDER BY studentId DESC;


--Example 20: List the first 10 records in the student chart

SELECT TOP 10 * FROM students;

--Example 21: List the first 10 records name surname and date of birth information in the student table
SELECT TOP 10 name, surname, birthdate FROM students;

--Example 22: List the book with the most page number
SELECT TOP 1 name, pagecount FROM books
ORDER BY pagecount DESC;

--Example 23: List the youngest student in the student table
SELECT TOP 1 * FROM students
ORDER BY birthdate DESC;

--Example 24: List the oldest student in the 10A class
SELECT TOP 1 * FROM students
WHERE class = '10A'
ORDER BY birthdate ASC;

--Example 25: List the books with the second letter N
SELECT * FROM books
WHERE name LIKE '_N%';

--Example 26: List the students by grouping according to their classes

SELECT class, COUNT(*) AS total_students
FROM students
GROUP BY class;

--Example 27: List the students to be different in each questioning randomly

(different each time)

SELECT * FROM students
ORDER BY NEWID();

/*ORDER BY NEWID() randomizes the rows.
NEWID() is a SQL Server function that generates a unique identifier (GUID).
Since it returns a different random value for each row, ordering by it shuffles the result.
So the rows are shown in different order each time you run the query.*/

--Example 28: Pick a random student from student table
SELECT TOP 1 * FROM students
ORDER BY NEWID();

/*
TOP 1 means: show only the first row.
ORDER BY NEWID() means: shuffle the rows randomly.
So this query returns just one random student.
Why TOP 1 + NEWID()?
we randomize the list using NEWID() and then pick the first one using TOP 1. That’s how you get a random row.*/

--Example 29: Bring some random student’s name , surname and number from class 10A
SELECT TOP 1 name, surname, studentId FROM students
WHERE class = '10A'
ORDER BY NEWID();

/*It first filters students from class 10Math.
Then it randomizes using ORDER BY NEWID().
Then it picks just one using TOP 1.
we are randomly picking one student only from class 10Math.*/

--Example 30: Add the writer named Smith Allen to the authors table
INSERT INTO authors (authorId, name, surname)
VALUES (101, 'Smith', 'Allen');

--Example 31: Add the genre of biography to the genre table

INSERT INTO types (typeId, name)
VALUES (201, 'Biography');

/*Example 32: Add 10Math Class male named Thomas
 Nelson , 9Bio class female named Sally Allen and
11His Class female named Linda Sandra in one
question*/

INSERT INTO students (studentId, name, surname, birthdate, gender, class, point) VALUES
(11, 'Thomas', 'Nelson', '2005-03-15', 'M', '10A', 80),
(12, 'Sally', 'Allen', '2006-08-22', 'F', '9B', 85),
(13, 'Linda', 'Sandra', '2004-12-01', 'F', '11C', 90);


/*Example 33: Add a random student in the students
chart to the writers chart as an authors*/

INSERT INTO authors (authorId, name, surname)
SELECT TOP 1 studentId, name, surname FROM students
ORDER BY NEWID();

/*SELECT TOP 1 ... FROM students ORDER BY NEWID() picks one random student.
Then INSERT INTO authors (...) takes that random student and adds them into the authors table.
 In this case:
studentId becomes authorId
name and surname stay the same*/

NEWID()	----Generates a new random GUID (unique ID) for each row. Used to randomize order.
TOP 1	-----Limits result to the first row. When used after ORDER BY NEWID(), this gives you a random row.


--Example 34: Add students with student numbers between 10 and 30 as authors
INSERT INTO authors (authorId, name, surname)
SELECT studentId, name, surname FROM students
WHERE studentId BETWEEN 10 AND 30
AND studentId NOT IN (SELECT authorId FROM authors);

/*Example 35: Add the writer named Cindy Brown and make him write his writer number (Note: The last
increased rate in automatic enhancing is hold in
@@IDENTITY factor)*/

INSERT INTO authors (name, surname)
VALUES ('Cindy', 'Brown');

SELECT @@IDENTITY AS LastInsertedAuthorId;

/*First, we insert a new author (Cindy Brown).
Then, we use @@IDENTITY to get the last inserted identity value (i.e. the authorId just created).
This only works if authorId is an IDENTITY column (auto-incrementing).*/


--Example 36: Change the class of the student whose school number is 3 from 10A to 10B

UPDATE students
SET class = '10A'
WHERE studentId = 3 AND class = '10B';

--Example 37: Transfer all the students in 9Math Class to 10Math Class

update students 
set class='10A' where
class='9A'


/*Example 38: Increase all of the students’ scoreby 5 points
NOTE 1: The most important thing in delete
interrrogation is the part of condition.If the
condition isn’t written, all records are
included to the cleaning process..
NOT 2: TRUNCATE TABLE instruction will be given
at the end of interrogation. (It is used for
empting the table TRUNCATE TABLE TABLE NAME)*/

UPDATE students
SET point = point + 5;


--Example 39: Delete the author #25

DELETE FROM authors
WHERE authorId = 25;

--Example 40: List the students whose birth dates are null

SELECT * FROM students
WHERE birthdate IS NULL;

--Example 41: List the name ,surname and the dates of received books of the student

SELECT 
    s.name,
    s.surname,
    b.takenDate
FROM 
    students s
JOIN 
    borrows b ON s.studentId = b.studentId;


select * from students
select * from authors
select * from types
select * from books
select * from borrows
select * from  students