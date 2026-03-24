CREATE DATABASE ComputerManufacturing;
GO
USE ComputerManufacturing;
GO

-- 1. Create Tables
CREATE TABLE Manufacturer (
                              MaNSX VARCHAR(10) PRIMARY KEY,
                              TenNSX NVARCHAR(100) NOT NULL,
                              DiaChi NVARCHAR(200)
);

CREATE TABLE Product (
                         MaSP VARCHAR(10) PRIMARY KEY,
                         MaNSX VARCHAR(10) FOREIGN KEY REFERENCES Manufacturer(MaNSX) ON DELETE CASCADE,
                         loai NVARCHAR(20) CHECK (loai IN ('PC', 'Laptop'))
);

CREATE TABLE PC (
                    MaSP_P VARCHAR(10) PRIMARY KEY FOREIGN KEY REFERENCES Product(MaSP) ON DELETE CASCADE,
                    CPU FLOAT,
                    RAM INT,
                    HD INT,
                    price DECIMAL(18, 2)
);

CREATE TABLE Laptop (
                        MaSP_L VARCHAR(10) PRIMARY KEY FOREIGN KEY REFERENCES Product(MaSP) ON DELETE CASCADE,
                        CPU FLOAT,
                        RAM INT,
                        HD INT,
                        Screen FLOAT,
                        price DECIMAL(18, 2)
);