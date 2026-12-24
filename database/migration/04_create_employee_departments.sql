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
