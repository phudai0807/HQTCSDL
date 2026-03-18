USE QL_Internet;
GO

-- =======================================================================
-- 1. INSERT DỮ LIỆU CÁC BẢNG ĐỘC LẬP (Mức 0)
-- =======================================================================

INSERT INTO BUILDING (building_name) VALUES
                                         (N'Tòa nhà Hội sở chính - Keangnam'), (N'Chi nhánh Cầu Giấy'), (N'Chi nhánh Quận 1 - HCM'), (N'Chi nhánh Đà Nẵng'), (N'Trung tâm Dữ liệu (DC) Hòa Lạc'),
                                         (N'Kho tổng Hưng Yên'), (N'Chi nhánh Hải Phòng'), (N'Chi nhánh Cần Thơ'), (N'Chi nhánh Nha Trang'), (N'Chi nhánh Bình Dương'),
                                         (N'Chi nhánh Đồng Nai'), (N'Văn phòng đại diện Tokyo'), (N'Trung tâm R&D Quận 9'), (N'Chi nhánh Quảng Ninh'), (N'Chi nhánh Thanh Hóa'),
                                         (N'Chi nhánh Nghệ An'), (N'Chi nhánh Vũng Tàu'), (N'Chi nhánh Bắc Ninh'), (N'Chi nhánh Thái Nguyên'), (N'Trung tâm Đào tạo Nội bộ');

-- Đã giữ nguyên manufacturer_name theo ERD mới của bạn
INSERT INTO MANUFACTURER (manufacturer_name, website_support) VALUES
                                                                  (N'Cisco', N'support.cisco.com'), (N'Dell', N'dell.com/support'), (N'HP', N'support.hp.com'), (N'Juniper', N'support.juniper.net'), (N'Fortinet', N'support.fortinet.com'),
                                                                  (N'Palo Alto', N'paloaltonetworks.com'), (N'Aruba', N'arubanetworks.com'), (N'Lenovo', N'support.lenovo.com'), (N'Apple', N'support.apple.com'), (N'Asus', N'asus.com/support'),
                                                                  (N'Acer', N'acer.com/support'), (N'MikroTik', N'mikrotik.com/support'), (N'Ubiquiti', N'ui.com/support'), (N'TP-Link', N'tp-link.com/support'), (N'DrayTek', N'draytek.com'),
                                                                  (N'Sophos', N'sophos.com/support'), (N'Huawei', N'support.huawei.com'), (N'ZTE', N'support.zte.com.cn'), (N'Ruckus', N'support.ruckuswireless.com'), (N'Sangfor', N'sangfor.com/support');

INSERT INTO DEVICE_TYPE (device_type_name, description) VALUES
                                                            (N'Router', N'Thiết bị định tuyến mạng Layer 3'), (N'Switch L3', N'Switch có tính năng định tuyến'), (N'Switch L2', N'Switch chia mạng cơ bản'), (N'Firewall', N'Tường lửa bảo mật'), (N'Server', N'Máy chủ vật lý'),
                                                            (N'PC', N'Máy tính để bàn'), (N'Laptop', N'Máy tính xách tay'), (N'Printer', N'Máy in mạng'), (N'Access Point', N'Bộ phát Wifi'), (N'NAS', N'Thiết bị lưu trữ mạng'),
                                                            (N'SAN', N'Mạng lưu trữ chuyên dụng'), (N'IP Phone', N'Điện thoại IP'), (N'Camera IP', N'Camera an ninh mạng'), (N'UPS', N'Bộ lưu điện'), (N'NVR', N'Đầu ghi hình mạng'),
                                                            (N'WLC', N'Bộ điều khiển Wifi tập trung'), (N'Modem', N'Thiết bị giải mã quang'), (N'Load Balancer', N'Thiết bị cân bằng tải'), (N'KVM Switch', N'Bộ chuyển mạch màn hình'), (N'Projector', N'Máy chiếu mạng');

