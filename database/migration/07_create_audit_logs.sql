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
