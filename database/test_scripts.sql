/* ============================================================================
 * File: database/test_scripts.sql
 * Trạng thái: KHUNG CHỜ TRIỂN KHAI (KỊCH BẢN KIỂM THỬ TRÊN SSMS)
 * Mô tả:
 *   - Kiểm thử ràng buộc 7 bảng (CHECK 18 tuổi, Filtered Unique Index kiêm nhiệm).
 *   - Kiểm thử phân quyền 4 Database Roles (lỗi 229 permission denied, ẩn cột nhạy cảm).
 *   - Kiểm thử 5 đối tượng SQL Server (View, Stored Procedure, Function, Trigger, Transaction Rollback).
 * ============================================================================ */

USE QLHSNSDHTL;
GO

-- TODO: Bổ sung các kịch bản EXECUTE AS USER / kiểm thử tích hợp sau khi hoàn tất Chương 2 & Chương 3