INSERT INTO SUPPLIER (supplier_name, supplier_phone) VALUES
                                                         (N'FPT Information System', N'19006600'), (N'CMC Corporation', N'19002020'), (N'Viettel IDC', N'18008000'), (N'VNPT IT', N'18001166'), (N'Phong Vũ', N'18006868'),
                                                         (N'HanoiComputer', N'19001903'), (N'An Phát PC', N'19000323'), (N'Sao Bắc Đẩu', N'02838421'), (N'HPT Vietnam', N'02838222'), (N'SVTech', N'02439433'),
                                                         (N'HiPT', N'02438222'), (N'FSI', N'0904805'), (N'Tinh Vân', N'02435589'), (N'Mắt Bão', N'19001830'), (N'PA Vietnam', N'19009477'),
                                                         (N'Digiworld', N'02839290'), (N'Petrosetco', N'0283822'), (N'Synnex FPT', N'0247300'), (N'Elite', N'0283932'), (N'NSP', N'0243933');

INSERT INTO DEPARTMENT (department_code, department_name) VALUES
                                                              (N'IT', N'Phòng Công nghệ thông tin'), (N'HR', N'Phòng Nhân sự'), (N'ACC', N'Phòng Kế toán'), (N'FIN', N'Phòng Tài chính'), (N'SAL', N'Phòng Kinh doanh'),
                                                              (N'MKT', N'Phòng Marketing'), (N'ADM', N'Phòng Hành chính'), (N'LEG', N'Phòng Pháp chế'), (N'RND', N'Phòng Nghiên cứu & Phát triển'), (N'PRD', N'Phòng Sản xuất'),
                                                              (N'QA', N'Phòng Quản lý chất lượng'), (N'LOG', N'Phòng Logistics'), (N'PRC', N'Phòng Mua sắm'), (N'CS', N'Phòng Chăm sóc khách hàng'), (N'PR', N'Phòng Quan hệ công chúng'),
                                                              (N'DSG', N'Phòng Thiết kế'), (N'TRN', N'Phòng Đào tạo'), (N'AUD', N'Phòng Kiểm toán nội bộ'), (N'SEC', N'Phòng An ninh bảo mật'), (N'BOD', N'Ban Giám đốc');

INSERT INTO VLAN (vlan_tag, vlan_name) VALUES
                                           (N'10', N'VLAN_IT_Mgmt'), (N'20', N'VLAN_HR'), (N'30', N'VLAN_Accounting'), (N'40', N'VLAN_Sales'), (N'50', N'VLAN_Marketing'),
                                           (N'60', N'VLAN_Admin'), (N'70', N'VLAN_Legal'), (N'80', N'VLAN_RnD'), (N'90', N'VLAN_Production'), (N'100', N'VLAN_Servers'),
                                           (N'110', N'VLAN_Printers'), (N'120', N'VLAN_Cameras'), (N'130', N'VLAN_IP_Phones'), (N'140', N'VLAN_Guest_Wifi'), (N'150', N'VLAN_IoT'),
                                           (N'160', N'VLAN_DMZ'), (N'170', N'VLAN_Storage_SAN'), (N'180', N'VLAN_Backup'), (N'190', N'VLAN_Security'), (N'200', N'VLAN_Management');

-- =======================================================================
-- 2. INSERT DỮ LIỆU CÁC BẢNG MỨC 1 (Cần khóa ngoại từ Mức 0)
-- =======================================================================

INSERT INTO FLOOR (floor_number, building_id) VALUES
                                                  (N'Tầng 1', 1), (N'Tầng 2', 1), (N'Tầng 3', 1), (N'Tầng 4', 1), (N'Tầng 5', 1),
                                                  (N'Tầng 1', 2), (N'Tầng 2', 2), (N'Tầng 1', 3), (N'Tầng 2', 3), (N'Tầng 3', 3),
                                                  (N'Tầng 1', 4), (N'Tầng 1', 5), (N'Tầng 2', 5), (N'Tầng 1', 6), (N'Tầng 1', 7),
                                                  (N'Tầng 1', 8), (N'Tầng 1', 9), (N'Tầng 1', 10), (N'Tầng 1', 11), (N'Tầng 1', 12);

INSERT INTO CONTACT_PERSON (name, phone, supplier_id) VALUES
                                                          (N'Nguyễn Văn A', N'0901234567', 1), (N'Trần Thị B', N'0912345678', 2), (N'Lê Văn C', N'0923456789', 3), (N'Phạm Thị D', N'0934567890', 4), (N'Hoàng Văn E', N'0945678901', 5),
                                                          (N'Vũ Thị F', N'0956789012', 6), (N'Đặng Văn G', N'0967890123', 7), (N'Bùi Thị H', N'0978901234', 8), (N'Đỗ Văn I', N'0989012345', 9), (N'Hồ Thị K', N'0990123456', 10),
                                                          (N'Ngô Văn L', N'0902345678', 11), (N'Dương Thị M', N'0913456789', 12), (N'Lý Văn N', N'0924567890', 13), (N'Vương Thị O', N'0935678901', 14), (N'Trịnh Văn P', N'0946789012', 15),
                                                          (N'Mai Thị Q', N'0957890123', 16), (N'Đinh Văn R', N'0968901234', 17), (N'Lâm Thị S', N'0979012345', 18), (N'Phùng Văn T', N'0980123456', 19), (N'Tô Thị U', N'0991234567', 20);

