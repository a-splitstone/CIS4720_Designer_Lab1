/* ==========================================================================
   design_lab1_starter.sql
   CIS 4720 Database Management and SQL
   Design Lab 1, From a Spreadsheet to Tables

   WHAT THIS FILE IS
   The campus tutoring center keeps its records in a spreadsheet. This file
   loads that spreadsheet into a table called tutoring_sheet, exactly as the
   center keeps it, and has a numbered heading for every step of the lab.

   HOW TO RUN IT
   One statement at a time. Put the cursor on it and press Ctrl + E twice.

   LABELING AND COMMENTING IS REQUIRED
   Above every statement you write, put a short comment in your own words
   saying what it does. Some steps also ask you to answer a question in a
   comment. The comments are graded.
   ========================================================================== */


-- =================================================================
-- SETUP. Run these three first, one at a time, while you are still
-- connected to information_schema.
-- =================================================================

-- every schema on this server. tutoring_db will not be in the list yet.
show databases;
drop database if exists tutoring_db;
-- make yours. IF NOT EXISTS means it is safe to run twice.
create database if not exists tutoring_db;

-- switch into it, so everything below lands in the right place.
use tutoring_db;

-- ======================================================================
-- THE SPREADSHEET. One row per tutoring session. Look at the students
-- column: every student who came is crammed into one cell.
-- ======================================================================

CREATE TABLE if not exists tutoring_sheet (
    session_id   INT,
    session_date DATE,
    room         VARCHAR(10),
    tutor_id     INT,
    tutor_name   VARCHAR(40),
    tutor_email  VARCHAR(60),
    course_code  VARCHAR(10),
    course_title VARCHAR(40),
    students     VARCHAR(200)
);
INSERT INTO tutoring_sheet VALUES (101, '2026-09-08', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'CIS 2000', 'Information Systems', '1001 Ana Lopez (CIS), 1003 Chloe Nguyen (CIS)');
INSERT INTO tutoring_sheet VALUES (102, '2026-09-08', 'LIB 112', 502, 'Omar Haddad', 'omar.haddad@tutor.edu', 'ACC 2100', 'Financial Accounting', '1002 Ben Ortiz (Accounting)');
INSERT INTO tutoring_sheet VALUES (103, '2026-09-10', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'MATH 1600', 'Statistics', '1001 Ana Lopez (CIS), 1004 Dev Patel (Biology), 1005 Elena Ruiz (Undeclared)');
INSERT INTO tutoring_sheet VALUES (104, '2026-09-15', 'LIB 112', 502, 'Omar Haddad', 'omar.haddad@tutor.edu', 'ACC 2100', 'Financial Accounting', '1002 Ben Ortiz (Accounting), 1005 Elena Ruiz (Undeclared)');
INSERT INTO tutoring_sheet VALUES (105, '2026-09-17', 'LIB 110', 503, 'Priya Shah', 'priya.shah@tutor.edu', 'CIS 2000', 'Information Systems', '1003 Chloe Nguyen (CIS), 1004 Dev Patel (Biology)');
INSERT INTO tutoring_sheet VALUES (106, '2026-09-22', 'LIB 114', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'CIS 2000', 'Information Systems', '1001 Ana Lopez (CIS)');

-- CHECK. Six rows, sessions 101 to 106.
SELECT * FROM tutoring_sheet;


-- ######################################################################
-- YOUR DESIGN LAB 1 WORK STARTS BELOW THIS LINE
--
-- LABELING AND COMMENTING IS REQUIRED. It is worth a full point.
-- ######################################################################


-- =================================================================
-- STEP 3. Ask the spreadsheet two questions
--
-- Copy the queries from the handout. Answer the question in a comment.
-- =================================================================

-- how many sessions did Ana come to? search inside the text
SELECT COUNT(*) FROM tutoring_sheet WHERE students LIKE '%Ana Lopez%';
-- how many student visits were there in total?
SELECT COUNT(*) FROM tutoring_sheet;


