/* ============================================================================
 * TỔNG HỢP SCRIPT KHỞI TẠO CSDL, 7 BẢNG CHUẨN 3NF VÀ DỮ LIỆU MẪU - QLHSNSDHTL
 * Đề tài: Quản lý hồ sơ nhân sự, phân công phòng ban và hợp đồng lao động
 *         tại Trường Đại học Thủy lợi
 *
 * Hướng dẫn chạy trên SQL Server Management Studio (SSMS):
 *   1. Mở file này trong SSMS (đã lưu chuẩn UTF-8 with BOM để hiển thị đúng tiếng Việt).
 *   2. Nhấn F5 (Execute) để tạo CSDL QLHSNSDHTL, 7 bảng + ràng buộc và thêm dữ liệu mẫu.
 *   3. Script có tính idempotent (chạy lại không gây lỗi trùng bảng hay trùng dữ liệu).
 *      Nếu muốn XÓA SẠCH CSDL cũ để tạo mới hoàn toàn, bỏ ghi chú khối DROP DATABASE
 *      ở phần 00_create_database.sql ngay bên dưới rồi nhấn F5.
 * ============================================================================ */

SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

-- ----------------------------------------------------------------------------
-- NGUỒN: database/migration/00_create_database.sql
-- ----------------------------------------------------------------------------
/* ============================================================================
 * File: database/migration/00_create_database.sql
 * Mô tả: Khởi tạo cơ sở dữ liệu QLHSNSDHTL (Quản lý hồ sơ nhân sự,
 *        phân công phòng ban và hợp đồng lao động - Trường ĐH Thủy lợi).
 * Lưu ý: Chạy bằng tài khoản có quyền tạo CSDL trong quá trình cài đặt ban đầu.
 * ============================================================================ */

USE master;
GO

-- (TÙY CHỌN) Bỏ ghi chú (Ctrl+K, Ctrl+U trong SSMS) khối lệnh dưới nếu muốn
-- XÓA SẠCH CSDL cũ để tạo lại hoàn toàn từ đầu:
-- IF DB_ID(N'QLHSNSDHTL') IS NOT NULL
-- BEGIN
--     ALTER DATABASE QLHSNSDHTL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
--     DROP DATABASE QLHSNSDHTL;
-- END
-- GO

IF DB_ID(N'QLHSNSDHTL') IS NULL
BEGIN
    CREATE DATABASE QLHSNSDHTL;
END
GO

USE QLHSNSDHTL;
GO