INSERT INTO EMPLOYEE (employee_code, employee_name, department_id) VALUES
                                                                       (N'EMP001', N'Nguyễn Trọng Tài', 1), (N'EMP002', N'Trần Tuấn Anh', 1), (N'EMP003', N'Lê Lan Hương', 2), (N'EMP004', N'Phạm Thu Hà', 3), (N'EMP005', N'Hoàng Ngọc Minh', 4),
                                                                       (N'EMP006', N'Vũ Đức Thắng', 5), (N'EMP007', N'Đặng Thanh Bình', 6), (N'EMP008', N'Bùi Bích Thủy', 7), (N'EMP009', N'Đỗ Quốc Đạt', 8), (N'EMP010', N'Hồ Quang Hiếu', 9),
                                                                       (N'EMP011', N'Ngô Hữu Phước', 10), (N'EMP012', N'Dương Thùy Linh', 11), (N'EMP013', N'Lý Công Uẩn', 12), (N'EMP014', N'Vương Phi Hồng', 13), (N'EMP015', N'Trịnh Xuân Thanh', 14),
                                                                       (N'EMP016', N'Mai Phương Thúy', 15), (N'EMP017', N'Đinh La Thăng', 16), (N'EMP018', N'Lâm Xung', 17), (N'EMP019', N'Phùng Hưng', 18), (N'EMP020', N'Tô Hiến Thành', 19);

INSERT INTO SUBNET (network_address, subnetmask, gateway, vlan_id) VALUES
                                                                       (N'192.168.10.0', N'255.255.255.0', N'192.168.10.1', 1), (N'192.168.20.0', N'255.255.255.0', N'192.168.20.1', 2),
                                                                       (N'192.168.30.0', N'255.255.255.0', N'192.168.30.1', 3), (N'192.168.40.0', N'255.255.255.0', N'192.168.40.1', 4),
                                                                       (N'192.168.50.0', N'255.255.255.0', N'192.168.50.1', 5), (N'192.168.60.0', N'255.255.255.0', N'192.168.60.1', 6),
                                                                       (N'192.168.70.0', N'255.255.255.0', N'192.168.70.1', 7), (N'192.168.80.0', N'255.255.255.0', N'192.168.80.1', 8),
                                                                       (N'192.168.90.0', N'255.255.255.0', N'192.168.90.1', 9), (N'10.10.100.0', N'255.255.255.0', N'10.10.100.1', 10),
                                                                       (N'10.10.110.0', N'255.255.255.0', N'10.10.110.1', 11), (N'10.10.120.0', N'255.255.255.0', N'10.10.120.1', 12),
                                                                       (N'10.10.130.0', N'255.255.255.0', N'10.10.130.1', 13), (N'172.16.140.0', N'255.255.254.0', N'172.16.140.1', 14),
                                                                       (N'192.168.150.0', N'255.255.255.0', N'192.168.150.1', 15), (N'10.1.160.0', N'255.255.255.240', N'10.1.160.1', 16),
                                                                       (N'10.2.170.0', N'255.255.255.0', N'10.2.170.1', 17), (N'10.3.180.0', N'255.255.255.0', N'10.3.180.1', 18),
                                                                       (N'10.4.190.0', N'255.255.255.0', N'10.4.190.1', 19), (N'10.0.0.0', N'255.255.255.0', N'10.0.0.1', 20);

-- =======================================================================
-- 3. INSERT DỮ LIỆU CÁC BẢNG MỨC 2 & 3 (Vị trí chi tiết & Thiết bị)
-- =======================================================================

