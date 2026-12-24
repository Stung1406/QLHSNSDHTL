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
