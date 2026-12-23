/* ============================================================================
 * File: database/security/01_roles_logins_permissions.sql
 * Trạng thái: KHUNG CHỜ TRIỂN KHAI (CHƯƠNG 2 - PHÂN QUYỀN SQL SERVER)
 * Mô tả:
 *   1. Tạo 4 Database Roles thật: role_admin, role_hr, role_dept_manager, role_employee.
 *   2. Thiết lập DCL (GRANT / DENY) trực tiếp trên 7 bảng cơ sở theo Bảng 2.3.
 *   3. Tạo 5 SQL Login / Database User mẫu (login_admin_01, login_hr_01,
 *      login_mgr_cntt, login_emp_01, login_emp_02) và gán vào Role tương ứng.
 *   4. Bổ sung GRANT / DENY trên 5 đối tượng SQL Server sau khi tạo ở database/objects/.
 * ============================================================================ */

USE QLHSNSDHTL;
GO

-- TODO: Triển khai kịch bản phân quyền 4 Database Roles, Logins/Users và GRANT/DENY