INSERT INTO DETAILED_LOCATION (room_name, floor_id) VALUES
                                                        (N'Phòng Máy chủ (Server Room) - Tủ Rack 01', 1), (N'Phòng Máy chủ (Server Room) - Tủ Rack 02', 1), (N'Phòng Kỹ thuật Điện - Tủ IDF 1', 2),
                                                        (N'Phòng Kỹ thuật Điện - Tủ IDF 2', 3), (N'Phòng Kỹ thuật Điện - Tủ IDF 3', 4), (N'Văn phòng Ban Giám đốc', 5),
                                                        (N'Phòng IT - Chi nhánh Cầu Giấy', 6), (N'Kho Thiết bị IT', 7), (N'Phòng Server DC - Rack A1', 12),
                                                        (N'Phòng Server DC - Rack A2', 12), (N'Phòng Server DC - Rack B1', 13), (N'Phòng Họp lớn - Tầng 1', 1),
                                                        (N'Khu vực Lễ tân', 1), (N'Phòng Kế toán - Cụm máy 1', 2), (N'Phòng Sales - Cụm máy 1', 3),
                                                        (N'Khu vực Kho xưởng', 14), (N'Phòng Kỹ thuật - CN Hải Phòng', 15), (N'Phòng Server - CN Đà Nẵng', 11),
                                                        (N'Phòng Đào tạo 1', 20), (N'Tủ Rack tầng 1 - CN Cần Thơ', 16);

-- [SỬA]: Đổi device_model thành serial_number và thay thế data tương ứng
INSERT INTO DEVICE (hostname, device_status, serial_number, manufacturer_id, device_type_id, detailed_location_id, supplier_id) VALUES
                                                                                                                                    (N'RTR-CORE-01', N'Online', N'SN-CISC-4451-01', 1, 1, 1, 1), (N'SW-CORE-01', N'Online', N'SN-CISC-9300-01', 1, 2, 1, 1),
                                                                                                                                    (N'FW-EDGE-01', N'Online', N'SN-FORTI-200F-01', 5, 4, 1, 2), (N'SRV-DC-01', N'Online', N'SN-DELL-R740-01', 2, 5, 9, 3),
                                                                                                                                    (N'SRV-DB-01', N'Online', N'SN-HP-DL380-01', 3, 5, 10, 4), (N'SW-ACC-F2', N'Online', N'SN-CISC-9200-01', 1, 3, 3, 1),
                                                                                                                                    (N'SW-ACC-F3', N'Online', N'SN-ARUB-2930-01', 7, 3, 4, 1), (N'PC-IT-001', N'In Use', N'SN-DELL-7090-01', 2, 6, 7, 5),
                                                                                                                                    (N'LAP-MNG-001', N'In Use', N'SN-LENO-X1-01', 8, 7, 6, 6), (N'LAP-SAL-001', N'In Use', N'SN-ASUS-EXP-01', 10, 7, 15, 6),
                                                                                                                                    (N'PRN-ACC-01', N'Online', N'SN-HP-M404-01', 3, 8, 14, 5), (N'AP-WIFI-01', N'Online', N'SN-UBIQ-ACPRO-01', 13, 9, 13, 7),
                                                                                                                                    (N'NAS-STG-01', N'Online', N'SN-SYNO-DS920-01', 1, 10, 8, 5), (N'CAM-ENT-01', N'Online', N'SN-HIKV-2CD-01', 1, 13, 13, 8),
                                                                                                                                    (N'UPS-SRV-01', N'Online', N'SN-APC-3000-01', 1, 14, 1, 1), (N'PHONE-IT-01', N'In Use', N'SN-CISC-7821-01', 1, 12, 7, 1),
                                                                                                                                    (N'RTR-BRANCH-01', N'Online', N'SN-MIKRO-4011-01', 12, 1, 18, 9), (N'SW-BRANCH-01', N'Online', N'SN-CISC-1000-01', 1, 3, 18, 9),
                                                                                                                                    (N'PC-HR-001', N'In Use', N'SN-DELL-3080-01', 2, 6, 14, 5), (N'LAP-IT-001', N'Offline', N'SN-MAC-14-01', 9, 7, 8, 6);

-- =======================================================================
-- 4. INSERT DỮ LIỆU CÁC BẢNG MỨC 4 (Giao diện, Phân bổ, Bảo trì)
-- =======================================================================

