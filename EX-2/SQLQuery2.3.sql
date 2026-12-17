CREATE TABLE Student4 (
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
ALTER TABLE Student4
ADD edept VARCHAR(20);
ALTER TABLE Student4
ADD CONSTRAINT chk_edept
CHECK (edept IN ('AI', 'IOT', 'Cyber'));
INSERT INTO Student4 VALUES
(101, 'Arun', 'CSE', 85, 90, 80, 95, 350, 87.50, 'A', 'AI'),
(102, 'Bala', 'IT', 70, 75, 80, 85, 310, 77.50, 'B', 'IOT'),
(103, 'Divya', 'ECE', 90, 85, 95, 90, 360, 90.00, 'A', 'Cyber'),
(104, 'Kavi', 'CSE', 60, 65, 70, 75, 270, 67.50, 'C', 'AI'),
(105, 'Priya', 'IT', 80, 85, 75, 80, 320, 80.00, 'A', 'IOT'),
(106, 'Ravi', 'ECE', 75, 70, 80, 85, 310, 77.50, 'B', 'Cyber'),
(107, 'Sneha', 'CSE', 90, 95, 85, 90, 360, 90.00, 'A', 'AI'),
(108, 'Manoj', 'IT', 65, 70, 75, 70, 280, 70.00, 'C', 'IOT'),
(109, 'Anu', 'ECE', 85, 80, 90, 85, 340, 85.00, 'A', 'Cyber'),
(110, 'Vijay', 'CSE', 55, 60, 65, 70, 250, 62.50, 'D', 'AI');
SELECT * FROM Student4;
SELECT DISTINCT Deptname
FROM Student4;
SELECT Rollno, Name, Grade, Deptname, Percentage
FROM Student4
WHERE Percentage NOT IN (75, 80, 85);
SELECT *
FROM Student4
WHERE Percentage BETWEEN 70 AND 90;
SELECT Deptname, COUNT(*) AS No_of_Students
FROM Student4
GROUP BY Deptname;
SELECT Deptname,
COUNT(*) AS [Total No of Students]
FROM Student4
WHERE Deptname IN ('IT', 'CSE')
GROUP BY Deptname;