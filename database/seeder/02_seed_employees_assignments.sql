/* ============================================================================
 * File: database/seeder/02_seed_employees_assignments.sql
 * Mô tả: Thêm dữ liệu mẫu cho:
 *        - dbo.Employees           (18 cán bộ, giảng viên: 16 Active, 1 OnLeave, 1 Terminated)
 *        - dbo.EmployeeDepartments (27 phân công, trong đó 6 cán bộ kiêm nhiệm 2-3 đơn vị
 *                                   và 3 bản ghi lịch sử Ended)
 * Kịch bản kiêm nhiệm nổi bật:
 *   - NV003 (login_emp_01): Chính CNTT (GVC 0.30) + Kiêm nhiệm DT (PTKP 0.45) -> MAX = 0.45
 *   - NV006               : Chính DT (CV 0.15) + Kiêm nhiệm CNTT (GV 0.20) -> Trưởng khoa CNTT vẫn thấy
 *   - NV007               : Chính CT (TKP 0.60) + Kiêm nhiệm CNTT (GVC 0.30) + Kiêm nhiệm KTQL (GV 0.20)
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

-- 1. Thêm 18 hồ sơ nhân sự gốc
INSERT INTO dbo.Employees (
    EmployeeCode, FullName, Gender, DateOfBirth, CitizenID,
    Email, PhoneNumber, Address, HireDate, Status
)
SELECT
    v.EmployeeCode, v.FullName, v.Gender, v.DateOfBirth, v.CitizenID,
    v.Email, v.PhoneNumber, v.Address, v.HireDate, v.Status
FROM (VALUES
    ('NV001', N'Trần Thị Minh Hạnh',   N'Nữ',  '1982-04-12', '001182001001', 'hanhttm@tlu.edu.vn',  '0912000101', N'Quận Đống Đa, Hà Nội',     '2008-09-01', 'Active'),
    ('NV002', N'Nguyễn Văn Hùng',      N'Nam', '1978-08-20', '001078001002', 'hungnv@tlu.edu.vn',   '0912000102', N'Quận Thanh Xuân, Hà Nội',  '2005-09-01', 'Active'),
    ('NV003', N'Lê Quang Dũng',        N'Nam', '1986-03-15', '001086001003', 'dunglq@tlu.edu.vn',   '0912000103', N'Quận Cầu Giấy, Hà Nội',    '2012-09-01', 'Active'),
    ('NV004', N'Phạm Quốc Bảo',        N'Nam', '1991-11-05', '001091001004', 'baopq@tlu.edu.vn',    '0912000104', N'Quận Hai Bà Trưng, Hà Nội','2017-09-01', 'Active'),
    ('NV005', N'Đỗ Hoàng Nam',         N'Nam', '1984-06-18', '001084001005', 'namdh@tlu.edu.vn',    '0912000105', N'Quận Ba Đình, Hà Nội',     '2010-09-01', 'Active'),
    ('NV006', N'Vũ Thị Thu Trang',     N'Nữ',  '1990-02-24', '001190001006', 'trangvtt@tlu.edu.vn', '0912000106', N'Quận Đống Đa, Hà Nội',     '2015-03-01', 'Active'),
    ('NV007', N'Bùi Mạnh Cường',       N'Nam', '1979-09-10', '001079001007', 'cuongbm@tlu.edu.vn',  '0912000107', N'Quận Nam Từ Liêm, Hà Nội', '2006-09-01', 'Active'),
    ('NV008', N'Hoàng Thị Lan Anh',    N'Nữ',  '1985-12-02', '001185001008', 'anhhtl@tlu.edu.vn',   '0912000108', N'Quận Hoàn Kiếm, Hà Nội',   '2011-09-01', 'Active'),
    ('NV009', N'Ngô Đức Thắng',        N'Nam', '1980-05-27', '001080001009', 'thangnd@tlu.edu.vn',  '0912000109', N'Quận Tây Hồ, Hà Nội',      '2007-09-01', 'Active'),
    ('NV010', N'Nguyễn Thị Mai Phương',N'Nữ',  '1988-07-19', '001188001010', 'phuongntm@tlu.edu.vn','0912000110', N'Quận Hoàng Mai, Hà Nội',   '2014-09-01', 'Active'),
    ('NV011', N'Trịnh Xuân Kiên',      N'Nam', '1993-01-14', '001093001011', 'kientx@tlu.edu.vn',   '0912000111', N'Quận Hà Đông, Hà Nội',     '2019-09-01', 'Active'),
    ('NV012', N'Đặng Thu Hà',          N'Nữ',  '1992-10-08', '001192001012', 'hadt@tlu.edu.vn',     '0912000112', N'Quận Cầu Giấy, Hà Nội',    '2018-09-01', 'Active'),
    ('NV013', N'Phan Văn Tuấn',        N'Nam', '1987-04-30', '001087001013', 'tuanpv@tlu.edu.vn',   '0912000113', N'Quận Long Biên, Hà Nội',   '2013-09-01', 'Active'),
    ('NV014', N'Lý Thị Ngọc Bích',     N'Nữ',  '1994-08-11', '001194001014', 'bichltn@tlu.edu.vn',  '0912000114', N'Quận Thanh Xuân, Hà Nội',  '2020-09-01', 'Active'),
    ('NV015', N'Cao Minh Hiếu',        N'Nam', '1996-05-03', '001096001015', 'hieucm@tlu.edu.vn',   '0912000115', N'Quận Đống Đa, Hà Nội',     '2023-03-01', 'Active'),
    ('NV016', N'Tạ Thị Kim Oanh',      N'Nữ',  '1989-09-21', '001189001016', 'oanhttk@tlu.edu.vn',  '0912000116', N'Quận Bắc Từ Liêm, Hà Nội', '2016-09-01', 'Active'),
    ('NV017', N'Dương Văn Lợi',        N'Nam', '1991-03-17', '001091001017', 'loidv@tlu.edu.vn',    '0912000117', N'Quận Hà Đông, Hà Nội',     '2018-03-01', 'OnLeave'),
    ('NV018', N'Võ Thành Trung',       N'Nam', '1995-11-29', '001095001018', 'trungvt@tlu.edu.vn',  '0912000118', N'Quận Hoàng Mai, Hà Nội',   '2021-03-01', 'Terminated')
) AS v (
    EmployeeCode, FullName, Gender, DateOfBirth, CitizenID,
    Email, PhoneNumber, Address, HireDate, Status
)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Employees e WHERE e.EmployeeCode = v.EmployeeCode
);
GO

-- 2. Thêm 27 bản ghi phân công công tác chính & kiêm nhiệm (N-N)
;WITH SeedAssignments (EmployeeCode, DepartmentCode, PositionCode, IsPrimary, StartDate, EndDate, Status) AS (
    SELECT * FROM (VALUES
        -- Nhóm tài khoản demo chính (Bảng 2.4)
        ('NV001', 'TCCB', 'TKP',  1, '2018-01-01', NULL,         'Active'), -- login_hr_01
        ('NV002', 'CNTT', 'TKP',  1, '2017-09-01', NULL,         'Active'), -- login_mgr_cntt
        ('NV003', 'CNTT', 'GVC',  1, '2018-09-01', NULL,         'Active'), -- login_emp_01 (Chính CNTT)
        ('NV003', 'DT',   'PTKP', 0, '2022-01-01', NULL,         'Active'), -- login_emp_01 (Kiêm nhiệm DT - HS cao hơn!)
        ('NV004', 'CT',   'GV',   1, '2017-09-01', NULL,         'Active'), -- login_emp_02

        -- 5 cán bộ kiêm nhiệm nhiều phòng ban khác (tổng 6 cán bộ kiêm nhiệm N-N)
        ('NV005', 'CNTT', 'PTKP', 1, '2019-09-01', NULL,         'Active'),
        ('NV005', 'DT',   'CV',   0, '2023-01-01', NULL,         'Active'),
        ('NV006', 'DT',   'CV',   1, '2015-03-01', NULL,         'Active'),
        ('NV006', 'CNTT', 'GV',   0, '2021-09-01', NULL,         'Active'), -- Kiêm nhiệm tại CNTT (IsPrimary = 0)
        ('NV007', 'CT',   'TKP',  1, '2016-09-01', NULL,         'Active'),
        ('NV007', 'CNTT', 'GVC',  0, '2020-09-01', NULL,         'Active'), -- Kiêm nhiệm đồng thời 3 đơn vị
        ('NV007', 'KTQL', 'GV',   0, '2022-09-01', NULL,         'Active'),
        ('NV008', 'KTQL', 'PTKP', 1, '2019-01-01', NULL,         'Active'),
        ('NV008', 'DT',   'GV',   0, '2023-09-01', NULL,         'Active'),
        ('NV009', 'KTQL', 'TKP',  1, '2017-01-01', NULL,         'Active'),
        ('NV009', 'TCCB', 'CV',   0, '2024-01-01', NULL,         'Active'),

        -- Cán bộ, giảng viên công tác 1 đơn vị (kèm lịch sử phân công đã kết thúc)
        ('NV010', 'CNTT', 'GVC',  1, '2014-09-01', NULL,         'Active'),
        ('NV010', 'DT',   'CV',   0, '2020-09-01', '2022-08-31', 'Ended'),  -- Lịch sử kiêm nhiệm đã kết thúc
        ('NV011', 'CNTT', 'GV',   1, '2019-09-01', NULL,         'Active'),
        ('NV012', 'CT',   'GV',   1, '2018-09-01', '2021-08-31', 'Ended'),  -- Lịch sử điều chuyển đơn vị
        ('NV012', 'CNTT', 'GV',   1, '2021-09-01', NULL,         'Active'),
        ('NV013', 'CT',   'GVC',  1, '2013-09-01', NULL,         'Active'),
        ('NV014', 'KTQL', 'GV',   1, '2020-09-01', NULL,         'Active'),
        ('NV015', 'TCCB', 'CV',   1, '2023-03-01', NULL,         'Active'),
        ('NV016', 'DT',   'TKP',  1, '2021-01-01', NULL,         'Active'),
        ('NV017', 'CT',   'GV',   1, '2018-03-01', NULL,         'Active'), -- Nhân sự đang tạm nghỉ (OnLeave)
        ('NV018', 'KTQL', 'CV',   1, '2021-03-01', '2025-12-31', 'Ended')   -- Nhân sự đã nghỉ việc (Terminated)
    ) AS s (EmployeeCode, DepartmentCode, PositionCode, IsPrimary, StartDate, EndDate, Status)
)
INSERT INTO dbo.EmployeeDepartments (
    EmployeeID, DepartmentID, PositionID, IsPrimary, StartDate, EndDate, Status
)
SELECT
    e.EmployeeID,
    d.DepartmentID,
    p.PositionID,
    CAST(sa.IsPrimary AS BIT),
    CAST(sa.StartDate AS DATE),
    CAST(sa.EndDate AS DATE),
    sa.Status
FROM SeedAssignments sa
INNER JOIN dbo.Employees   e ON e.EmployeeCode   = sa.EmployeeCode
INNER JOIN dbo.Departments d ON d.DepartmentCode = sa.DepartmentCode
INNER JOIN dbo.Positions   p ON p.PositionCode   = sa.PositionCode
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.EmployeeDepartments ed
    WHERE ed.EmployeeID   = e.EmployeeID
      AND ed.DepartmentID = d.DepartmentID
      AND ed.StartDate    = CAST(sa.StartDate AS DATE)
);
GO
