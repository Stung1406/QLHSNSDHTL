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
