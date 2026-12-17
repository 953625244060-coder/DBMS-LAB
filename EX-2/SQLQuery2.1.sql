CREATE TABLE Student3 (
    Rollno INT PRIMARY KEY,
    Name VARCHAR(30),
    Deptname VARCHAR(30),
    Sub1 INT,
    Sub2 INT,
    Sub3 INT,
    Sub4 INT,
    Total INT,
    Percentage DECIMAL(5,2),
    Grade VARCHAR(5)
);
INSERT INTO Student3 VALUES
(101, 'Arun', 'CSE', 85, 90, 80, 95, 350, 87.50, 'A'),
(102, 'Bala', 'IT', 70, 75, 80, 85, 310, 77.50, 'B'),
(103, 'Divya', 'Civil', 90, 85, 95, 90, 360, 90.00, 'A'),
(104, 'Kavi', 'Mech', 60, 65, 70, 75, 270, 67.50, 'C'),
(105, 'Priya', 'CSE', 80, 85, 75, 80, 320, 80.00, 'A'),
(106, 'Ravi', 'IT', 75, 70, 80, 85, 310, 77.50, 'B'),
(107, 'Sneha', 'Civil', 90, 95, 85, 90, 360, 90.00, 'A'),
(108, 'Manoj', 'Mech', 65, 70, 75, 70, 280, 70.00, 'C'),
(109, 'Anu', 'CSE', 85, 80, 90, 85, 340, 85.00, 'A'),
(110, 'Vijay', 'IT', 55, 60, 65, 70, 250, 62.50, 'D');
SELECT * FROM Student3;
SELECT Name
FROM Student3
WHERE Total > 300;
SELECT Name
FROM Student3
WHERE Deptname = 'CSE';
SELECT *
FROM Student3
WHERE Deptname = 'IT'
AND Percentage >= 75;
SELECT *
FROM Student3
WHERE Deptname IN ('Civil', 'Mech');
SELECT Rollno, Name, Grade, Deptname, Percentage
FROM Student3;
SELECT Name
FROM Student3
ORDER BY Name ASC;
SELECT Name
FROM Student3
ORDER BY Name DESC;
ALTER TABLE Student3
DROP CONSTRAINT PK__Student3__...;
SELECT name
FROM sys.key_constraints
WHERE parent_object_id = OBJECT_ID('Student3')
AND type = 'PK';
ALTER TABLE Student3
DROP CONSTRAINT Your_Actual_Constraint_Name;
ALTER TABLE Student3
DROP COLUMN Rollno;