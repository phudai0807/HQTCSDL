-- Tạo Database
CREATE DATABASE QL_Internet;
GO

-- Sử dụng Database vừa tạo
USE QL_Internet;
GO

-- ==========================================
-- 1. TẠO CÁC BẢNG ĐỘC LẬP (Mức 0)
-- ==========================================

CREATE TABLE BUILDING (
                          building_id INT PRIMARY KEY IDENTITY(1,1),
                          building_name NVARCHAR(255) NOT NULL
);

CREATE TABLE DEPARTMENT (
                            department_id INT PRIMARY KEY IDENTITY(1,1),
                            department_code VARCHAR(50) UNIQUE NOT NULL,
                            department_name NVARCHAR(255) NOT NULL
);

CREATE TABLE SUPPLIER (
                          supplier_id INT PRIMARY KEY IDENTITY(1,1),
                          supplier_name NVARCHAR(255) NOT NULL,
                          supplier_phone VARCHAR(50)
);

CREATE TABLE MANUFACTURER (
                              manufacturer_id INT PRIMARY KEY IDENTITY(1,1),
                              manufacturer_name NVARCHAR(255) NOT NULL,
                              website_support VARCHAR(255)
);

CREATE TABLE DEVICE_TYPE (
                             device_type_id INT PRIMARY KEY IDENTITY(1,1),
                             device_type_name NVARCHAR(255) NOT NULL,
                             description NVARCHAR(MAX)
);

CREATE TABLE VLAN (
                      vlan_id INT PRIMARY KEY IDENTITY(1,1),
                      vlan_tag VARCHAR(50) UNIQUE NOT NULL,
                      vlan_name NVARCHAR(255)
);

-- ==========================================
-- 2. TẠO CÁC BẢNG PHỤ THUỘC MỨC 1
-- ==========================================

CREATE TABLE FLOOR (
                       floor_id INT PRIMARY KEY IDENTITY(1,1),
                       floor_number VARCHAR(50) NOT NULL,
                       building_id INT FOREIGN KEY REFERENCES BUILDING(building_id)
);

CREATE TABLE EMPLOYEE (
                          employee_id INT PRIMARY KEY IDENTITY(1,1),
                          employee_code VARCHAR(50) UNIQUE NOT NULL,
                          employee_name NVARCHAR(255) NOT NULL,
                          department_id INT FOREIGN KEY REFERENCES DEPARTMENT(department_id)
);

CREATE TABLE CONTACT_PERSON (
                                contact_id INT PRIMARY KEY IDENTITY(1,1),
                                name NVARCHAR(255) NOT NULL,
                                phone VARCHAR(50),
                                supplier_id INT FOREIGN KEY REFERENCES SUPPLIER(supplier_id)
);

CREATE TABLE SUBNET (
                        subnet_id INT PRIMARY KEY IDENTITY(1,1),
                        network_address VARCHAR(100) UNIQUE NOT NULL,
                        subnetmask VARCHAR(50),
                        gateway VARCHAR(50),
                        vlan_id INT FOREIGN KEY REFERENCES VLAN(vlan_id)
);

-- ==========================================
-- 3. TẠO CÁC BẢNG PHỤ THUỘC MỨC 2
-- ==========================================

CREATE TABLE DETAILED_LOCATION (
                                   detailed_location_id INT PRIMARY KEY IDENTITY(1,1),
                                   room_name NVARCHAR(255) NOT NULL,
                                   floor_id INT FOREIGN KEY REFERENCES FLOOR(floor_id)
);

-- ==========================================
-- 4. TẠO BẢNG TRUNG TÂM (DEVICE)
-- ==========================================

CREATE TABLE DEVICE (
                        device_id INT PRIMARY KEY IDENTITY(1,1),
                        hostname VARCHAR(255),
                        device_status NVARCHAR(100),
                        serial_number VARCHAR(100) UNIQUE NOT NULL,
                        device_type_id INT FOREIGN KEY REFERENCES DEVICE_TYPE(device_type_id),
                        manufacturer_id INT FOREIGN KEY REFERENCES MANUFACTURER(manufacturer_id),
                        supplier_id INT FOREIGN KEY REFERENCES SUPPLIER(supplier_id),
                        detailed_location_id INT FOREIGN KEY REFERENCES DETAILED_LOCATION(detailed_location_id)
);

-- ==========================================
-- 5. TẠO CÁC BẢNG PHỤ THUỘC VÀO DEVICE
-- ==========================================

CREATE TABLE MAINTENANCE_LOG (
                                 maintenance_log_id INT PRIMARY KEY IDENTITY(1,1),
                                 maintenance_date DATE,
                                 maintenance_content NVARCHAR(MAX),
                                 maintenance_employee NVARCHAR(255),
                                 device_id INT FOREIGN KEY REFERENCES DEVICE(device_id)
);

CREATE TABLE DEVICE_ALLOCATION (
                                   device_allocation_id INT PRIMARY KEY IDENTITY(1,1),
                                   recall_date DATE,
                                   active_date DATE,
                                   device_id INT FOREIGN KEY REFERENCES DEVICE(device_id),
                                   employee_id INT FOREIGN KEY REFERENCES EMPLOYEE(employee_id)
);

CREATE TABLE INTERFACE (
                           interface_id INT PRIMARY KEY IDENTITY(1,1),
                           interface_name VARCHAR(100) NOT NULL,
                           mac_port VARCHAR(50) UNIQUE,
                           port_status NVARCHAR(50),
                           device_id INT FOREIGN KEY REFERENCES DEVICE(device_id)
);

-- ==========================================
-- 6. TẠO CÁC BẢNG MẠNG (NETWORK) LỚP CUỐI
-- ==========================================

CREATE TABLE CONNECTION (
                            connection_id INT PRIMARY KEY IDENTITY(1,1),
                            port_start INT FOREIGN KEY REFERENCES INTERFACE(interface_id),
                            port_end INT FOREIGN KEY REFERENCES INTERFACE(interface_id),
                            cable_type NVARCHAR(100)
);

CREATE TABLE IP_ADDRESS (
                            ip_address_id VARCHAR(50) PRIMARY KEY,
                            ip_state NVARCHAR(50),
                            subnet_id INT FOREIGN KEY REFERENCES SUBNET(subnet_id),
                            interface_id INT UNIQUE FOREIGN KEY REFERENCES INTERFACE(interface_id)
);

CREATE TABLE IP_HISTORY (
                            ip_history_id INT PRIMARY KEY IDENTITY(1,1),
                            mac_address VARCHAR(50),
                            lease_time DATETIME,
                            recall_time DATETIME,
                            ip_address_id VARCHAR(50) FOREIGN KEY REFERENCES IP_ADDRESS(ip_address_id)
);
GO