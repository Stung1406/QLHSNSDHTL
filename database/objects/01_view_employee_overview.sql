/* ============================================================================
 * File: database/objects/01_view_employee_overview.sql
 * Trạng thái: KHUNG CHỜ TRIỂN KHAI (CHƯƠNG 3 - MỤC 3.1: VIEW)
 * Đối tượng: dbo.vw_EmployeeOverview_Scoped
 * Mô tả:
 *   - Tổng hợp hồ sơ nhân sự, đơn vị/chức vụ chính, số lượng đơn vị đang hiệu lực,
 *     hợp đồng Active và thu nhập định mức (gọi dbo.fn_CalcMonthlyTotalIncome).
 *   - Tự động lọc dòng theo USER_NAME() & IS_ROLEMEMBER() (ALL / EXISTS N-N / SELF).
 *   - Tự động che cột nhạy cảm (CitizenID, BaseSalary, EstimatedTotalIncome) theo vai trò.
 * ============================================================================ */

USE QLHSNSDHTL;
GO

-- TODO: CREATE OR ALTER VIEW dbo.vw_EmployeeOverview_Scoped AS ...
