/* ============================================================================
 * File: database/seeder/01_seed_departments_positions.sql
 * Mô tả: Thêm dữ liệu mẫu cho 2 bảng danh mục dùng chung:
 *        - dbo.Departments (5 đơn vị thuộc Trường Đại học Thủy lợi)
 *        - dbo.Positions   (5 chức vụ kèm hệ số phụ cấp AllowanceCoeff)
 * Lưu ý: Script idempotent (chỉ chèn khi mã chưa tồn tại).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

-- 1. Danh mục 5 đơn vị mẫu (Khoa / Phòng)
INSERT INTO dbo.Departments (DepartmentCode, DepartmentName, Description, PhoneNumber, Email, Status)
SELECT v.DepartmentCode, v.DepartmentName, v.Description, v.PhoneNumber, v.Email, v.Status
FROM (VALUES
    ('CNTT', N'Khoa Công nghệ thông tin', N'Đào tạo và nghiên cứu lĩnh vực Công nghệ thông tin, Kỹ thuật phần mềm và Trí tuệ nhân tạo', '02435632211', 'cntt@tlu.edu.vn',  'Active'),
    ('CT',   N'Khoa Công trình',          N'Đào tạo và nghiên cứu lĩnh vực Kỹ thuật xây dựng công trình thủy, giao thông và dân dụng', '02435632212', 'ct@tlu.edu.vn',    'Active'),
    ('KTQL', N'Khoa Kinh tế và Quản lý',  N'Đào tạo và nghiên cứu lĩnh vực Kinh tế xây dựng, Quản trị kinh doanh và Kế toán',         '02435632213', 'ktql@tlu.edu.vn',  'Active'),
    ('TCCB', N'Phòng Tổ chức - Cán bộ',   N'Tham mưu công tác tổ chức bộ máy, quản lý hồ sơ nhân sự, bổ nhiệm và hợp đồng lao động',   '02435632214', 'tccb@tlu.edu.vn',  'Active'),
    ('DT',   N'Phòng Đào tạo',            N'Quản lý kế hoạch đào tạo đại học, lịch giảng dạy và công tác học vụ toàn trường',          '02435632215', 'daotao@tlu.edu.vn','Active')
) AS v (DepartmentCode, DepartmentName, Description, PhoneNumber, Email, Status)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Departments d WHERE d.DepartmentCode = v.DepartmentCode
);
GO

-- 2. Danh mục 5 chức vụ và hệ số phụ cấp chức vụ
INSERT INTO dbo.Positions (PositionCode, PositionName, AllowanceCoeff, Status)
SELECT v.PositionCode, v.PositionName, v.AllowanceCoeff, v.Status
FROM (VALUES
    ('TKP',  N'Trưởng khoa/phòng',     CAST(0.60 AS DECIMAL(5,2)), 'Active'),
    ('PTKP', N'Phó trưởng khoa/phòng', CAST(0.45 AS DECIMAL(5,2)), 'Active'),
    ('GVC',  N'Giảng viên chính',      CAST(0.30 AS DECIMAL(5,2)), 'Active'),
    ('GV',   N'Giảng viên',            CAST(0.20 AS DECIMAL(5,2)), 'Active'),
    ('CV',   N'Chuyên viên',           CAST(0.15 AS DECIMAL(5,2)), 'Active')
) AS v (PositionCode, PositionName, AllowanceCoeff, Status)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Positions p WHERE p.PositionCode = v.PositionCode
);
GO