-- ----------------------------------------------------------------------------
-- NGUỒN: database/migration/01_create_departments.sql
-- ----------------------------------------------------------------------------
/* ============================================================================
 * File: database/migration/01_create_departments.sql
 * Mô tả: Bảng 1/7 - dbo.Departments (Danh mục phòng ban / khoa / đơn vị).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.Departments', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Departments (
        DepartmentID    INT           IDENTITY(1,1) NOT NULL,
        DepartmentCode  VARCHAR(20)                 NOT NULL,
        DepartmentName  NVARCHAR(100)               NOT NULL,
        Description     NVARCHAR(255)               NULL,
        PhoneNumber     VARCHAR(20)                 NULL,
        Email           VARCHAR(100)                NULL,
        Status          VARCHAR(20)                 NOT NULL
            CONSTRAINT DF_Departments_Status DEFAULT ('Active'),

        CONSTRAINT PK_Departments        PRIMARY KEY CLUSTERED (DepartmentID),
        CONSTRAINT UQ_Departments_Code   UNIQUE (DepartmentCode),
        CONSTRAINT UQ_Departments_Name   UNIQUE (DepartmentName),
        CONSTRAINT CK_Departments_Status CHECK (Status IN ('Active', 'Inactive'))
    );
END
GO

-- ----------------------------------------------------------------------------
-- NGUỒN: database/migration/02_create_positions.sql
-- ----------------------------------------------------------------------------
/* ============================================================================
 * File: database/migration/02_create_positions.sql
 * Mô tả: Bảng 2/7 - dbo.Positions (Danh mục chức vụ và hệ số phụ cấp chức vụ).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.Positions', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Positions (
        PositionID      INT            IDENTITY(1,1) NOT NULL,
        PositionCode    VARCHAR(20)                  NOT NULL,
        PositionName    NVARCHAR(100)                NOT NULL,
        AllowanceCoeff  DECIMAL(5,2)                 NOT NULL
            CONSTRAINT DF_Positions_AllowanceCoeff DEFAULT (0.00),
        Status          VARCHAR(20)                  NOT NULL
            CONSTRAINT DF_Positions_Status DEFAULT ('Active'),

        CONSTRAINT PK_Positions                PRIMARY KEY CLUSTERED (PositionID),
        CONSTRAINT UQ_Positions_Code           UNIQUE (PositionCode),
        CONSTRAINT UQ_Positions_Name           UNIQUE (PositionName),
        CONSTRAINT CK_Positions_AllowanceCoeff CHECK (AllowanceCoeff >= 0 AND AllowanceCoeff <= 5.00),
        CONSTRAINT CK_Positions_Status         CHECK (Status IN ('Active', 'Inactive'))
    );
END
GO

-- ----------------------------------------------------------------------------
-- NGUỒN: database/migration/03_create_employees.sql
-- ----------------------------------------------------------------------------
/* ============================================================================
 * File: database/migration/03_create_employees.sql
 * Mô tả: Bảng 3/7 - dbo.Employees (Hồ sơ nhân sự gốc - không gắn trực tiếp
 *        DepartmentID/PositionID để hỗ trợ quan hệ kiêm nhiệm nhiều đơn vị N-N).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.Employees', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Employees (
        EmployeeID    INT           IDENTITY(1,1) NOT NULL,
        EmployeeCode  VARCHAR(20)                 NOT NULL,
        FullName      NVARCHAR(100)               NOT NULL,
        Gender        NVARCHAR(10)                NULL,
        DateOfBirth   DATE                        NOT NULL,
        CitizenID     VARCHAR(20)                 NOT NULL,
        Email         VARCHAR(100)                NOT NULL,
        PhoneNumber   VARCHAR(20)                 NULL,
        Address       NVARCHAR(255)               NULL,
        HireDate      DATE                        NOT NULL,
        Status        VARCHAR(20)                 NOT NULL
            CONSTRAINT DF_Employees_Status DEFAULT ('Active'),

        CONSTRAINT PK_Employees           PRIMARY KEY CLUSTERED (EmployeeID),
        CONSTRAINT UQ_Employees_Code      UNIQUE (EmployeeCode),
        CONSTRAINT UQ_Employees_CitizenID UNIQUE (CitizenID),
        CONSTRAINT UQ_Employees_Email     UNIQUE (Email),
        CONSTRAINT CK_Employees_Gender    CHECK (Gender IS NULL OR Gender IN (N'Nam', N'Nữ', N'Khác')),
        CONSTRAINT CK_Employees_MinAge18  CHECK (HireDate >= DATEADD(YEAR, 18, DateOfBirth)),
        CONSTRAINT CK_Employees_Status    CHECK (Status IN ('Active', 'OnLeave', 'Terminated'))
    );
END
GO

-- Đồng bộ lại ràng buộc đủ 18 tuổi tròn nếu bảng đã được tạo từ phiên bản cũ dùng DATEDIFF
IF EXISTS (
    SELECT 1
    FROM sys.check_constraints
    WHERE name = N'CK_Employees_MinAge18'
      AND parent_object_id = OBJECT_ID(N'dbo.Employees')
      AND LOWER(definition) LIKE N'%datediff%'
)
BEGIN
    ALTER TABLE dbo.Employees DROP CONSTRAINT CK_Employees_MinAge18;
    ALTER TABLE dbo.Employees
        ADD CONSTRAINT CK_Employees_MinAge18 CHECK (HireDate >= DATEADD(YEAR, 18, DateOfBirth));
END
GO

-- ----------------------------------------------------------------------------
-- NGUỒN: database/migration/04_create_employee_departments.sql
-- ----------------------------------------------------------------------------
/* ============================================================================
 * File: database/migration/04_create_employee_departments.sql
 * Mô tả: Bảng 4/7 - dbo.EmployeeDepartments (Bảng trung gian N-N lưu quá trình
 *        công tác chính và kiêm nhiệm nhiều phòng ban kèm chức vụ độc lập).
 * Ràng buộc đặc thù:
 *   - UX_EmpDept_ActivePair : Chống trùng 2 phân công Active cùng (EmployeeID, DepartmentID)
 *   - UX_EmpDept_OnePrimary : Tối đa 1 đơn vị công tác chính Active tại một thời điểm
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.EmployeeDepartments', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.EmployeeDepartments (
        AssignmentID  INT          IDENTITY(1,1) NOT NULL,
        EmployeeID    INT                        NOT NULL,
        DepartmentID  INT                        NOT NULL,
        PositionID    INT                        NOT NULL,
        IsPrimary     BIT                        NOT NULL
            CONSTRAINT DF_EmpDept_IsPrimary DEFAULT (0),
        StartDate     DATE                       NOT NULL,
        EndDate       DATE                       NULL,
        Status        VARCHAR(20)                NOT NULL
            CONSTRAINT DF_EmpDept_Status DEFAULT ('Active'),

        CONSTRAINT PK_EmployeeDepartments PRIMARY KEY CLUSTERED (AssignmentID),
        CONSTRAINT FK_EmpDept_Employees   FOREIGN KEY (EmployeeID)   REFERENCES dbo.Employees (EmployeeID),
        CONSTRAINT FK_EmpDept_Departments FOREIGN KEY (DepartmentID) REFERENCES dbo.Departments (DepartmentID),
        CONSTRAINT FK_EmpDept_Positions   FOREIGN KEY (PositionID)   REFERENCES dbo.Positions (PositionID),
        CONSTRAINT CK_EmpDept_Dates       CHECK (EndDate IS NULL OR EndDate >= StartDate),
        CONSTRAINT CK_EmpDept_Status      CHECK (Status IN ('Active', 'Ended'))
    );
END
GO

-- Filtered Unique Index 1: Không trùng 2 phân công đang hiệu lực trong cùng 1 phòng ban
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = N'UX_EmpDept_ActivePair'
      AND object_id = OBJECT_ID(N'dbo.EmployeeDepartments')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX UX_EmpDept_ActivePair
        ON dbo.EmployeeDepartments (EmployeeID, DepartmentID)
        WHERE Status = 'Active';
END
GO

-- Filtered Unique Index 2: Mỗi nhân sự có tối đa 1 đơn vị công tác chính đang hiệu lực
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = N'UX_EmpDept_OnePrimary'
      AND object_id = OBJECT_ID(N'dbo.EmployeeDepartments')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX UX_EmpDept_OnePrimary
        ON dbo.EmployeeDepartments (EmployeeID)
        WHERE IsPrimary = 1 AND Status = 'Active';
END
GO

-- Chỉ mục hỗ trợ truy vấn lọc phạm vi N-N theo phòng ban
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = N'IX_EmpDept_Dept_Status_Emp'
      AND object_id = OBJECT_ID(N'dbo.EmployeeDepartments')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_EmpDept_Dept_Status_Emp
        ON dbo.EmployeeDepartments (DepartmentID, Status, EmployeeID)
        INCLUDE (PositionID, IsPrimary);
END
GO

-- ----------------------------------------------------------------------------
-- NGUỒN: database/migration/05_create_contracts.sql
-- ----------------------------------------------------------------------------
/* ============================================================================
 * File: database/migration/05_create_contracts.sql
 * Mô tả: Bảng 5/7 - dbo.Contracts (Hợp đồng lao động và lịch sử ký kết).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.Contracts', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Contracts (
        ContractID      INT            IDENTITY(1,1) NOT NULL,
        ContractNumber  VARCHAR(30)                  NOT NULL,
        EmployeeID      INT                          NOT NULL,
        ContractType    VARCHAR(20)                  NOT NULL,
        SignedDate      DATE                         NOT NULL,
        StartDate       DATE                         NOT NULL,
        EndDate         DATE                         NULL,
        BaseSalary      DECIMAL(18,2)                NOT NULL,
        Status          VARCHAR(20)                  NOT NULL
            CONSTRAINT DF_Contracts_Status DEFAULT ('Active'),
        Note            NVARCHAR(255)                NULL,

        CONSTRAINT PK_Contracts            PRIMARY KEY CLUSTERED (ContractID),
        CONSTRAINT UQ_Contracts_Number     UNIQUE (ContractNumber),
        CONSTRAINT FK_Contracts_Employees  FOREIGN KEY (EmployeeID) REFERENCES dbo.Employees (EmployeeID),
        CONSTRAINT CK_Contracts_Type       CHECK (ContractType IN ('Probation', 'FixedTerm', 'Indefinite')),
        CONSTRAINT CK_Contracts_Dates      CHECK (EndDate IS NULL OR EndDate >= StartDate),
        CONSTRAINT CK_Contracts_BaseSalary CHECK (BaseSalary > 0),
        CONSTRAINT CK_Contracts_Status     CHECK (Status IN ('Active', 'Expired', 'Terminated'))
    );
END
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = N'IX_Contracts_Employee_Status'
      AND object_id = OBJECT_ID(N'dbo.Contracts')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Contracts_Employee_Status
        ON dbo.Contracts (EmployeeID, Status)
        INCLUDE (StartDate, EndDate, BaseSalary, ContractType);
END
GO

-- ----------------------------------------------------------------------------
-- NGUỒN: database/migration/06_create_user_accounts.sql
-- ----------------------------------------------------------------------------
/* ============================================================================
 * File: database/migration/06_create_user_accounts.sql
 * Mô tả: Bảng 6/7 - dbo.UserAccounts (Ánh xạ tên tài khoản SQL Server với
 *        hồ sơ nhân sự; cho phép EmployeeID NULL đối với tài khoản kỹ thuật Admin).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.UserAccounts', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.UserAccounts (
        AccountID    INT        IDENTITY(1,1) NOT NULL,
        SqlUserName  SYSNAME                  NOT NULL,
        EmployeeID   INT                      NULL,
        IsLocked     BIT                      NOT NULL
            CONSTRAINT DF_UserAccounts_IsLocked DEFAULT (0),
        CreatedAt    DATETIME2                NOT NULL
            CONSTRAINT DF_UserAccounts_CreatedAt DEFAULT (SYSDATETIME()),

        CONSTRAINT PK_UserAccounts             PRIMARY KEY CLUSTERED (AccountID),
        CONSTRAINT UQ_UserAccounts_SqlUserName UNIQUE (SqlUserName),
        CONSTRAINT FK_UserAccounts_Employees   FOREIGN KEY (EmployeeID) REFERENCES dbo.Employees (EmployeeID)
    );
END
GO

-- Đồng bộ lược đồ nếu bảng dbo.UserAccounts đã được tạo từ phiên bản cũ còn cột LastLoginAt
IF COL_LENGTH(N'dbo.UserAccounts', N'LastLoginAt') IS NOT NULL
BEGIN
    ALTER TABLE dbo.UserAccounts DROP COLUMN LastLoginAt;
END
GO

-- Filtered Unique Index: Mỗi hồ sơ nhân sự chỉ gắn tối đa 1 tài khoản (cho phép nhiều NULL với tài khoản kỹ thuật)
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = N'UX_UserAccounts_EmployeeID'
      AND object_id = OBJECT_ID(N'dbo.UserAccounts')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX UX_UserAccounts_EmployeeID
        ON dbo.UserAccounts (EmployeeID)
        WHERE EmployeeID IS NOT NULL;
END
GO

-- ----------------------------------------------------------------------------
-- NGUỒN: database/migration/07_create_audit_logs.sql
-- ----------------------------------------------------------------------------
/* ============================================================================
 * File: database/migration/07_create_audit_logs.sql
 * Mô tả: Bảng 7/7 - dbo.AuditLogs (Nhật ký kiểm toán biến động dữ liệu).
 * Lưu ý: Cố ý KHÔNG đặt khóa ngoại cứng tới dbo.UserAccounts để vẫn ghi nhận
 *        đầy đủ vết kiểm toán kể cả khi thao tác trực tiếp trên SQL Server (SSMS).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.AuditLogs', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.AuditLogs (
        LogID              BIGINT        IDENTITY(1,1) NOT NULL,
        TableName          VARCHAR(50)                 NOT NULL,
        RecordID           INT                         NOT NULL,
        ActionType         VARCHAR(10)                 NOT NULL,
        OldData            NVARCHAR(MAX)               NULL,
        NewData            NVARCHAR(MAX)               NULL,
        ExecutedBySqlUser  SYSNAME                     NOT NULL,
        ExecutedAt         DATETIME2                   NOT NULL
            CONSTRAINT DF_AuditLogs_ExecutedAt DEFAULT (SYSDATETIME()),

        CONSTRAINT PK_AuditLogs            PRIMARY KEY CLUSTERED (LogID),
        CONSTRAINT CK_AuditLogs_ActionType CHECK (ActionType IN ('INSERT', 'UPDATE', 'DELETE'))
    );
END
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = N'IX_AuditLogs_Table_ExecutedAt'
      AND object_id = OBJECT_ID(N'dbo.AuditLogs')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_AuditLogs_Table_ExecutedAt
        ON dbo.AuditLogs (TableName, ExecutedAt DESC)
        INCLUDE (RecordID, ActionType, ExecutedBySqlUser);
END
GO

-- ----------------------------------------------------------------------------
-- NGUỒN: database/seeder/01_seed_departments_positions.sql
-- ----------------------------------------------------------------------------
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

-- ----------------------------------------------------------------------------
-- NGUỒN: database/seeder/02_seed_employees_assignments.sql
-- ----------------------------------------------------------------------------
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

-- ----------------------------------------------------------------------------
-- NGUỒN: database/seeder/03_seed_contracts_accounts.sql
-- ----------------------------------------------------------------------------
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

/* ============================================================================
 * KIỂM TRA NHANH SỐ LƯỢNG BẢN GHI SAU KHI CHẠY
 * ============================================================================ */

USE QLHSNSDHTL;
GO

SELECT N'Departments'         AS TenBang, COUNT(*) AS SoBanGhi FROM dbo.Departments
UNION ALL
SELECT N'Positions',                      COUNT(*) FROM dbo.Positions
UNION ALL
SELECT N'Employees',                      COUNT(*) FROM dbo.Employees
UNION ALL
SELECT N'EmployeeDepartments',            COUNT(*) FROM dbo.EmployeeDepartments
UNION ALL
SELECT N'Contracts',                      COUNT(*) FROM dbo.Contracts
UNION ALL
SELECT N'UserAccounts',                   COUNT(*) FROM dbo.UserAccounts
UNION ALL
SELECT N'AuditLogs',                      COUNT(*) FROM dbo.AuditLogs;
GO
