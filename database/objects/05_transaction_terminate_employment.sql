/* ============================================================================
 * File: database/objects/05_transaction_terminate_employment.sql
 * Trạng thái: KHUNG CHỜ TRIỂN KHAI (CHƯƠNG 3 - MỤC 3.5: TRANSACTION)
 * Đối tượng: dbo.sp_Tx_TerminateEmployment (@EmployeeID INT, @TerminateDate DATE, @Reason NVARCHAR(255) = NULL)
 * Mô tả:
 *   - Thực thi nguyên tử (SET XACT_ABORT ON, BEGIN TRANSACTION, UPDLOCK/HOLDLOCK,
 *     TRY...CATCH, COMMIT/ROLLBACK):
 *     1. Thanh lý hợp đồng Active (kích hoạt Trigger Audit).
 *     2. Kết thúc toàn bộ phân công chính & kiêm nhiệm Active -> Ended.
 *     3. Cập nhật dbo.Employees.Status = 'Terminated'.
 *     4. Đánh dấu dbo.UserAccounts.IsLocked = 1 và DENY CONNECT TO [sql_user] (bọc QUOTENAME).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

-- TODO: CREATE OR ALTER PROCEDURE dbo.sp_Tx_TerminateEmployment ...
