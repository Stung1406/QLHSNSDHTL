/* ============================================================================
 * File: database/migration/00_create_database.sql
 * Mô tả: Khởi tạo cơ sở dữ liệu QLHSNSDHTL (Quản lý hồ sơ nhân sự,
 *        phân công phòng ban và hợp đồng lao động - Trường ĐH Thủy lợi).
 * Lưu ý: Chạy bằng tài khoản có quyền tạo CSDL trong quá trình cài đặt ban đầu.
 * ============================================================================ */

IF DB_ID(N'QLHSNSDHTL') IS NULL
BEGIN
    CREATE DATABASE QLHSNSDHTL;
END
GO

USE QLHSNSDHTL;
GO
