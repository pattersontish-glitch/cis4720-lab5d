/* ==========================================================================
   student_practice.sql
   CIS 4720 Database Management and SQL
   In Class Lab 5d

   WHAT THIS FILE IS
   Your working file for Lab 5d. The first two statements are written for
   you. Everything from Step 1 down is yours to write, under the heading
   that is already there for each step.

   HOW TO USE IT
   Run one statement at a time. Put the cursor on it and press Ctrl + E
   twice, or right click and choose Run Current Query. Do not run the whole
   file in one go, because Step 8 creates a function and that step has to be
   run as a single block on its own.

   LABELING AND COMMENTING IS REQUIRED
   Above every statement you write, put a short comment in your own words
   saying what it does. The headings below are already numbered, so keep
   your work underneath the right one. The comments are graded.
   ========================================================================== */


-- =================================================================
-- SETUP. Run these two first, in this order
-- =================================================================

-- Every schema on this server. Look for cis_students_db afterwards.
show databases;

-- Make the schema for this lab. IF NOT EXISTS means it is safe to run
-- twice, and it will not complain if you already made it.

create database if not exists cis_students_db;


-- =================================================================
-- POINT YOURSELF AT THE NEW SCHEMA
-- =================================================================

-- Everything below has to land in cis_students_db, not in the schema you
-- connected to. This line switches the session over.
--
-- IMPORTANT: if your tables keep appearing in the wrong place, your tool
-- is opening a new connection for each statement and this line is being
-- forgotten. Step 3 of the lab tells you how to fix that for good by
-- adding a second SQLTools connection that points at cis_students_db.
use cis_students_db;


-- ######################################################################
-- YOUR WORK STARTS BELOW THIS LINE
--
-- You write the SQL for Steps 1 through 7 yourself. The handout gives you
-- the specification, the data and the result you should get.
--
-- Steps 8, 9 and 10 are printed in the handout for you to copy, because
-- you have not written a function or a trigger before.
--
-- Everything in this file runs in VS Code, including the function and
-- the triggers. Run one statement at a time: put the cursor on it and
-- press Ctrl + E twice, or select it and run the selection.
-- ######################################################################


-- =================================================================
-- STEP 1. Create the students table, then describe it
-- =================================================================
-- create the students table with student_id as primary key, first_name and last_name as required fields, and gpa as a float
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(40) NOT NULL,
    last_name VARCHAR(40) NOT NULL,
    gpa FLOAT(4,2)
);
--  confirm the table was created correctly 
DESCRIBE STUDENTS;
-- =================================================================
-- STEP 2. Insert four rows using NULL for student_id and gpa
-- =================================================================

insert into students (student_id, first_name, last_name, gpa) values (NULL, 'Jenna', 'Wilson', NULL);
insert into students (student_id, first_name, last_name, gpa) values (NULL, 'Robert', 'Reese', NULL);
insert INTO students (student_id, first_name, last_name, gpa) values (NULL, 'Maria Elena', 'Jimenez', NULL);
insert INTO students (student_id, first_name, last_name, gpa) values (NULL, 'Inder', 'Singh', NULL);

select last_insert_id();
 
select * from students;
-- =================================================================
-- STEP 3. Insert two more rows, naming the columns first
-- =================================================================

insert into students (first_name, last_name) values ('Rita', 'Nunez');
insert into students (first_name, last_name) values ('James', 'Toor');

select last_insert_id();

-- =================================================================
-- STEP 4. Delete James Toor
-- =================================================================
-- Delete last insert_id() from students table  
Select last_insert_id();
Delete from students where student_id = last_insert_id() 
-- Confirm changes.
select * from students;
-- =================================================================
-- STEP 5. Create the test_scores table
-- =================================================================

