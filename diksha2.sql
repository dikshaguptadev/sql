SELECT * FROM dual;
SELECT * FROM students;
CREATE TABLE students (
  id NUMBER PRIMARY KEY,
  name VARCHAR2(100),
  age number,
  email VARCHAR2(100)
);
INSERT INTO students VALUES (1,'Ankita',20,'ankita@gmail.com');
INSERT INTO students VALUES (2,'Diksha',20,'diksha@gmail.com');
INSERT INTO students VALUES (3,'Sagarika',21,'sagarika@gmail.com');
INSERT INTO students VALUES (4,'Gayatri',17,'gayatri@gmail.com');
INSERT INTO students VALUES (5,'Pinky',20,'pinky@gmail.com');
INSERT INTO students VALUES (6,'Archana',20,'archana@gmail.com');
COMMIT;
ALTER TABLE students ADD age number;
ALTER TABLE students ADD email VARCHAR2(100);
ALTER TABLE students MODIFY (name VARCHAR2(200));
ALTER TABLE students  drop column email;
TRUNCATE TABLE students;
ALTER TABLE students RENAME TO student;
DROP TABLE stududent;
ALTER TABLE students ADD CONSTRAINT students_id_p PRIMARY KEY (id);
desc students;
--unique constraint--
ALTER TABLE students
ADD CONSTRAINT students_email_uk
UNIQUE (email);

INSERT INTO students VALUES (7,'Amit',21,'amit@gmail.com');
INSERT INTO students VALUES (8,'Priya',22,'priya@gmail.com');
COMMIT;
--invaild insert--
INSERT INTO students VALUES (9,'Rahul',20,'amit@gmail.com');
--check constraint--
ALTER TABLE students
ADD CONSTRAINT students_age_ck
CHECK (age BETWEEN 18 AND 30);
--valid insert--
INSERT INTO students
VALUES (4,'Sneha',23,'sneha@gmail.com');
--invalid insert--
INSERT INTO students
VALUES (4,'Sneha',33,'sneha@gmail.com');
--default contraint--
ALTER TABLE students
ADD status VARCHAR2(20)
DEFAULT 'ACTIVE';

INSERT INTO students(id,name,age,email)
VALUES (6,'John',22,'john@gmail.com');

SELECT * FROM students
WHERE id=6;

CREATE TABLE student_marks (
    mark_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    subject_name VARCHAR2(50),
    marks NUMBER,

CONSTRAINT student_marks_fk
FOREIGN KEY(student_id)
REFERENCES students(id)
);

INSERT INTO student_marks VALUES (1,1,'Oracle',85);
INSERT INTO student_marks VALUES (2,2,'Java',90);
INSERT INTO student_marks VALUES (3,3,'Python',88);
INSERT INTO student_marks VALUES (4,4,'C',92);
INSERT INTO student_marks VALUES (5,5,'DBMS',89);
COMMIT;

SELECT * FROM student_marks;

SELECT constraint_name,
       Table_name
FROM user_constraints
WHERE constraint_name = 'STUDENT_MARKS_FK';

SELECT s.id,
       s.name,
       m.subject_name,
       m.marks
FROM students s
JOIN student_marks m
ON s.id = m. student_id; 
--inner join--
SELECT s.id,
       s.name,
       m.subject_name,
       m.marks
FROM students s
INNER JOIN student_marks m
ON s.id = m.student_id;
--LEFT OUTTER JOIN--
SELECT s.id,
       s.name,
       m.subject_name,
       m.marks
FROM students s
LEFT OUTER JOIN student_marks m
ON s.id = m.student_id;
--RIGHT OUTTER JOIN--
SELECT s.id,
       s.name,
       m.subject_name,
       m.marks
FROM students s
RIGHT OUTER JOIN student_marks m
ON s.id = m.student_id;

SELECT s.id,
       s.name,
       m.subject_name,
       m.marks
FROM students s
FULL OUTER JOIN student_marks m
ON s.id = m.student_id;
--CROSS JOIN--
SELECT s.name,
m.subject_name
FROM students s
CROSS JOIN student marks m;
--SELF JOIN--
CREATE TABLE employees (
   emp_id NUMBER PRIMARY KEY,
   emp_name VARCHAR2 (50),
   manager_id NUMBER
);
INSERT INTO employees VALUES (1,'Manager',NULL);
INSERT INTO employees VALUES (2,'Amit',1);
INSERT INTO employees VALUES (3,'Priya',1);
COMMIT;
SELECT * FROM employees;  
SELECT e.emp_name Employee,
       m.emp_name Manager
FROM employees e
JOIN employees m
ON e.manager_id = m.emp_id;
--BETWEEN--
SELECT *
FROM students
WHERE age BETWEEN 20 AND 22;
--IN--
SELECT * FROM students
WHERE id IN (1,3,4);
--LIKE--
SELECT * FROM students
WHERE name LIKE 'A%';
--IS NULL--
SELECT * FROM students
WHERE email IS NULL;
--UPPER()--
SELECT name,
       UPPER(name)
FROM students;
--LOWER()--
SELECT name,
       LOWER(name)
FROM students;
--INITCAP--
SELECT INITCAP('oracle database training')
FROM dual;
select name,INITCAP(name) from students;
--SUBSTR()--
SELECT name,
       SUBSTR(name,1,3)
FROM students;
--LENGTH()--
SELECT name,LENGTH(name)  FROM students;
--ROUND()--
SELECT ROUND(123.4567,2) FROM dual;
--count()--
SELECT COUNT(*)
FROM students;
--SUM()--
SELECT SUM(age)
FROM students;
--AVG()--
SELECT AVG(age)
FROM students;
--MIN()--
SELECT MIN(age)
FROM students;
--MAX()--
SELECT MAX(age)
FROM students;
--one query showing multiple aggregate functions--
SELECT COUNT(*) AS total_students,
       SUM(age) AS total_age,
       AVG(age) AS average_age,
       MIN(age) AS minimun_age,
       MAX(age) AS maximum_age
FROM students;

GRANT SELECT, INSERT, UPDATE,DELETE
ON students
TO student_user;

GRANT SELECT
ON students
TO student_use;
WITH GRANT OPTION;

//GRANT Privilege
//ON object_name
//TO user_name;

//REVOKE Privilege
//ON object_name
//TO user_name;

REVOKE SELECT
ON students
FROM student_user;
--SAVEPOINT--
INSERT INTO students VALUES (1,'Amit',21,'amit@gmail.com');
SAVEPOINT sp1;
INSERT INTO students VALUES (2,'Priya',22,'priya@gmail.com');
SAVEPOINT sp2;
INSERT INTO students VALUES (3,'Rahul',20,'rahul@gmail.com');
SELECT * FROM students;
ROLLBACK TO sp2;