-- =================================================================
-- STEP 4. First normal form, one value per cell
--
-- Write the CREATE TABLE. Then run the DATA FOR STEP 4 block below it.
-- =================================================================

-- create a table with with session_id and student_id as the primary key, and one row per student per session

CREATE TABLE if not exists tutoring_1nf (
    session_id   INT NOT NULL,
    session_date DATE,
    room         VARCHAR(10),
    tutor_id     INT,
    tutor_name   VARCHAR(40),
    tutor_email  VARCHAR(60),
    course_code  VARCHAR(10),
    course_title VARCHAR(40),
    student_id   INT NOT NULL,
    student_name VARCHAR(40),
    student_major VARCHAR(30),
    rating        INT CHECK (rating BETWEEN 1 AND 5),
    PRIMARY KEY (session_id, student_id)
);
show full tables;
-- ----------------------------------------------------------------------
-- DATA FOR STEP 4. Run these eleven INSERTs AFTER your CREATE TABLE for
-- tutoring_1nf. They only work if your columns are in the same order as
-- the table in the handout. One row per student per session.
-- ----------------------------------------------------------------------

INSERT INTO tutoring_1nf VALUES (101, '2026-09-08', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'CIS 2000', 'Information Systems', 1001, 'Ana Lopez', 'CIS', 5);
INSERT INTO tutoring_1nf VALUES (101, '2026-09-08', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'CIS 2000', 'Information Systems', 1003, 'Chloe Nguyen', 'CIS', 4);
INSERT INTO tutoring_1nf VALUES (102, '2026-09-08', 'LIB 112', 502, 'Omar Haddad', 'omar.haddad@tutor.edu', 'ACC 2100', 'Financial Accounting', 1002, 'Ben Ortiz', 'Accounting', 3);
INSERT INTO tutoring_1nf VALUES (103, '2026-09-10', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'MATH 1600', 'Statistics', 1001, 'Ana Lopez', 'CIS', 4);
INSERT INTO tutoring_1nf VALUES (103, '2026-09-10', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'MATH 1600', 'Statistics', 1004, 'Dev Patel', 'Biology', 5);
INSERT INTO tutoring_1nf VALUES (103, '2026-09-10', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'MATH 1600', 'Statistics', 1005, 'Elena Ruiz', 'Undeclared', 2);
INSERT INTO tutoring_1nf VALUES (104, '2026-09-15', 'LIB 112', 502, 'Omar Haddad', 'omar.haddad@tutor.edu', 'ACC 2100', 'Financial Accounting', 1002, 'Ben Ortiz', 'Accounting', 4);
INSERT INTO tutoring_1nf VALUES (104, '2026-09-15', 'LIB 112', 502, 'Omar Haddad', 'omar.haddad@tutor.edu', 'ACC 2100', 'Financial Accounting', 1005, 'Elena Ruiz', 'Undeclared', 3);
INSERT INTO tutoring_1nf VALUES (105, '2026-09-17', 'LIB 110', 503, 'Priya Shah', 'priya.shah@tutor.edu', 'CIS 2000', 'Information Systems', 1003, 'Chloe Nguyen', 'CIS', 5);
INSERT INTO tutoring_1nf VALUES (105, '2026-09-17', 'LIB 110', 503, 'Priya Shah', 'priya.shah@tutor.edu', 'CIS 2000', 'Information Systems', 1004, 'Dev Patel', 'Biology', 4);
INSERT INTO tutoring_1nf VALUES (106, '2026-09-22', 'LIB 114', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'CIS 2000', 'Information Systems', 1001, 'Ana Lopez', 'CIS', 5);

-- counts all the inserts into the table. Then takes the student name and counts as sessions
-- groups by student name and orders by that
SELECT * from tutoring_1nf;
SELECT student_name, count(*) AS sessions
FROM tutoring_1nf
GROUP BY student_name
ORDER BY student_name;
-- =================================================================
-- STEP 5. Make a copy to break
-- =================================================================

-- create a copy of the tutoring_1nf table
CREATE table anomaly_copy AS
SELECT * FROM tutoring_1nf;

