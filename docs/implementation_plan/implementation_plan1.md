# Kế hoạch Chuẩn hóa `DinhHuong.md` – Trọng tâm Khai thác sâu SQL Server

## 1. Đánh giá Đối chiếu & Điểm cần chuyển dịch trọng tâm

Đối chiếu [DinhHuong.md](file:///d:/QLHSNSDHTL/DinhHuong.md) với [YeuCauBaiTapLonHeQuanTriCSDL.md](file:///d:/QLHSNSDHTL/YeuCauBaiTapLonHeQuanTriCSDL.md) và yêu cầu của giảng viên (**phần mềm nhỏ 5–7 bảng, thiết lập trực tiếp ROLE và khai thác sâu 5 đối tượng ngay tại SQL Server**):

- **Điểm đã tốt:** Đề tài *Quản lý hồ sơ nhân sự và hợp đồng lao động tại Trường ĐH Thủy lợi* có nghiệp vụ rất vừa vặn, dễ phân tách 4 nhóm người dùng và có ngữ cảnh tự nhiên cho cả 5 loại đối tượng dữ liệu.
- **Điểm lệch trọng tâm lớn nhất trong `DinhHuong.md` hiện tại:** Tài liệu đang thiết kế theo tư duy môn **Công nghệ Web** — tức là tự tạo bảng `Users`, `Roles`, `Permissions` trong CSDL ứng dụng rồi dùng code Node.js/ExpressJS đọc Session để `if/else` kiểm tra quyền ([DinhHuong.md](file:///d:/QLHSNSDHTL/DinhHuong.md#L97-L144)). Cách này khiến **cơ chế bảo mật của SQL Server gần như không được sử dụng**, tốn mất 2–3 bảng cho RBAC giả lập (lại vướng lỗi lặp dữ liệu chuẩn 3NF ở bảng `Permissions`), trong khi thiếu bảng `AuditLogs` cho Trigger và mục 5 đối tượng SQL Server còn quá sơ sài.

> [!IMPORTANT]
> **Định hướng kiến trúc mới (SQL-Server-Centric):** Chuyển toàn bộ việc quản lý Vai trò (`DATABASE ROLE`), Quyền hạn (`GRANT` / `DENY` / `REVOKE`), Kiểm soát phạm vi dữ liệu (`USER_NAME()`, `IS_ROLEMEMBER()`) và Xử lý nghiệp vụ vào **bên trong Hệ quản trị CSDL SQL Server**. Tầng Web (ExpressJS) chỉ đóng vai trò giao diện hiển thị và kết nối vào SQL Server dưới **đúng danh tính SQL Login/User của người đang đăng nhập**.

---

## 2. User Review Required (Kiến trúc đề xuất để bạn duyệt)

### 2.1. Tinh gọn CSDL còn đúng **6 bảng chuẩn 3NF** (Nằm chính giữa khung 5–7 bảng)
Vì `Role` và `Permission` được thiết lập trực tiếp bằng cơ chế bảo mật hệ thống của SQL Server (`sys.database_principals`, `sys.database_role_members`, `sys.database_permissions`), ta **loại bỏ hoàn toàn 2 bảng `Roles` và `Permissions` giả lập**, đồng thời bổ sung bảng `AuditLogs` cho Trigger. Hệ thống còn đúng **6 bảng sạch, đạt chuẩn 3NF**:

1. **`Departments`** – Đơn vị / Khoa / Phòng ban.
2. **`Positions`** – Chức vụ (kèm hệ số phụ cấp `AllowanceCoeff` phục vụ Function tính thu nhập).
3. **`Employees`** – Hồ sơ nhân sự (liên kết `DepartmentID`, `PositionID`, trạng thái làm việc).
4. **`Contracts`** – Hợp đồng lao động (lưu lịch sử các lần ký hợp đồng, loại hợp đồng, thời hạn, lương cơ bản, trạng thái).
5. **`UserAccounts`** – Bảng cầu nối ánh xạ định danh tài khoản SQL Server (`SqlUserName` khớp với `USER_NAME()` trong SQL Server) sang hồ sơ nhân sự (`EmployeeID`) và trạng thái khóa tài khoản.
6. **`AuditLogs`** – Nhật ký kiểm toán biến động dữ liệu (do **Trigger** của SQL Server tự động ghi vết dựa trên `ORIGINAL_LOGIN()` / `USER_NAME()`, kể cả khi thao tác từ Web hay trực tiếp trên SSMS).

### 2.2. Thiết lập Phân quyền 100% tại SQL Server (Chương 2)
- **Tạo 4 Database Roles trong SQL Server (`CREATE ROLE`):**
  - `role_admin`: Quản trị tài khoản SQL (`LOGIN`/`USER`), gán Role, tra cứu nhật ký `AuditLogs` và ma trận quyền hệ thống.
  - `role_hr`: Quản lý danh mục, hồ sơ nhân sự và hợp đồng toàn trường.
  - `role_dept_manager`: Trưởng đơn vị – chỉ xem nhân sự và thời hạn hợp đồng thuộc đúng đơn vị mình (không xem được mức lương chi tiết).
  - `role_employee`: Giảng viên / Nhân viên – chỉ xem hồ sơ và hợp đồng của chính mình.
- **Mỗi người dùng là một SQL Login + Database User thật:**
  - Khi người dùng đăng nhập trên Web, Backend xác thực và mở kết nối `mssql` bằng chính `SQL Login` của người đó (tuyệt đối không dùng chung một tài khoản `sa` hay `db_owner`).
  - Nhờ vậy, khi giảng viên kiểm thử **trên giao diện Web** hay **mở SSMS đăng nhập bằng tài khoản nhân viên/trưởng khoa để gõ lệnh SQL trực tiếp**, SQL Server đều tự động chặn/lọc chính xác như nhau.
- **Cấm truy cập bảng gốc & Cấp quyền qua Đối tượng (Ownership Chaining):**
  - Không cấp quyền (hoặc `DENY`) `SELECT, INSERT, UPDATE, DELETE` trực tiếp trên 6 bảng gốc cho các Role nghiệp vụ.
  - Chỉ `GRANT SELECT` trên các **View / Table-Valued Function** và `GRANT EXECUTE` trên các **Stored Procedure / Scalar Function** tương ứng với từng Role.
- **Lọc phạm vi dữ liệu (Data Scope) & Che cột nhạy cảm ngay trong SQL Server:**
  - Dùng hàm bảo mật nội tại `USER_NAME()`, `IS_ROLEMEMBER('role_...')` kết hợp bảng `UserAccounts` ngay bên trong View / Function / Stored Procedure (hoặc `SECURITY POLICY` – Row-Level Security) để SQL Server tự động lọc dòng (`ALL` / `DEPARTMENT` / `SELF`) và che cột nhạy cảm (`BaseSalary`, `CitizenID`).

---

## 3. Proposed Changes (Chi tiết nội dung cập nhật vào `DinhHuong.md`)

### Tài liệu Định hướng Đề tài & Thiết kế Kỹ thuật

#### [MODIFY] [DinhHuong.md](file:///d:/QLHSNSDHTL/DinhHuong.md)

Viết lại toàn diện, mạch lạc và chặt chẽ theo đúng khung 3 Chương của [YeuCauBaiTapLonHeQuanTriCSDL.md](file:///d:/QLHSNSDHTL/YeuCauBaiTapLonHeQuanTriCSDL.md):

1. **Mục 1 & 2 – Bối cảnh, Phạm vi phần mềm nhỏ & Khung Chương 1:**
   - Bảng đối chiếu toàn bộ yêu cầu đề cương (Chương 1, Chương 2, Chương 3, mốc báo cáo **Thứ 5 Tuần 7**, quy cách nộp 4 thành phần `<Mã nhóm_Mã lớp_Tên tệp>`).
   - Chốt phạm vi phần mềm tinh gọn (**6 màn hình giao diện**, **3 luồng nghiệp vụ Swimlane `1.2.1.1`**, **sơ đồ nhóm Use Case `1.2.1.2`**) để nhóm không tốn quá nhiều thời gian làm giao diện mà tập trung tối đa vào SQL Server.

2. **Mục 3 – Thiết kế CSDL Quan hệ 6 bảng chuẩn 3NF (`1.2.1.4`):**
   - Sơ đồ ERD và đặc tả thuộc tính, khóa chính, khóa ngoại, ràng buộc toàn vẹn (`CHECK`, `UNIQUE`, `DEFAULT`) của 6 bảng: `Departments`, `Positions`, `Employees`, `Contracts`, `UserAccounts`, `AuditLogs`.
   - Làm rõ cơ chế xác định đơn vị của Trưởng đơn vị qua chuỗi liên kết `USER_NAME() -> UserAccounts.EmployeeID -> Employees.DepartmentID` (loại bỏ hoàn toàn khóa ngoại vòng tròn).

```mermaid
erDiagram
    DEPARTMENTS ||--o{ EMPLOYEES : "thuoc_don_vi"
    POSITIONS ||--o{ EMPLOYEES : "giu_chuc_vu"
    EMPLOYEES ||--o{ CONTRACTS : "ky_hop_dong"
    EMPLOYEES |o--o| USER_ACCOUNTS : "anh_xa_sql_user"

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentCode UK
        nvarchar DepartmentName
        bit IsActive
    }
    POSITIONS {
        int PositionID PK
        varchar PositionCode UK
        nvarchar PositionName
        decimal AllowanceCoeff
    }
    EMPLOYEES {
        int EmployeeID PK
        varchar EmployeeCode UK
        nvarchar FullName
        varchar CitizenID UK
        date HireDate
        int DepartmentID FK
        int PositionID FK
        varchar EmploymentStatus
    }
    CONTRACTS {
        int ContractID PK
        varchar ContractNumber UK
        int EmployeeID FK
        varchar ContractType
        date StartDate
        date EndDate
        decimal BaseSalary
        varchar ContractStatus
    }
    USER_ACCOUNTS {
        int AccountID PK
        sysname SqlUserName UK
        int EmployeeID FK
        bit IsLocked
        datetime2 CreatedAt
    }
    AUDIT_LOGS {
        bigint LogID PK
        varchar TableName
        int RecordID
        varchar ActionType
        nvarchar OldData
        nvarchar NewData
        sysname ExecutedBySqlUser
        datetime2 ExecutedAt
    }
```

3. **Mục 4 & 5 – Thiết kế Phân quyền sâu tại SQL Server (Trọng tâm Chương 2: `2.1` & `2.2`):**
   - **Định hướng mục 2.1:** Tổng quan lý thuyết các mô hình phân quyền trong HQTCSDL (**DAC** – `GRANT/REVOKE/DENY`, **MAC / Row-Level Security**, **RBAC** – `Database Roles`) và kiến trúc bảo mật phân cấp của SQL Server (`Server Login` → `Database User` → `Database Role` → `Schema/Object Permission` → `Row/Column Security`).
   - **Định hướng mục 2.2:**
     - Thiết kế 4 `DATABASE ROLE` (`role_admin`, `role_hr`, `role_dept_manager`, `role_employee`).
     - Cơ chế kết nối theo danh tính SQL Login thực của từng người dùng + Ownership Chaining (`DENY` bảng gốc, `GRANT` trên View/SP/Function).
     - Chốt dứt khoát **2 ma trận phân quyền**: (1) Ma trận quyền Nghiệp vụ & Data Scope, và (2) **Ma trận quyền mức Đối tượng SQL Server (`GRANT` / `DENY` cụ thể cho từng Role)**.

```mermaid
flowchart TD
    UI["Giao diện Web (6 màn hình tinh gọn)"] --> Auth["ExpressJS kết nối bằng chính SQL Login của User"]
    SSMS["Kiểm thử trực tiếp trên SSMS bằng SQL Login"] --> Engine["SQL Server Security Engine"]
    Auth --> Engine
    Engine --> CheckRole["Kiểm tra Database Role (role_admin / role_hr / role_dept_manager / role_employee)"]
    CheckRole --> DCL["Kiểm tra DCL: DENY Bảng gốc, chỉ GRANT trên View / SP / Function được phép"]
    DCL --> Scope["Lọc dòng & Che cột tự động bằng USER_NAME() + IS_ROLEMEMBER()"]
    Scope --> Base["6 Bảng dữ liệu gốc + Trigger kiểm tra ràng buộc & ghi AuditLogs"]
```

4. **Mục 6 & 7 – Đặc tả 18 Đối tượng SQL Server thuộc 5 nhóm & Cách ứng dụng (Trọng tâm Chương 3: `3.1` → `3.6`):**
   - **3.1. View (4 Views):**
     1. `vw_Employees_Scoped`: View nhân sự tự động lọc dòng theo `USER_NAME()` + `IS_ROLEMEMBER()` (`ALL` / `DEPARTMENT` / `SELF`) và che số CCCD với người không có quyền.
     2. `vw_Contracts_Scoped`: View hợp đồng tự động lọc dòng theo phạm vi quyền và dùng biểu thức phân quyền để **ẩn mức lương (`BaseSalary`)** đối với `role_dept_manager`.
     3. `vw_DepartmentHRStats`: View thống kê tổng hợp theo đơn vị (nhân sự đang làm việc, hợp đồng hiệu lực, hợp đồng sắp hết hạn, tổng quỹ lương).
     4. `vw_SqlSecurityMatrix`: View truy vấn trực tiếp **System Catalog của SQL Server** (`sys.database_principals`, `sys.database_role_members`, `sys.database_permissions`) để hiển thị trực tiếp cấu hình Role & quyền `GRANT/DENY` của SQL Server lên màn hình Admin.
   - **3.2. Stored Procedure (5 Procedures nghiệp vụ & quản trị SQL Security):**
     1. `sp_GetCurrentUserContext`: Trả về thông tin phiên làm việc từ `USER_NAME()`, vai trò SQL (`IS_ROLEMEMBER`), `EmployeeID`, `DepartmentID`.
     2. `sp_SearchEmployees`: Tra cứu, lọc nhân sự đa điều kiện trên tập dữ liệu đã áp phạm vi quyền của SQL Role.
     3. `sp_UpdateEmployeeProfile`: Cập nhật hồ sơ nhân sự (chỉ `GRANT EXECUTE` cho `role_hr`).
     4. `sp_Admin_CreateSqlAccount`: Tạo mới `LOGIN`, `DATABASE USER`, gán vào `DATABASE ROLE` (`ALTER ROLE ... ADD MEMBER`) và ánh xạ `UserAccounts` bằng Dynamic SQL an toàn (`QUOTENAME`).
     5. `sp_Admin_ChangeUserRole`: Thu hồi Role cũ (`ALTER ROLE ... DROP MEMBER`) và gán Role mới trong SQL Server cho tài khoản.
   - **3.3. Function (4 Functions – kết hợp Scalar & Inline Table-Valued Function):**
     1. `fn_GetCallerDepartmentID()` *(Scalar Function)*: Xác định `DepartmentID` của `USER_NAME()` hiện tại phục vụ lọc Data Scope.
     2. `fn_CalcContractRemainingDays(@EndDate, @ContractStatus)` *(Scalar Function)*: Tính số ngày hiệu lực còn lại của hợp đồng.
     3. `fn_CalcMonthlyTotalIncome(@EmployeeID)` *(Scalar Function)*: Tính tổng thu nhập định mức từ lương cơ bản của hợp đồng `Active` nhân với `(1 + AllowanceCoeff)` của chức vụ.
     4. `fn_GetExpiringContracts(@DaysThreshold)` *(Inline TVF)*: Trả về bảng danh sách các hợp đồng sắp hết hạn trong `@DaysThreshold` ngày (tự động giới hạn theo phạm vi đơn vị của người gọi).
   - **3.4. Trigger (3 Triggers – bao quát cả `AFTER` và `INSTEAD OF`):**
     1. `trg_Contracts_ValidateRules` *(`AFTER INSERT, UPDATE` trên `Contracts`)*: Chặn ký hợp đồng cho nhân sự đã `Terminated`; chặn một nhân sự có 2 hợp đồng `Active` hoặc chồng lấn khoảng thời gian `[StartDate, EndDate]`.
     2. `trg_Contracts_Employees_Audit` *(`AFTER INSERT, UPDATE, DELETE`)*: Đọc bảng ảo `inserted` / `deleted` và hàm hệ thống `ORIGINAL_LOGIN()` / `USER_NAME()` để tự động ghi lịch sử thay đổi vào `AuditLogs`.
     3. `trg_Employees_PreventHardDelete` *(`INSTEAD OF DELETE` trên `Employees`)*: Chặn xóa vật lý hồ sơ nhân sự nhằm bảo toàn lịch sử hợp đồng và vết kiểm toán.
   - **3.5. Transaction (3 Giao tác đa bảng với `SET XACT_ABORT ON`, `TRY...CATCH`, `COMMIT/ROLLBACK` và kiểm soát khóa đồng thời):**
     1. `sp_Tx_OnboardEmployee`: Thêm mới `Employees` + Tạo hợp đồng đầu tiên trong `Contracts` + Ghi vết khởi tạo trong 1 giao tác nguyên tử (nếu Trigger hợp đồng báo lỗi thời gian/lương → `ROLLBACK` toàn bộ).
     2. `sp_Tx_RenewContract`: Sử dụng khóa `UPDLOCK, HOLDLOCK` chống xung đột khi 2 HR thao tác cùng lúc → Chuyển hợp đồng `Active` cũ sang `Expired` → Tạo hợp đồng mới `Active` → Cập nhật `PositionID`/`DepartmentID` mới trên `Employees`.
     3. `sp_Tx_TerminateEmployment`: Thanh lý hợp đồng hiện hành (`Terminated`) → Cập nhật `Employees.EmploymentStatus = 'Terminated'` → Đánh dấu `UserAccounts.IsLocked = 1` và thực thi **`DENY CONNECT TO [sql_user]` ngay trong giao tác** để thu hồi tức thì quyền kết nối SQL Server (nếu bất kỳ bước nào lỗi → `ROLLBACK` cả dữ liệu lẫn quyền `CONNECT`).
   - **3.6. Ứng dụng đối tượng dữ liệu vào phần mềm:** Bảng ánh xạ trực tiếp **6 màn hình Web ↔ Đối tượng SQL Server được gọi ↔ Database Role được cấp quyền `GRANT`**, đảm bảo Backend không chạy bất kỳ câu SQL thô nào trên bảng gốc.

5. **Mục 8 & 9 – Phân chia 5 gói công việc cho 5 thành viên & Cấu trúc bộ Script SQL nộp bài:**
   - Chia đều các View, SP, Function, Trigger, Transaction và cấu hình Role cho 5 sinh viên để ai cũng có đối tượng SQL Server riêng khi bảo vệ vấn đáp.
   - Tách rõ cấu trúc tệp SQL khớp với mục *Sản phẩm nộp* của đề bài (`Code CSDL` riêng, `Code tạo các đối tượng & phân quyền` riêng, quy tắc đặt tên `<Mã nhóm_Mã lớp_Tên tệp>`).

---

## 4. Verification Plan

- **Kiểm tra độ khớp đề cương:** Rà soát từng mục của [DinhHuong.md](file:///d:/QLHSNSDHTL/DinhHuong.md) sau khi cập nhật với toàn bộ các mục `1.1`, `1.2.1.1`–`1.2.1.4`, `2.1`–`2.2`, `3.1`–`3.6` trong [YeuCauBaiTapLonHeQuanTriCSDL.md](file:///d:/QLHSNSDHTL/YeuCauBaiTapLonHeQuanTriCSDL.md).
- **Kiểm tra tính khả thi kỹ thuật trên SQL Server:** Đảm bảo mọi cơ chế nêu trong tài liệu (`CREATE ROLE`, `GRANT/DENY`, Ownership Chaining, `IS_ROLEMEMBER()`, `USER_NAME()`, `DENY CONNECT` trong Transaction, Dynamic SQL với `QUOTENAME` cho `CREATE LOGIN/USER`, Trigger `inserted`/`deleted`) đều tương thích 100% với Microsoft SQL Server và `mssql` driver trên Node.js.
