/* ============================================================================
 * File: database/seeder/03_seed_contracts_accounts.sql
 * Mô tả: Thêm dữ liệu mẫu cho:
 *        - dbo.Contracts    (24 hợp đồng lao động: 17 Active, 6 Expired, 1 Terminated)
 *        - dbo.UserAccounts (5 bản ghi ánh xạ SQL User mẫu khớp Bảng 2.4 báo cáo)
 *        - dbo.AuditLogs    (2 bản ghi kiểm toán minh họa ban đầu)
 * Ràng buộc đảm bảo:
 *   - Mỗi nhân sự Active/OnLeave (NV001..NV017) có đúng 1 hợp đồng Active, không chồng lấn.
 *   - NV018 (Terminated) chỉ có hợp đồng Terminated (dùng kiểm thử Trigger chặn ký HĐ mới).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

-- 1. Thêm 24 hợp đồng lao động mẫu
;WITH SeedContracts (ContractNumber, EmployeeCode, ContractType, SignedDate, StartDate, EndDate, BaseSalary, Status, Note) AS (
    SELECT * FROM (VALUES
        -- 6 hợp đồng lịch sử đã hết hạn (Expired) nối tiếp trước hợp đồng hiện hành
        ('HD-2008-001', 'NV001', 'FixedTerm',  '2008-08-25', '2008-09-01', '2011-08-31', 9500000.00,  'Expired',    N'Hợp đồng xác định thời hạn giai đoạn đầu'),
        ('HD-2005-002', 'NV002', 'FixedTerm',  '2005-08-25', '2005-09-01', '2008-08-31', 10500000.00, 'Expired',    N'Hợp đồng giảng viên giai đoạn đầu'),
        ('HD-2012-003', 'NV003', 'FixedTerm',  '2012-08-25', '2012-09-01', '2015-08-31', 10000000.00, 'Expired',    N'Hợp đồng xác định thời hạn 3 năm'),
        ('HD-2010-005', 'NV005', 'FixedTerm',  '2010-08-25', '2010-09-01', '2013-08-31', 10200000.00, 'Expired',    N'Hợp đồng xác định thời hạn 3 năm'),
        ('HD-2006-007', 'NV007', 'FixedTerm',  '2006-08-25', '2006-09-01', '2009-08-31', 11000000.00, 'Expired',    N'Hợp đồng giảng viên giai đoạn đầu'),
        ('HD-2014-010', 'NV010', 'Probation',  '2014-08-28', '2014-09-01', '2014-11-30', 8500000.00,  'Expired',    N'Hợp đồng thử việc 3 tháng'),

        -- 17 hợp đồng đang hiệu lực (Active) cho NV001..NV017 (không chồng lấn)
        ('HD-2011-001', 'NV001', 'Indefinite', '2011-08-25', '2011-09-01', NULL,         18500000.00, 'Active',     N'Hợp đồng không xác định thời hạn - Trưởng phòng TC-CB'),
        ('HD-2008-002', 'NV002', 'Indefinite', '2008-08-25', '2008-09-01', NULL,         22000000.00, 'Active',     N'Hợp đồng không xác định thời hạn - Trưởng khoa CNTT'),
        ('HD-2015-003', 'NV003', 'Indefinite', '2015-08-25', '2015-09-01', NULL,         16000000.00, 'Active',     N'Giảng viên chính CNTT kiêm Phó trưởng phòng Đào tạo'),
        ('HD-2023-004', 'NV004', 'FixedTerm',  '2023-08-25', '2023-09-01', '2026-08-31', 13500000.00, 'Active',     N'Hợp đồng xác định thời hạn 3 năm - Khoa Công trình'),
        ('HD-2013-005', 'NV005', 'Indefinite', '2013-08-25', '2013-09-01', NULL,         17500000.00, 'Active',     N'Phó trưởng khoa CNTT kiêm nhiệm Phòng Đào tạo'),
        ('HD-2022-006', 'NV006', 'FixedTerm',  '2022-02-25', '2022-03-01', '2027-02-28', 12800000.00, 'Active',     N'Chuyên viên Phòng Đào tạo kiêm giảng viên CNTT'),
        ('HD-2009-007', 'NV007', 'Indefinite', '2009-08-25', '2009-09-01', NULL,         21500000.00, 'Active',     N'Trưởng khoa Công trình kiêm nhiệm CNTT và KTQL'),
        ('HD-2016-008', 'NV008', 'Indefinite', '2016-08-25', '2016-09-01', NULL,         16800000.00, 'Active',     N'Phó trưởng khoa KTQL kiêm nhiệm Phòng Đào tạo'),
        ('HD-2012-009', 'NV009', 'Indefinite', '2012-08-25', '2012-09-01', NULL,         20500000.00, 'Active',     N'Trưởng khoa KTQL kiêm nhiệm Phòng TC-CB'),
        ('HD-2015-010', 'NV010', 'Indefinite', '2014-11-28', '2014-12-01', NULL,         15200000.00, 'Active',     N'Giảng viên chính Khoa CNTT'),
        ('HD-2023-011', 'NV011', 'FixedTerm',  '2023-08-28', '2023-09-01', '2026-08-31', 12500000.00, 'Active',     N'Giảng viên Khoa CNTT'),
        ('HD-2021-012', 'NV012', 'Indefinite', '2021-08-25', '2021-09-01', NULL,         13200000.00, 'Active',     N'Điều chuyển từ Khoa Công trình sang Khoa CNTT'),
        ('HD-2017-013', 'NV013', 'Indefinite', '2017-08-25', '2017-09-01', NULL,         15800000.00, 'Active',     N'Giảng viên chính Khoa Công trình'),
        ('HD-2024-014', 'NV014', 'FixedTerm',  '2024-08-25', '2024-09-01', '2027-08-31', 12000000.00, 'Active',     N'Giảng viên Khoa Kinh tế và Quản lý'),
        ('HD-2026-015', 'NV015', 'Probation',  '2026-01-25', '2026-02-01', '2026-07-31', 10500000.00, 'Active',     N'Hợp đồng thử việc chuyên viên Phòng TC-CB'),
        ('HD-2021-016', 'NV016', 'Indefinite', '2020-12-28', '2021-01-01', NULL,         19000000.00, 'Active',     N'Trưởng phòng Đào tạo'),
        ('HD-2023-017', 'NV017', 'FixedTerm',  '2023-02-25', '2023-03-01', '2027-02-28', 13000000.00, 'Active',     N'Cán bộ đang tạm nghỉ học nghiên cứu sinh'),

        -- 1 hợp đồng đã chấm dứt (Terminated) cho NV018
        ('HD-2021-018', 'NV018', 'FixedTerm',  '2021-02-25', '2021-03-01', '2025-12-31', 11500000.00, 'Terminated', N'Đã nghỉ việc theo nguyện vọng cá nhân cuối năm 2025')
    ) AS c (ContractNumber, EmployeeCode, ContractType, SignedDate, StartDate, EndDate, BaseSalary, Status, Note)
)
INSERT INTO dbo.Contracts (
    ContractNumber, EmployeeID, ContractType, SignedDate,
    StartDate, EndDate, BaseSalary, Status, Note
)
SELECT
    sc.ContractNumber,
    e.EmployeeID,
    sc.ContractType,
    CAST(sc.SignedDate AS DATE),
    CAST(sc.StartDate AS DATE),
    CAST(sc.EndDate AS DATE),
    CAST(sc.BaseSalary AS DECIMAL(18,2)),
    sc.Status,
    sc.Note
FROM SeedContracts sc
INNER JOIN dbo.Employees e ON e.EmployeeCode = sc.EmployeeCode
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Contracts ct WHERE ct.ContractNumber = sc.ContractNumber
);
GO

-- 2. Thêm 5 bản ghi ánh xạ tài khoản mẫu (khớp Bảng 2.4 và mục 8 Định hướng)
;WITH SeedAccounts (SqlUserName, EmployeeCode, IsLocked) AS (
    SELECT * FROM (VALUES
        ('login_admin_01', NULL,    0), -- Tài khoản kỹ thuật quản trị (không gắn hồ sơ)
        ('login_hr_01',    'NV001', 0), -- Trưởng phòng Tổ chức - Cán bộ (role_hr)
        ('login_mgr_cntt', 'NV002', 0), -- Trưởng khoa CNTT (role_dept_manager)
        ('login_emp_01',   'NV003', 0), -- Giảng viên CNTT kiêm Phó phòng Đào tạo (role_employee)
        ('login_emp_02',   'NV004', 0)  -- Giảng viên Khoa Công trình (role_employee)
    ) AS a (SqlUserName, EmployeeCode, IsLocked)
)
INSERT INTO dbo.UserAccounts (SqlUserName, EmployeeID, IsLocked)
SELECT
    sa.SqlUserName,
    e.EmployeeID,
    CAST(sa.IsLocked AS BIT)
FROM SeedAccounts sa
LEFT JOIN dbo.Employees e ON e.EmployeeCode = sa.EmployeeCode
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.UserAccounts ua WHERE ua.SqlUserName = sa.SqlUserName
);
GO

-- 3. Thêm 2 bản ghi kiểm toán mẫu minh họa ban đầu (chỉ chèn khi bảng AuditLogs đang rỗng)
IF NOT EXISTS (SELECT 1 FROM dbo.AuditLogs)
BEGIN
    INSERT INTO dbo.AuditLogs (TableName, RecordID, ActionType, OldData, NewData, ExecutedBySqlUser)
    SELECT TOP (1)
        'Contracts',
        c.ContractID,
        'INSERT',
        NULL,
        N'{"ContractNumber":"' + c.ContractNumber + N'","Status":"' + c.Status + N'","BaseSalary":' + CAST(c.BaseSalary AS NVARCHAR(30)) + N'}',
        N'login_hr_01'
    FROM dbo.Contracts c
    WHERE c.ContractNumber = 'HD-2015-003';

    INSERT INTO dbo.AuditLogs (TableName, RecordID, ActionType, OldData, NewData, ExecutedBySqlUser)
    SELECT TOP (1)
        'Contracts',
        c.ContractID,
        'UPDATE',
        N'{"ContractNumber":"HD-2021-018","Status":"Active"}',
        N'{"ContractNumber":"HD-2021-018","Status":"Terminated"}',
        N'login_hr_01'
    FROM dbo.Contracts c
    WHERE c.ContractNumber = 'HD-2021-018';
END
GO
