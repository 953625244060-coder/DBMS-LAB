CREATE TABLE Sssss (
    Rollno INT PRIMARY KEY,
    Name VARCHAR(30),
    Deptname VARCHAR(30),
    Sub1 INT,
    Sub2 INT,
    Sub3 INT,
    Sub4 INT,
    Total INT,
    Percentage DECIMAL(5,2)
);
INSERT INTO Sssss VALUES
(101, 'Arun', 'CSE', 85, 90, 80, 95, 350, 87.50),
(102, 'Bala', 'ECE', 70, 75, 80, 85, 310, 77.50),
(103, 'Divya', 'IT', 90, 85, 95, 90, 360, 90.00),
(104, 'Kavi', 'CSE', 60, 65, 70, 75, 270, 67.50),
(105, 'Priya', 'EEE', 80, 85, 75, 80, 320, 80.00),
(106, 'Ravi', 'IT', 75, 70, 80, 85, 310, 77.50),
(107, 'Sneha', 'ECE', 90, 95, 85, 90, 360, 90.00),
(108, 'Manoj', 'EEE', 65, 70, 75, 70, 280, 70.00),
(109, 'Anu', 'CSE', 85, 80, 90, 85, 340, 85.00),
(110, 'Vijay', 'IT', 55, 60, 65, 70, 250, 62.50);
SELECT * FROM Sssss;
CREATE TABLE Employeeeee (
    Empid INT PRIMARY KEY,
    Empname VARCHAR(30),
    Department VARCHAR(30),
    Salary INT
);
INSERT INTO Employee VALUES
(1, 'Arun', 'CSE', 25000),
(2, 'Bala', 'ECE', 30000),
(3, 'Divya', 'IT', 28000),
(4, 'Kavi', 'EEE', 32000),
(5, 'Priya', 'CSE', 35000),
(6, 'Ravi', 'IT', 27000),
(7, 'Sneha', 'ECE', 29000),
(8, 'Manoj', 'EEE', 31000),
(9, 'Anu', 'CSE', 33000),
(10, 'Vijay', 'IT', 26000);
SELECT DISTINCT Deptname
FROM Sssss;
SELECT Rollno, Name, Deptname, Percentage
FROM Sssss
WHERE Percentage NOT IN (75, 80, 85);
SELECT *
FROM Sssss
WHERE Percentage BETWEEN 70 AND 90;
SELECT Deptname, COUNT(*) AS No_of_Students
FROM Sssss
GROUP BY Deptname;