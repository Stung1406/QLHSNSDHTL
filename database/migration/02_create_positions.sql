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
