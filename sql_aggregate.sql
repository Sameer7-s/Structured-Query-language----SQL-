-- program 2 -- 
-- show databases;
-- CREATE database IF NOT exists collegeDB;
-- SHOW DATABASES;

-- USE collegeDB;

-- CREATE TABLE Department_1(
-- 	Department_id INT primary key ,
-- 	Department_name VARCHAR(50) NOT NULL UNIQUE
-- );
-- CREATE TABLE Course_1(
--     Course_ID INT PRIMARY KEY,
--     Course_Name VARCHAR(50) NOT NULL UNIQUE,
--     Duration INT CHECK (Duration > 0),
--     Department_ID INT,
--     FOREIGN KEY (Department_ID)
--         REFERENCES Department_1(Department_ID)
-- );

-- CREATE TABLE Student_2(
-- 	Student_id INT primary key ,
-- 	Student_Name VARCHAR(50) NOT NULL ,
--     Email VARCHAR(200) UNIQUE,
--     Age INT check(Age>=17),
--     Gender CHAR(1) CHECK( Gender IN('M' , 'F' , 'O')),
--     Course_ID INT ,
--     FOREIGN KEY(Course_ID)
-- 		REFERENCES Course_1(Course_ID)
-- );

-- SHOW TABLES;

-- DESC Department_1;
-- DESC Course_1;
-- DESC Student_2;

-- SELECT *from Department_1;
-- select *From Course_1;
-- select *from Student_2;

-- INSERT INTO Department_1 VALUES
-- (1 , 'Computer Applications'),
-- (2 , 'Commerce'),
-- (3 , 'Management');

-- INSERT INTO Course_1 VALUES
-- (101, 'BCA', 3, 1),
-- (102, 'BCom', 3, 2),
-- (103, 'BBA', 3, 3);

-- INSERT INTO Student_2 VALUES
-- (1001, 'Ananya', 'ananya@gmail.com', 19, 'F', 101),
-- (1002, 'Rahul', 'rahul@gmail.com', 20, 'M', 101),
-- (1003, 'Priya', 'priya@gmail.com', 18, 'F', 102),
-- (1004, 'Arjun', 'arjun@gmail.com', 21, 'M', 103);

-- SELECT * FROM Department_1;
-- SELECT *FROM Course_1;
-- SELECT *FROM Student_2;

-- INSERT INTO Student VALUES
-- (1001, 'Kiran', 'kiran@gmail.com', 19, 'M', 101);

-- INSERT INTO Student VALUES
-- (1005, NULL, 'test@gmail.com', 19, 'M', 101);

-- INSERT INTO Student VALUES
-- (1005, 'Kiran', 'ananya@gmail.com', 19, 'M', 101);

-- INSERT INTO Student VALUES
-- (1005, 'Kiran', 'kiran@gmail.com', 19, 'M', 999);

USE CollegeDB;

DROP TABLE IF EXISTS Student_Query;

CREATE TABLE Student_Query(
		Student_ID INT PRIMARY KEY ,
        Student_Name Varchar(50) NOT NULL, 
        Age INT , 
        Gender Char(1),
        Course VARCHAR(50) ,
        City VARCHAR(50),
        Marks INT
);

INSERT INTO Student_Query VALUES
(1001, 'Ananya', 19, 'F', 'BCA', 'Bangalore', 85),
(1002, 'Rahul', 20, 'M', 'BCA', 'Mysore', 72),
(1003, 'Priya', 18, 'F', 'BCom', 'Bangalore', 91),
(1004, 'Arjun', 21, 'M', 'BBA', 'Chennai', 68),
(1005, 'Sneha', 19, 'F', 'BCA', 'Bangalore', 88),
(1006, 'Kiran', 20, 'M', 'BCom', 'Mysore', 76),
(1007, 'Meena', 18, 'F', 'BBA', 'Chennai', 82),
(1008, 'Vijay', 22, 'M', 'BCA', 'Bangalore', 65),
(1009, 'Divya', 19, 'F', 'BCom', 'Mysore', 94),
(1010, 'Rohan', 21, 'M', 'BBA', 'Chennai', 70);

-- Query 3: Display All Records
SELECT * FROM Student_Query;

SELECT Student_ID , Student_Name , Course , Marks From Student_Query;
SELECT distinct Course from Student_Query;

SELECT *FROM Student_Query WHERE Marks>80;

SELECT *FROM Student_Query WHERE Course = 'BCA';
SELECT *FROM Student_Query WHERE Course = 'BCA' AND Marks>80;
SELECT *FROM Student_Query WHERE Course = 'BCA' OR Course = 'BBA';
SELECT *FROM Student_Query WHERE Marks BETWEEN 70 AND 80;
SELECT *FROM Student_Query WHERE Course IN ('BCA' , 'BBA');
SELECT *FROM Student_Query WHERE Student_Name LIKE 'A%';
SELECT *FROM Student_Query order by Marks DESC;
SELECT *FROM Student_Query order by Course ASC , Marks DESC;

SELECT Course , COUNT(*) AS Total_Students
From Student_Query group by Course;

select City , Count(*) AS Total_students 
From Student_Query group by City;

SELECT Course , avg(Marks) AS Average_Marks From Student_Query 
group by Course;

SELECT Course , max(Marks) AS Highest_Marks From Student_Query 
group by Course;


SELECT Course , min(Marks) AS lowest_Marks From Student_Query 
group by Course;

SELECT Course , sum(Marks) AS Total_Marks From Student_Query 
group by Course;

SELECT Course , count(*) AS Total_Students From Student_Query
group by Course  HAVING COUNT(*) > 3;

SELECT Course, AVG(Marks) AS Average_Marks FROM Student_Query
GROUP BY Course HAVING AVG(Marks) > 75;


-- Query 24: WHERE + GROUP BY
SELECT Course, AVG(Marks) AS Average_Marks
FROM Student_Query
WHERE Marks >= 60
GROUP BY Course;

-- Query 25: GROUP BY + HAVING
SELECT Course, AVG(Marks) AS Average_Marks
FROM Student_Query
GROUP BY Course
HAVING AVG(Marks) > 70;

-- Query 26: WHERE + GROUP BY + HAVING
SELECT Course, AVG(Marks) AS Average_Marks
FROM Student_Query
WHERE Marks >= 60
GROUP BY Course
HAVING AVG(Marks) > 70;

-- Query 27: GROUP BY + HAVING + ORDER BY
SELECT Course, AVG(Marks) AS Average_Marks FROM Student_Query
GROUP BY Course
HAVING AVG(Marks) > 70
ORDER BY Average_Marks DESC;

-- Query 28: WHERE + GROUP BY + HAVING + ORDER BY
SELECT Course, AVG(Marks) AS Average_Marks FROM Student_Query
WHERE Marks >= 60 GROUP BY Course HAVING AVG(Marks) > 70
ORDER BY Average_Marks DESC;

-- Query 29: Display Final Table
SELECT * FROM Student_Query;







