CREATE TABLE Students2 (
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
INSERT INTO Student2 VALUES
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
SELECT * FROM Student2;
SELECT Name
FROM Student2
WHERE Total > 300;
SELECT Name
FROM Student2
WHERE Deptname = 'CSE';
SELECT *
FROM Student2
WHERE Deptname = 'IT'
AND Percentage >= 75;
SELECT *
FROM Student2
WHERE Deptname IN ('Civil', 'Mech');
ALTER TABLE Student2
ADD Grade VARCHAR(5);
UPDATE Student2 SET Grade = 'A' WHERE Percentage >= 80;

UPDATE Student2 SET Grade = 'B'
WHERE Percentage >= 75 AND Percentage < 80;

UPDATE Student2 SET Grade = 'C'
WHERE Percentage >= 65 AND Percentage < 75;

UPDATE Student2 SET Grade = 'D'
WHERE Percentage < 65;
SELECT Rollno, Name, Grade, Deptname, Percentage
FROM Student2;
SELECT Name
FROM Student2
ORDER BY Name ASC;
SELECT Name
FROM Student2
ORDER BY Name DESC;
ALTER TABLE Student2
DROP COLUMN Rollno;