Create table test_scores (
    test_score_id INT AUTO_INCREMENT PRIMARY KEY,
    test_name Varchar(20) NOT NULL,
    student_id INT NOT NULL,
    score FLOAT,
FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- =================================================================
-- STEP 6. Insert the ten test score rows
-- =================================================================
-- insert ten rows into test_scores table with test_score_id as primary key, test_name, student_id as foreign key, and score
INSERT INTO test_scores (test_score_id, test_name, student_id, score) 
    VALUES (NULL, 'Quiz 1', 1, 90);
INSERT INTO test_scores (test_score_id, test_name, student_id, score) 
    VALUES (NULL, 'Quiz 1', 2, 80);
INSERT INTO test_scores (test_score_id, test_name, student_id, score)
    VALUES (NULL, 'Quiz 1', 3, 95);
INSERT INTO test_scores (test_score_id, test_name, student_id, score)
    VALUES (NULL, 'Quiz 2', 4, 91);
INSERT INTO test_scores (test_score_id, test_name, student_id, score)
    VALUES (NULL, 'Quiz 3', 2, 95);
INSERT INTO test_scores (test_score_id, test_name, student_id, score)
    VALUES (NULL, 'Quiz 3', 3, 94);
INSERT INTO test_scores (test_score_id, test_name, student_id, score)
    VALUES (NULL, 'Quiz 2', 1, 80);
INSERT INTO test_scores (test_score_id, test_name, student_id, score)
    VALUES (NULL, 'Quiz 2', 2, 72);
INSERT INTO test_scores (test_score_id, test_name, student_id, score)
    VALUES (NULL, 'Quiz 2', 3, 88);
INSERT INTO test_scores (test_score_id, test_name, student_id, score)
    VALUES (NULL, 'Quiz 3', 4, 74);

-- Confirm Changes    
SELECT * FROM test_scores;

-- =================================================================
-- STEP 7. Create the student_scores view from a LEFT OUTER JOIN,
--         then query it twice
-- =================================================================

--create and view an iutter join using LEFT OUTTER JOIN
-- show all students including those without test scores, and their test scores 

CREATE VIEW student_scores AS
SELECT
    students.student_id,
    CONCAT(students.first_name, ' ', students.last_name) AS student_name,
    test_scores.test_name,
    test_scores.score
FROM students
LEFT OUTER JOIN test_scores
ON students.student_id = test_scores.student_id;
-- Confirm changes
SELECT * FROM student_scores;
-- =================================================================
-- STEP 8. Create the calculate_gpa function
--
-- Copy the block from the handout. It is one statement from CREATE
-- FUNCTION down to END, so select the whole thing and run the selection.
--
-- If you find a version online wrapped in DELIMITER $$ and DELIMITER ;
-- leave those lines out and drop the $$ after END. They are instructions
-- to the command prompt program, not SQL, and the server rejects them.
-- =================================================================

-- Step 8: Create the calculate_gpa function

-- Name the function and accept a student ID
CREATE FUNCTION calculate_gpa(p_student_id INT)

-- Return a number with 2 decimal places
RETURNS DECIMAL(4,2)

-- Declare the function deterministic
DETERMINISTIC

-- The function reads data but does not change it
READS SQL DATA

-- Start the function
BEGIN

    -- Create a variable to store the average
    DECLARE v_gpa DECIMAL(4,2);

    -- Calculate the average test score
    SELECT ROUND(AVG(score), 2)

    -- Store the result in v_gpa
    INTO v_gpa
    FROM test_scores

    -- Find scores for the selected student
    WHERE student_id = p_student_id
      AND score IS NOT NULL;

    -- Return the average or 0.00
    RETURN IFNULL(v_gpa, 0.00);

END;

show create function calculate_gpa;

-- =================================================================
-- STEP 9. Run the function and fill in every gpa
-- =================================================================

UPDATE students
SET gpa = calculate_gpa(student_id);
 
select * from students;


-- =================================================================
-- STEP 10. Create the triggers that recalculate the gpa
--
-- Two statements, each one running from CREATE TRIGGER down to its own
-- END. Run them one at a time. No DELIMITER needed here either.
-- fires after a row is ADDED to test_scores

CREATE TRIGGER trg_scores_after_insert
AFTER INSERT ON test_scores
FOR EACH ROW
BEGIN
    UPDATE students
    SET gpa = calculate_gpa(NEW.student_id)
    WHERE student_id = NEW.student_id;
END;

CREATE TRIGGER trg_scores_after_update
AFTER UPDATE ON test_scores
FOR EACH ROW
BEGIN
    UPDATE students
    SET gpa = calculate_gpa(NEW.student_id)
    WHERE student_id = NEW.student_id;
END;

show triggers;
-- Afterwards add a score or change one, and check that the gpa moved on
-- its own.

-- testing Jenna GPA, insert new score for JJenna to see if the trigger works and updates the GPA automatically.
INSERT INTO test_scores (test_name, student_id, score)
VALUES ('quiz4', 1, 100);

SELECT *
FROM students
WHERE student_id = 1;

-- Check the students scores

SELECT *
FROM student_scores
WHERE student_id = 1;

- delete Jenna test score to see if the trigger works and updates the GPA automatically.
-- Delete Jenna's quiz4 score
DELETE FROM test_scores
WHERE student_id = 1
AND test_name = 'quiz4';


-- =================================================================

-- your comment goes here
-- your statements go here


-- =================================================================
-- STEP 11. Push this file to GitHub
-- Nothing to write here. Follow the handout.
-- =================================================================
