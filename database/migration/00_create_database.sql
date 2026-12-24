/* ============================================================================
 * File: database/migration/00_create_database.sql
 * Mô tả: Khởi tạo cơ sở dữ liệu QLHSNSDHTL (Quản lý hồ sơ nhân sự,
 *        phân công phòng ban và hợp đồng lao động - Trường ĐH Thủy lợi).
 * Lưu ý: Chạy bằng tài khoản có quyền tạo CSDL trong quá trình cài đặt ban đầu.
 * ============================================================================ */

USE master;
GO

-- (TÙY CHỌN) Bỏ ghi chú (Ctrl+K, Ctrl+U trong SSMS) khối lệnh dưới nếu muốn
-- XÓA SẠCH CSDL cũ để tạo lại hoàn toàn từ đầu:
-- IF DB_ID(N'QLHSNSDHTL') IS NOT NULL
-- BEGIN
--     ALTER DATABASE QLHSNSDHTL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
--     DROP DATABASE QLHSNSDHTL;
-- END
-- GO

IF DB_ID(N'QLHSNSDHTL') IS NULL
BEGIN
    CREATE DATABASE QLHSNSDHTL;
END
GO

USE QLHSNSDHTL;
GO