-- checks copy has 11 rows
SELECT COUNT(*) FROM anomaly_copy;


-- =================================================================
-- STEP 6. The update problem
--
-- Copy the UPDATE from the handout. Answer the question in a comment.
-- =================================================================

-- update Maya's email, but only where session 101 is
UPDATE anomaly_copy
SET tutor_email = 'maya.chen@campus.edu'
WHERE session_id = 101;
-- what does the database now say her email is?
SELECT DISTINCT tutor_id, tutor_name, tutor_email
FROM anomaly_copy
WHERE tutor_id = 501;

-- her email exists in multiple instance but only one is changed where session_id =

-- =================================================================
-- STEP 7. The insert problem
--
-- Write the INSERT. Copy the error into a comment.
-- =================================================================

-- session_id doesn't have the default variable. session_id and student_id for the key so both
-- are needed.
-- INSERT INTO anomaly_copy (course_code, course_title) VALUES ("CIS 4720", "Database Management");


-- =================================================================
-- STEP 8. The delete problem
--
-- Write the DELETE and the check. Answer the question in a comment.
-- =================================================================

-- session 103 was a mistake and this deletes it
DELETE FROM anomaly_copy where session_id = 103;

-- this shows that it was deleted
SELECT DISTINCT course_code, course_title
FROM anomaly_copy
ORDER BY course_code;


-- =================================================================
-- STEP 9. Find the dependencies, and design third normal form
--
-- Answer in comments. Use the template in the handout.
-- =================================================================

-- student_id determines the student name so each student_id has a distinct
-- name and each student has a distinct major
-- each student_id has exactly one name and one major. every count is 1
SELECT student_id,
COUNT(DISTINCT student_name) AS names,
COUNT(DISTINCT student_major) AS majors
FROM tutoring_1nf
GROUP BY student_id;

/* The key is student_id and session_id
Column          Determined              by Kind
session_date    session_id              Partial: needs only part of the key
tutor_name      tutor_id                Transitive: session_id determines tutor_id, which determines tutor_name
room            session_id              Partial
tutor_id        session_id              Partial
tutor_email     tutor_id                Transitive: session_id, then tutor_id
course_code     session_id              Partial
course_title    course_code             Transitive_id: session, then course_code
student_name    student_id              Partial
student_major   student_id              Partial
rating          session_id, student_id  Full: a fact about one student in one session
*/

/*
3NF design. The 2nf session table still has transitive dependencies:
tutor_name and titor_email depend on tutor_id, and course_title depends
on course_code. Move them out:
TUTOR   key tutor_id    tutor_name, tutor_email
COURSE  key course_code course_title
SESSIOn key session_id  session_date, room, tutor_id, course_code
tutor_id and couse_code stay in SESSION as foreign keys. With STUDENT and ATTENDACE from the 2nf step that makes five tables:
STUDENT, TUTOR, COUSRSE
*/
-- =================================================================
-- STEP 10. Build the five tables
--
-- Order matters: a table that is pointed at must exist first.
-- =================================================================
-- one row per student. student_id is the key
CREATE TABLE student (
student_id INT PRIMARY KEY,
student_name VARCHAR(40) NOT NULL,
student_major VARCHAR(30)
);

-- one row per tutor, the eail can't be shared
CREATE TABLE tutor (
    tutor_id    INT PRIMARY KEY,
    tutor_name  VARCHAR(40) NOT NULL,
    tutor_email VARCHAR(60) UNIQUE
);

-- one row per course
CREATE TABLE course (
    course_code VARCHAR(10) PRIMARY KEY,
    course_title    VARCHAR(40) NOT NULL
);

-- one row per session that points at the tutor and course
CREATE TABLE session ( 
    session_id  INT PRIMARY KEY,
    session_date    DATE NOT NULL,
    room    VARCHAR(10),
    tutor_id    INT NOT NULL,
    course_code VARCHAR(10) NOT NULL,
    FOREIGN KEY (tutor_id) REFERENCES tutor(tutor_id),
    FOREIGN KEY (course_code) REFERENCES course(course_code)
);