-- [SỬA]: Đổi allocate_date thành actived_date
INSERT INTO DEVICE_ALLOCATION (device_id, employee_id, active_date, recall_date) VALUES
                                                                                     (8, 1, '2023-01-10', NULL), (9, 20, '2023-02-15', NULL), (10, 5, '2023-03-20', NULL), (19, 3, '2023-04-05', NULL),
                                                                                     (20, 2, '2023-05-10', '2024-01-10'), (16, 1, '2023-01-15', NULL), (8, 2, '2022-01-10', '2023-01-05'),
                                                                                     (4, 1, '2022-06-01', NULL), (5, 1, '2022-06-01', NULL), (10, 6, '2022-03-20', '2023-03-15'),
                                                                                     (11, 4, '2023-06-01', NULL), (9, 19, '2022-02-15', '2023-02-10'), (19, 4, '2022-04-05', '2023-04-01'),
                                                                                     (8, 11, '2021-01-10', '2022-01-05'), (10, 15, '2021-03-20', '2022-03-15'), (16, 2, '2022-01-15', '2023-01-10'),
                                                                                     (20, 1, '2024-01-15', NULL), (19, 13, '2021-04-05', '2022-04-01'), (9, 18, '2021-02-15', '2022-02-10'), (10, 14, '2020-03-20', '2021-03-15');

INSERT INTO MAINTENANCE_LOG (device_id, maintenance_date, maintenance_content, maintenance_employee) VALUES
                                                                                                         (1, '2023-06-15', N'Nâng cấp Firmware iOS lên bản 16.12', N'Nguyễn Trọng Tài'), (3, '2023-07-20', N'Cập nhật Rule Firewall định kỳ', N'Trần Tuấn Anh'),
                                                                                                         (4, '2023-08-10', N'Bổ sung thêm 64GB RAM', N'Nguyễn Trọng Tài'), (5, '2023-09-05', N'Thay thế ổ cứng HDD bị lỗi (RAID 5 rebuild)', N'Trần Tuấn Anh'),
                                                                                                         (12, '2023-10-12', N'Khởi động lại do treo tiến trình', N'Nguyễn Trọng Tài'), (15, '2023-11-20', N'Thay ắc quy định kỳ 2 năm', N'Trần Tuấn Anh'),
                                                                                                         (8, '2023-12-01', N'Cài lại Windows 10 do virus', N'Nguyễn Trọng Tài'), (11, '2024-01-15', N'Thay hộp mực in', N'Trần Tuấn Anh'),
                                                                                                         (2, '2024-02-10', N'Vệ sinh bụi quạt tản nhiệt', N'Nguyễn Trọng Tài'), (14, '2024-03-05', N'Chỉnh lại góc quay camera', N'Trần Tuấn Anh'),
                                                                                                         (17, '2023-05-10', N'Cấu hình VPN Site-to-Site mới', N'Nguyễn Trọng Tài'), (18, '2023-06-25', N'Khai báo thêm VLAN 40', N'Trần Tuấn Anh'),
                                                                                                         (13, '2023-07-30', N'Cấu hình backup dữ liệu lên Cloud', N'Nguyễn Trọng Tài'), (9, '2023-08-15', N'Bảo hành màn hình bị sọc', N'Nhà cung cấp Phong Vũ'),
                                                                                                         (20, '2023-09-10', N'Vệ sinh bàn phím, dán keo tản nhiệt', N'Trần Tuấn Anh'), (6, '2023-10-05', N'Thay thế module SFP quang', N'Nguyễn Trọng Tài'),
                                                                                                         (7, '2023-11-12', N'Backup cấu hình định kỳ', N'Trần Tuấn Anh'), (10, '2023-12-20', N'Cài đặt phần mềm Misa', N'Nguyễn Trọng Tài'),
                                                                                                         (16, '2024-01-25', N'Đổi tên hiển thị trên màn hình IP Phone', N'Trần Tuấn Anh'), (1, '2024-02-28', N'Kiểm tra băng thông cổng WAN', N'Nguyễn Trọng Tài');

