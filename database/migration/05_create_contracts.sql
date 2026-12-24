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
