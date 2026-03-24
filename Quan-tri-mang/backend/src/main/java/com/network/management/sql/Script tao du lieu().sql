USE ComputerManufacturing;
GO

-- 2. Insert Data
INSERT INTO Manufacturer VALUES ('M1', 'Dell', 'USA'), ('M2', 'HP', 'USA'), ('M3', 'Asus', 'Taiwan'), ('M4', 'Apple', 'USA');

INSERT INTO Product VALUES ('P1', 'M1', 'PC'), ('P2', 'M1', 'Laptop'), ('P3', 'M2', 'PC'), ('P4', 'M3', 'Laptop'), ('P5', 'M4', 'Laptop');

INSERT INTO PC VALUES ('P1', 3.2, 16, 512, 800), ('P3', 2.8, 8, 256, 600);

INSERT INTO Laptop VALUES ('P2', 3.2, 16, 512, 15.6, 1200), ('P4', 2.5, 8, 128, 14.0, 900), ('P5', 3.5, 16, 1024, 13.3, 2000);