-- 1. CHÈN DỮ LIỆU BẢNG INTERFACE (20 dòng)
INSERT INTO INTERFACE (interface_name, mac_port, port_status, device_id) VALUES
                                                                             (N'GigabitEthernet0/0/0', N'AA:BB:CC:DD:EE:01', N'Up', 1),
                                                                             (N'GigabitEthernet0/0/1', N'AA:BB:CC:DD:EE:02', N'Up', 1),
                                                                             (N'Eth1/1', N'AA:BB:CC:DD:EE:03', N'Up', 2),
                                                                             (N'Eth1/2', N'AA:BB:CC:DD:EE:04', N'Up', 2),
                                                                             (N'Eth1/24', N'AA:BB:CC:DD:EE:05', N'Up', 2),
                                                                             (N'WAN1', N'AA:BB:CC:DD:EE:06', N'Up', 3),
                                                                             (N'LAN1', N'AA:BB:CC:DD:EE:07', N'Up', 3),
                                                                             (N'eth0', N'AA:BB:CC:DD:EE:08', N'Up', 4),
                                                                             (N'eth1', N'AA:BB:CC:DD:EE:09', N'Down', 4),
                                                                             (N'eth0', N'AA:BB:CC:DD:EE:10', N'Up', 5),
                                                                             (N'GigabitEthernet1/0/1', N'AA:BB:CC:DD:EE:11', N'Up', 6),
                                                                             (N'GigabitEthernet1/0/24', N'AA:BB:CC:DD:EE:12', N'Up', 6),
                                                                             (N'Port 1', N'AA:BB:CC:DD:EE:13', N'Up', 7),
                                                                             (N'Ethernet', N'AA:BB:CC:DD:EE:14', N'Up', 8),
                                                                             (N'Wi-Fi', N'AA:BB:CC:DD:EE:15', N'Up', 9),
                                                                             (N'Ethernet', N'AA:BB:CC:DD:EE:16', N'Up', 10),
                                                                             (N'Ethernet', N'AA:BB:CC:DD:EE:17', N'Up', 11),
                                                                             (N'LAN', N'AA:BB:CC:DD:EE:18', N'Up', 12),
                                                                             (N'eth0', N'AA:BB:CC:DD:EE:19', N'Up', 13),
                                                                             (N'ether1', N'AA:BB:CC:DD:EE:20', N'Up', 17);
GO

-- 2. CHÈN DỮ LIỆU BẢNG CONNECTION (20 dòng - Sử dụng port_start và port_end)
INSERT INTO CONNECTION (port_start, port_end, cable_type) VALUES
                                                              (1, 6, N'Cáp mạng Cat6'),          -- Router G0/0/0 nối Firewall WAN1
                                                              (2, 3, N'Cáp quang Single-mode'),  -- Router G0/0/1 nối Switch Core Eth1/1
                                                              (7, 4, N'Cáp quang Multi-mode'),   -- Firewall LAN1 nối Switch Core Eth1/2
                                                              (5, 12, N'Cáp quang Multi-mode'),  -- Switch Core Eth1/24 nối Switch Tầng 2 G1/0/24
                                                              (11, 14, N'Cáp mạng Cat5e'),       -- Switch Tầng 2 G1/0/1 nối PC IT
                                                              (11, 17, N'Cáp mạng Cat6'),        -- Switch Tầng 2 nối Máy in
                                                              (11, 18, N'Cáp mạng Cat6'),        -- Switch Tầng 2 nối Wifi AP
                                                              (11, 16, N'Cáp mạng Cat6'),        -- Switch Tầng 2 nối PC Sales
                                                              (5, 13, N'Cáp quang Multi-mode'),  -- Switch Core nối Switch Tầng 3
                                                              (3, 8, N'Cáp mạng Cat6'),          -- Switch Core nối Server DC
                                                              (4, 10, N'Cáp mạng Cat6'),         -- Switch Core nối Server DB
                                                              (12, 19, N'Cáp mạng Cat6'),        -- Switch Tầng 2 nối NAS
                                                              (11, 20, N'Cáp quang Single-mode'),-- Switch Tầng 2 nối Router Chi nhánh
                                                              (1, 2, N'Cáp mạng Cat6'),          -- Test connection
                                                              (3, 5, N'Cáp quang Multi-mode'),   -- Test connection
                                                              (6, 7, N'Cáp mạng Cat6'),          -- Test connection
                                                              (8, 9, N'Cáp mạng Cat6'),          -- Test connection
                                                              (10, 11, N'Cáp mạng Cat6'),        -- Test connection
                                                              (13, 15, N'Cáp mạng Cat6'),        -- Test connection
                                                              (16, 18, N'Cáp mạng Cat5e');       -- Test connection
GO

