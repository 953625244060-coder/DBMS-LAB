CREATE TABLE Product3 (
    Proid VARCHAR(10) PRIMARY KEY,
    Proddesc VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);
INSERT INTO Product3 VALUES
('P123', 'Soap', 40, 10),
('P124', 'Shampoo', 120, 25),
('P125', 'Toothpaste', 60, 12),
('P126', 'Table', 1500, 8),
('P127', 'Television', 25000, 20),
('P128', 'Sugar', 45, 30),
('P129', 'Rice', 65, 14),
('P130', 'Chair', 800, 18),
('P131', 'Fan', 2000, 9),
('P132', 'Spoon', 20, 50);
CREATE TABLE Purchase3 (
    Purid INT PRIMARY KEY,
    Proid VARCHAR(10),
    Qty INT,
    Supname VARCHAR(30),
    FOREIGN KEY (Proid) REFERENCES Product3(Proid)
);
INSERT INTO Purchase3 VALUES
(1, 'P123', 20, 'ABC Suppliers'),
(2, 'P124', 15, 'XYZ Traders'),
(3, 'P125', 30, 'ABC Suppliers'),
(4, 'P126', 10, 'City Traders'),
(5, 'P127', 5, 'Tech Suppliers'),
(6, 'P128', 40, 'ABC Suppliers'),
(7, 'P129', 25, 'Rice Traders'),
(8, 'P130', 12, 'City Traders'),
(9, 'P131', 8, 'Tech Suppliers'),
(10, 'P123', 15, 'XYZ Traders');
CREATE TABLE Sales3 (
    Salesid INT PRIMARY KEY,
    Proid VARCHAR(10),
    Qty INT,
    Custname VARCHAR(30),
    FOREIGN KEY (Proid) REFERENCES Product3(Proid)
);
INSERT INTO Sales3 VALUES
(1, 'P123', 5, 'Arun'),
(2, 'P124', 3, 'Bala'),
(3, 'P125', 4, 'Divya'),
(4, 'P126', 2, 'Kavi'),
(5, 'P127', 1, 'Priya'),
(6, 'P128', 10, 'Ravi'),
(7, 'P129', 6, 'Sneha'),
(8, 'P130', 2, 'Manoj'),
(9, 'P131', 3, 'Anu'),
(10, 'P132', 8, 'Vijay');
SELECT * FROM Product3;

SELECT * FROM Purchase3;

SELECT * FROM Sales3;
EXEC sp_help 'Product3';

EXEC sp_help 'Purchase3';

EXEC sp_help 'Sales3';
SELECT *
FROM Product3
WHERE Stock < 15;
UPDATE Product3
SET Stock = Stock + 10;
SELECT * FROM Product3;
SELECT Proid, SUM(Qty) AS Total_Purchased
FROM Purchase3
GROUP BY Proid;
SELECT *
FROM Product3
WHERE Proddesc LIKE 'S%'
OR Proddesc LIKE 'T%';
SELECT Supname
FROM Purchase3
WHERE Proid = 'P123';
SELECT
    MIN(Price) AS Minimum_Price,
    MAX(Price) AS Maximum_Price,
    AVG(Price) AS Average_Price
FROM Product3;

