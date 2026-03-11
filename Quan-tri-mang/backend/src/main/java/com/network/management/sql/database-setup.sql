
-- 2. Chỉ định SQL Server sử dụng Database vừa tạo
USE IT_Asset_Management;
GO

-- =======================================================================
-- 1. TẠO CÁC BẢNG ĐỘC LẬP (Không chứa khóa ngoại)
-- =======================================================================

CREATE TABLE BUILDING (
                          building_id INT PRIMARY KEY IDENTITY(1,1),
                          building_name NVARCHAR(255)
);

CREATE TABLE MANUFACTURER (
                              manufacturer_id INT PRIMARY KEY IDENTITY(1,1),
                              manufacturer_name NVARCHAR(255),
                              website_support NVARCHAR(255)
);

CREATE TABLE DEVICE_TYPE (
                             device_type_id INT PRIMARY KEY IDENTITY(1,1),
                             device_type_name NVARCHAR(255),
                             description NVARCHAR(MAX)
);

CREATE TABLE SUPPLIER (
                          supplier_id INT PRIMARY KEY IDENTITY(1,1),
                          supplier_name NVARCHAR(255),
                          supplier_phone NVARCHAR(50)
);

CREATE TABLE DEPARTMENT (
                            department_id INT PRIMARY KEY IDENTITY(1,1),
                            department_code NVARCHAR(50),
                            department_name NVARCHAR(255)
);

CREATE TABLE VLAN (
                      vlan_id INT PRIMARY KEY IDENTITY(1,1),
                      vlan_tag NVARCHAR(50),
                      vlan_name NVARCHAR(255)
);

-- =======================================================================
-- 2. TẠO CÁC BẢNG PHỤ THUỘC MỨC 1
-- =======================================================================

CREATE TABLE FLOOR (
                       floor_id INT PRIMARY KEY IDENTITY(1,1),
                       floor_number NVARCHAR(50),
                       building_id INT,
                       CONSTRAINT FK_Floor_Building FOREIGN KEY (building_id) REFERENCES BUILDING(building_id)
);

CREATE TABLE CONTACT_PERSON (
                                contact_id INT PRIMARY KEY IDENTITY(1,1),
                                name NVARCHAR(255),
                                phone NVARCHAR(50),
                                supplier_id INT,
                                CONSTRAINT FK_Contact_Supplier FOREIGN KEY (supplier_id) REFERENCES SUPPLIER(supplier_id)
);

CREATE TABLE EMPLOYEE (
                          employee_id INT PRIMARY KEY IDENTITY(1,1),
                          employee_code NVARCHAR(50),
                          employee_name NVARCHAR(255),
                          department_id INT,
                          CONSTRAINT FK_Employee_Department FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id)
);

CREATE TABLE SUBNET (
                        subnet_id INT PRIMARY KEY IDENTITY(1,1),
                        network_address NVARCHAR(50),
                        subnet_mask NVARCHAR(50),
                        gateway NVARCHAR(50),
                        vlan_id INT,
                        CONSTRAINT FK_Subnet_Vlan FOREIGN KEY (vlan_id) REFERENCES VLAN(vlan_id)
);

-- =======================================================================
-- 3. TẠO CÁC BẢNG PHỤ THUỘC MỨC 2 & MỨC 3 (Liên quan đến Thiết bị)
-- =======================================================================

CREATE TABLE DETAILED_LOCATION (
                                   detailed_location_id INT PRIMARY KEY IDENTITY(1,1),
                                   room_name NVARCHAR(255),
                                   floor_id INT,
                                   CONSTRAINT FK_Location_Floor FOREIGN KEY (floor_id) REFERENCES FLOOR(floor_id)
);