INSERT INTO IP_ADDRESS (ip_address_id, ip_state, subnet_id, interface_id) VALUES
                                                                              (N'192.168.10.1', N'Active', 1, 1), (N'10.0.0.1', N'Active', 20, 2),
                                                                              (N'10.0.0.2', N'Active', 20, 3), (N'10.0.0.3', N'Active', 20, 4),
                                                                              (N'192.168.10.254', N'Active', 1, 6), (N'10.10.100.10', N'Active', 10, 8),
                                                                              (N'10.10.100.11', N'Active', 10, 10), (N'192.168.10.50', N'Active', 1, 14),
                                                                              (N'192.168.50.15', N'Active', 5, 15), (N'192.168.40.20', N'Active', 4, 16),
                                                                              (N'10.10.110.5', N'Active', 11, 17), (N'10.10.120.5', N'Active', 12, 18),
                                                                              (N'192.168.10.100', N'Active', 1, 19), (N'192.168.20.1', N'Available', 2, NULL),
                                                                              (N'192.168.20.2', N'Available', 2, NULL), (N'192.168.20.3', N'Available', 2, NULL),
                                                                              (N'192.168.30.1', N'Available', 3, NULL), (N'192.168.30.2', N'Available', 3, NULL),
                                                                              (N'10.10.100.12', N'Reserved', 10, NULL), (N'10.10.100.13', N'Reserved', 10, NULL);

-- [SỬA]: Đổi reset_time thành recall_time
INSERT INTO IP_HISTORY (ip_address_id, mac_address, lease_time, recall_time) VALUES
                                                                                 ('192.168.10.50', N'AA:BB:CC:DD:EE:14', '2023-01-10 08:00:00', NULL),
                                                                                 ('192.168.50.15', N'AA:BB:CC:DD:EE:15', '2023-02-15 08:30:00', NULL),
                                                                                 ('192.168.40.20', N'AA:BB:CC:DD:EE:16', '2023-03-20 09:00:00', NULL),
                                                                                 ('192.168.20.1', N'FF:EE:DD:CC:BB:01', '2023-04-01 08:00:00', '2023-04-01 17:00:00'),
                                                                                 ('192.168.20.2', N'FF:EE:DD:CC:BB:02', '2023-04-02 08:15:00', '2023-04-02 17:30:00'),
                                                                                 ('192.168.20.3', N'FF:EE:DD:CC:BB:03', '2023-04-03 07:45:00', '2023-04-03 18:00:00'),
                                                                                 ('192.168.30.1', N'FF:EE:DD:CC:BB:04', '2023-04-04 08:30:00', '2023-04-04 16:45:00'),
                                                                                 ('192.168.30.2', N'FF:EE:DD:CC:BB:05', '2023-04-05 09:10:00', '2023-04-05 17:20:00'),
                                                                                 ('192.168.20.1', N'FF:EE:DD:CC:BB:06', '2023-04-06 08:05:00', '2023-04-06 17:15:00'),
                                                                                 ('192.168.20.2', N'FF:EE:DD:CC:BB:07', '2023-04-07 08:20:00', '2023-04-07 18:30:00'),
                                                                                 ('192.168.20.3', N'FF:EE:DD:CC:BB:08', '2023-04-08 07:55:00', '2023-04-08 16:50:00'),
                                                                                 ('192.168.30.1', N'FF:EE:DD:CC:BB:09', '2023-04-09 08:40:00', '2023-04-09 17:40:00'),
                                                                                 ('192.168.30.2', N'FF:EE:DD:CC:BB:10', '2023-04-10 09:25:00', '2023-04-10 18:10:00'),
                                                                                 ('192.168.20.1', N'FF:EE:DD:CC:BB:11', '2023-04-11 08:10:00', '2023-04-11 17:05:00'),
                                                                                 ('192.168.20.2', N'FF:EE:DD:CC:BB:12', '2023-04-12 08:35:00', '2023-04-12 17:55:00'),
                                                                                 ('192.168.20.3', N'FF:EE:DD:CC:BB:13', '2023-04-13 07:50:00', '2023-04-13 16:35:00'),
                                                                                 ('192.168.30.1', N'FF:EE:DD:CC:BB:14', '2023-04-14 08:45:00', '2023-04-14 18:25:00'),
                                                                                 ('192.168.30.2', N'FF:EE:DD:CC:BB:15', '2023-04-15 09:15:00', '2023-04-15 17:35:00'),
                                                                                 ('192.168.20.1', N'FF:EE:DD:CC:BB:16', '2023-04-16 08:25:00', '2023-04-16 17:45:00'),
                                                                                 ('192.168.20.2', N'FF:EE:DD:CC:BB:17', '2023-04-17 08:50:00', '2023-04-17 18:15:00');