-- the bridge, not to Terebitha, but between students and sessions. The key connects

CREATE TABLE attendance(
    session_id  INT NOT NULL,
    student_id  INT NOT NULL,
    rating  INT,
    PRIMARY KEY (session_id, student_id),
    FOREIGN KEY (session_id) REFERENCES session(session_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);

show full tables;

-- =================================================================
-- STEP 11. Load the five tables from tutoring_1nf
-- =================================================================

-- each table loaded from tutoring_1nf. DISTINCT removes repeats
-- INSERT can take its rows from a SELECT instead of a VALUES list

INSERT INTO student (student_id, student_name, student_major)
SELECT DISTINCT student_id, student_name, student_major
FROM tutoring_1nf;

-- returns 5 rows
SELECT * 
FROM student;

INSERT INTO tutor (tutor_id, tutor_name, tutor_email)
SELECT DISTINCT tutor_id, tutor_name, tutor_email
FROM tutoring_1nf;

-- I am just putting these for me so I can see before and after
-- returns 3 rows
SELECT *
FROM tutor;

INSERT INTO course (course_code, course_title)
SELECT DISTINCT course_code, course_title
FROM tutoring_1nf;
-- returns 3 rows
SELECT *
FROM course;

-- WHY is session colored differently that course or tutor above????
INSERT INTO session (session_id, session_date, room, tutor_id, course_code)
SELECT DISTINCT session_id, session_date, room, tutor_id, course_code
FROM tutoring_1nf;
-- returns 6 rows
SELECT *
FROM session;

-- no DISTINCT NEEDED
INSERT INTO attendance (session_id, student_id, rating)
SELECT session_id, student_id, rating
FROM tutoring_1nf;

SELECT *
FROM attendance;
-- =================================================================
-- STEP 12. Put the spreadsheet back together
--
-- Copy the view and the check from the handout.
-- =================================================================

-- the five tables joined back into the 1NF shape
CREATE VIEW tutoring_rebuilt AS
SELECT se.session_id, se.session_date, se.room,
t.tutor_id, t.tutor_name, t.tutor_email,
c.course_code, c.course_title,
st.student_id, st.student_name, st.student_major,
a.rating
FROM attendance a
JOIN session se ON a.session_id = se.session_id
JOIN tutor t ON se.tutor_id = t.tutor_id
JOIN course c ON se.course_code = c.course_code
JOIN student st ON a.student_id = st.student_id;
-- how many rows match tutoring_1nf on every column? 11
SELECT COUNT(*)
FROM tutoring_1nf o
JOIN tutoring_rebuilt r
ON o.session_id = r.session_id AND o.student_id = r.student_id
WHERE o.session_date = r.session_date AND o.room = r.room
AND o.tutor_email = r.tutor_email AND o.course_title = r.course_title
AND o.student_name = r.student_name AND o.student_major = r.student_major
AND o.rating = r.rating;

SELECT * FROM tutoring_rebuilt;
-- =================================================================
-- STEP 13. Show the three problems are gone
-- =================================================================

-- updates maya's email in the tutor table. one row changes in tutor table and the rebuilt
-- show the new email
UPDATE tutor 
SET tutor_email = 'maya.chen@campus.edu' 
WHERE tutor_id = 501;
-- check maya's email i nthe rebuilt view

SELECT DISTINCT tutor_email
FROM tutoring_rebuilt
WHERE tutor_id = 501;

-- a new course can be added without a tutoring session because courses are stored in
-- their own table
INSERT INTO course (course_code, course_title) VALUES ("CIS 4720", "Database Management");

-- cannot delete or update a parent row: a fk contraint fails
-- DELETE FROM session where session_id = 103;
-- =================================================================
-- STEP 14 and 15. Push to GitHub and submit the URL
--
-- Nothing to write here. Follow the handout.
-- =================================================================

-- your comment goes here
-- your statements go here

-- Check whether session 103 still exists in the copy.

-- Check the number of records created by the full lab.
-- Verify the final changes in the test database.