CREATE TABLE DEVICE (
                        device_id INT PRIMARY KEY IDENTITY(1,1),
                        hostname NVARCHAR(255),
                        device_status NVARCHAR(50),
                        device_model NVARCHAR(255),
                        manufacturer_id INT,
                        device_type_id INT,
                        detailed_location_id INT,
                        supplier_id INT,
                        CONSTRAINT FK_Device_Manufacturer FOREIGN KEY (manufacturer_id) REFERENCES MANUFACTURER(manufacturer_id),
                        CONSTRAINT FK_Device_DeviceType FOREIGN KEY (device_type_id) REFERENCES DEVICE_TYPE(device_type_id),
                        CONSTRAINT FK_Device_Location FOREIGN KEY (detailed_location_id) REFERENCES DETAILED_LOCATION(detailed_location_id),
                        CONSTRAINT FK_Device_Supplier FOREIGN KEY (supplier_id) REFERENCES SUPPLIER(supplier_id)
);

-- =======================================================================
-- 4. TẠO CÁC BẢNG PHỤ THUỘC MỨC 4 (Giao diện, Phân bổ, Bảo trì)
-- =======================================================================

CREATE TABLE DEVICE_ALLOCATION (
                                   device_allocation_id INT PRIMARY KEY IDENTITY(1,1),
                                   device_id INT,
                                   employee_id INT,
                                   allocate_date DATE,
                                   recall_date DATE,
                                   CONSTRAINT FK_Allocation_Device FOREIGN KEY (device_id) REFERENCES DEVICE(device_id),
                                   CONSTRAINT FK_Allocation_Employee FOREIGN KEY (employee_id) REFERENCES EMPLOYEE(employee_id)
);

CREATE TABLE MAINTENANCE_LOG (
                                 maintenance_log_id INT PRIMARY KEY IDENTITY(1,1),
                                 device_id INT,
                                 maintenance_date DATE,
                                 maintenance_content NVARCHAR(MAX),
                                 maintenance_employee NVARCHAR(255),
                                 CONSTRAINT FK_Maintenance_Device FOREIGN KEY (device_id) REFERENCES DEVICE(device_id)
);

CREATE TABLE INTERFACE (
                           interface_id INT PRIMARY KEY IDENTITY(1,1),
                           interface_name NVARCHAR(255),
                           mac_port NVARCHAR(50),
                           port_status NVARCHAR(50),
                           device_id INT,
                           CONSTRAINT FK_Interface_Device FOREIGN KEY (device_id) REFERENCES DEVICE(device_id)
);

-- =======================================================================
-- 5. TẠO CÁC BẢNG PHỤ THUỘC MỨC CUỐI (IP, Lịch sử, Kết nối)
-- =======================================================================

CREATE TABLE CONNECTION (
                            connection_id INT PRIMARY KEY IDENTITY(1,1),
                            port_start INT,
                            port_end INT,
                            cable_type NVARCHAR(100),
                            CONSTRAINT FK_Connection_PortStart FOREIGN KEY (port_start) REFERENCES INTERFACE(interface_id),
                            CONSTRAINT FK_Connection_PortEnd FOREIGN KEY (port_end) REFERENCES INTERFACE(interface_id)
);

CREATE TABLE IP_ADDRESS (
                            ip_address_id INT PRIMARY KEY IDENTITY(1,1),
                            ip_address NVARCHAR(50),
                            ip_state NVARCHAR(50),
                            subnet_id INT,
                            interface_id INT,
                            CONSTRAINT FK_IpAddress_Subnet FOREIGN KEY (subnet_id) REFERENCES SUBNET(subnet_id),
                            CONSTRAINT FK_IpAddress_Interface FOREIGN KEY (interface_id) REFERENCES INTERFACE(interface_id)
);

CREATE TABLE IP_HISTORY (
                            ip_history_id INT PRIMARY KEY IDENTITY(1,1),
                            ip_address_id INT,
                            mac_address NVARCHAR(50),
                            lease_time DATETIME,
                            reset_time DATETIME,
                            CONSTRAINT FK_IpHistory_IpAddress FOREIGN KEY (ip_address_id) REFERENCES IP_ADDRESS(ip_address_id)
);