/* ============================================================================
 * File: database/objects/04_trigger_contracts_validate_audit.sql
 * Trạng thái: KHUNG CHỜ TRIỂN KHAI (CHƯƠNG 3 - MỤC 3.4: TRIGGER)
 * Đối tượng: dbo.trg_Contracts_ValidateAndAudit ON dbo.Contracts (AFTER INSERT, UPDATE)
 * Mô tả:
 *   - Chặn ký/sửa hợp đồng Active cho nhân sự có Status = 'Terminated'.
 *   - Chặn 1 nhân sự có >= 2 hợp đồng Active hoặc chồng lấn thời gian hiệu lực.
 *   - Tự động ghi vết trước/sau (OldData, NewData) kèm ORIGINAL_LOGIN() vào dbo.AuditLogs
 *     qua cơ chế Ownership Chaining.
 * ============================================================================ */

USE QLHSNSDHTL;
GO

-- TODO: CREATE OR ALTER TRIGGER dbo.trg_Contracts_ValidateAndAudit ON dbo.Contracts AFTER INSERT, UPDATE ...
