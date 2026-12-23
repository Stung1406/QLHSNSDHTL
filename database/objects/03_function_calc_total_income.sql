/* ============================================================================
 * File: database/objects/03_function_calc_total_income.sql
 * Trạng thái: KHUNG CHỜ TRIỂN KHAI (CHƯƠNG 3 - MỤC 3.3: SCALAR FUNCTION)
 * Đối tượng: dbo.fn_CalcMonthlyTotalIncome (@EmployeeID INT) RETURNS DECIMAL(18,2)
 * Mô tả:
 *   - Tính thu nhập định mức hằng tháng = BaseSalary (hợp đồng Active)
 *     * (1 + MAX(AllowanceCoeff) trong tất cả phân công Active của nhân sự,
 *     không cộng dồn phụ cấp khi kiêm nhiệm nhiều phòng ban).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

-- TODO: CREATE OR ALTER FUNCTION dbo.fn_CalcMonthlyTotalIncome (@EmployeeID INT) RETURNS DECIMAL(18,2) ...
