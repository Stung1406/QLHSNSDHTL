/* ============================================================================
 * File: database/migration/03_create_employees.sql
 * Mô tả: Bảng 3/7 - dbo.Employees (Hồ sơ nhân sự gốc - không gắn trực tiếp
 *        DepartmentID/PositionID để hỗ trợ quan hệ kiêm nhiệm nhiều đơn vị N-N).
 * ============================================================================ */

USE QLHSNSDHTL;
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
        CONSTRAINT CK_Employees_MinAge18  CHECK (DATEDIFF(YEAR, DateOfBirth, HireDate) >= 18),
        CONSTRAINT CK_Employees_Status    CHECK (Status IN ('Active', 'OnLeave', 'Terminated'))
    );
END
GO
