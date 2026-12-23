/* ============================================================================
 * File: database/objects/02_procedure_search_employees.sql
 * Trạng thái: KHUNG CHỜ TRIỂN KHAI (CHƯƠNG 3 - MỤC 3.2: STORED PROCEDURE)
 * Đối tượng: dbo.sp_SearchEmployeesByScope
 * Tham số: @Keyword NVARCHAR(100) = NULL, @DepartmentID INT = NULL,
 *          @PositionID INT = NULL, @Status VARCHAR(20) = NULL
 * Mô tả:
 *   - Tra cứu, lọc nhân sự trên nền dbo.vw_EmployeeOverview_Scoped (kế thừa Data Scope
 *     và che cột nhạy cảm), lọc theo đơn vị/chức vụ qua EXISTS trên dbo.EmployeeDepartments
 *     để bao quát cả công tác chính lẫn kiêm nhiệm mà không trùng lặp bản ghi.
 * ============================================================================ */

USE QLHSNSDHTL;
GO

-- TODO: CREATE OR ALTER PROCEDURE dbo.sp_SearchEmployeesByScope ...
