# ĐỊNH HƯỚNG ĐỀ TÀI, MÔ HÌNH PHÂN QUYỀN VÀ ĐỐI TƯỢNG SQL SERVER

**Học phần:** Hệ quản trị cơ sở dữ liệu  
**Bối cảnh:** Trường Đại học Thủy lợi  
**Quy mô nhóm:** 5 sinh viên / nhóm (cùng ca thực hành)  
**Mốc quan trọng:** Báo cáo đề cương vào **Thứ 5, tuần 7**  
**Trạng thái:** Bản định hướng kỹ thuật đã chuẩn hóa (tái sử dụng kiến trúc MVC CRUD từ `projectQLNS`, CSDL **7 bảng chuẩn 3NF** hỗ trợ quan hệ **N–N Nhân viên – Phòng ban**, trọng tâm khai thác sâu SQL Server)

---

## 1. Bối cảnh, Yêu cầu Học phần và Ánh xạ Cấu trúc Báo cáo

Theo đề cương giảng viên cung cấp (`YeuCauBaiTapLonHeQuanTriCSDL.md`), nhóm cần xây dựng một ứng dụng quản lý nhỏ (khoảng **5–7 bảng**) có trọng tâm là:

1. **Ứng dụng mô hình phân quyền (bảo mật)** trực tiếp trong Hệ quản trị CSDL SQL Server.
2. **Xây dựng và ứng dụng đủ 5 nhóm đối tượng SQL Server:** View, Stored Procedure, Function, Trigger và Transaction (mỗi nhóm sinh viên tối thiểu tạo 5 đối tượng khác nhau — tài liệu này thiết kế **23 đối tượng thực chiến** phủ đều cả 5 nhóm, cân đối cho nhóm 5 thành viên).

Lưu ý thêm từ đề bài: có thể kế thừa sản phẩm môn Công nghệ Web (`projectQLNS`), nhưng **phải đặt trọng tâm kỹ thuật vào SQL Server**, không chỉ dừng ở CRUD Web thông thường.

### Bảng ánh xạ Yêu cầu Đề cương → Định hướng Kỹ thuật

| Mục trong Báo cáo (`YeuCauBaiTapLonHeQuanTriCSDL.md`) | Yêu cầu cần thể hiện | Nội dung kỹ thuật chốt trong tài liệu này |
|---|---|---|
| **Chương 1 – 1.1.** Mô tả chung bài toán | Giới thiệu bài toán, phạm vi chức năng | Mục 2.1, 2.2 (Tái sử dụng MVC `projectQLNS`, thu hẹp còn Hồ sơ nhân sự, Kiêm nhiệm phòng ban & Hợp đồng) |
| **Chương 1 – 1.2.1.1.** Biểu đồ Swimlane / Hoạt động | Mô tả các luồng nghiệp vụ chính | Mục 2.3 (3 luồng nghiệp vụ Swimlane cốt lõi) |
| **Chương 1 – 1.2.1.2.** Biểu đồ Use Case | Mô tả chức năng hệ thống | Mục 2.4 (4 Actor gắn trực tiếp với 4 SQL Database Roles) |
| **Chương 1 – 1.2.1.3.** Biểu đồ luồng giao diện | Luồng di chuyển màn hình ứng dụng | Mục 2.5 (Sơ đồ MVC Server-Rendered EJS kế thừa layout `projectQLNS`) |
| **Chương 1 – 1.2.1.4.** Thiết kế CSDL quan hệ | ERD + Mô tả thuộc tính CSDL | Mục 3 (**7 bảng chuẩn 3NF** + quan hệ N–N `EmployeeDepartments` + ràng buộc) |
| **Chương 2 – 2.1.** Tổng quan mô hình phân quyền | Lý thuyết các mô hình bảo mật HQTCSDL | Mục 4.1 (Đối sánh DAC, MAC/RLS, RBAC & phân cấp bảo mật SQL Server) |
| **Chương 2 – 2.2.** Thiết kế phân quyền hệ thống | Áp dụng mô hình bảo mật cụ thể | Mục 4.2 & Mục 5 (4 `DATABASE ROLE`, `LOGIN/USER` thật, `GRANT/DENY`, `EXISTS` Data Scope) |
| **Chương 3 – 3.1.** Xây dựng View | Thiết kế và kiểm thử View | Mục 7.1 (5 View: Scope N–N, phân công kiêm nhiệm, che lương, thống kê, System Catalog) |
| **Chương 3 – 3.2.** Xây dựng Stored Procedure | Thiết kế và kiểm thử Procedure | Mục 7.2 (6 Stored Procedure: ngữ cảnh phiên, CRUD phòng ban, tra cứu, cập nhật hồ sơ, quản trị SQL Login/Role) |
| **Chương 3 – 3.3.** Xây dựng Function | Thiết kế và kiểm thử Function | Mục 7.3 (4 Function: 2 Scalar + 2 Inline Table-Valued Function) |
| **Chương 3 – 3.4.** Xây dựng Trigger | Thiết kế và kiểm thử Trigger | Mục 7.4 (4 nhóm Trigger: `AFTER` kiểm tra hợp đồng & kiêm nhiệm, Audit Log, `INSTEAD OF DELETE`) |
| **Chương 3 – 3.5.** Xây dựng giao tác | Thiết kế và kiểm thử Transaction | Mục 7.5 (4 Giao tác đa bảng với `SET XACT_ABORT ON`, `TRY...CATCH`, `UPDLOCK/HOLDLOCK`, `DENY CONNECT`) |
| **Chương 3 – 3.6.** Ứng dụng đối tượng dữ liệu | Tích hợp đối tượng vào phần mềm | Mục 7.6 (Ánh xạ Route/Màn hình EJS ↔ Đối tượng SQL Server ↔ Database Role) |

### Quy cách sản phẩm nộp cuối kỳ

- Mã nguồn chương trình ứng dụng (ExpressJS + EJS MVC tinh gọn).
- Mã nguồn CSDL (`CREATE DATABASE`, `TABLE`, ràng buộc, dữ liệu mẫu) nằm trong thư mục `db/`.
- Mã nguồn tạo các đối tượng SQL Server và kịch bản phân quyền (tách file rõ ràng trong `db/`, xem Mục 6.2 & 9.2).
- Báo cáo bản Word (`.docx`) và PDF (`.pdf`).
- **Quy ước tên tệp nộp:** `<Mã nhóm_Mã lớp_Tên tệp>` (cần điền mã nhóm và mã lớp chính thức trước khi đóng gói nộp).

---

## 2. Tái sử dụng Kiến trúc `projectQLNS`, Phạm vi và Khung Chương 1

### 2.1. Đề tài lựa chọn và chiến lược tái sử dụng từ `projectQLNS`

**Hệ thống quản lý hồ sơ nhân sự, phân công phòng ban và hợp đồng lao động tại Trường Đại học Thủy lợi.**

Để tận dụng tối đa sự quen thuộc từ môn Công nghệ Web (`https://github.com/Stung1406/projectQLNS`), nhóm **giữ nguyên bộ khung kiến trúc MVC Server-Rendered CRUD, cách đặt tên route/view/thuộc tính quen thuộc**, nhưng **thay đổi công nghệ sang Node.js + ExpressJS + EJS + SQL Server**, **thu hẹp phạm vi nghiệp vụ** và **nâng cấp chiều sâu CSDL**:

| Thành phần kiến trúc | Trong `projectQLNS` (Môn Công nghệ Web) | Chuyển đổi sang Đề tài HQTCSDL |
|---|---|---|
| **Mô hình ứng dụng** | Laravel MVC + Blade Server-Rendered | **ExpressJS MVC + EJS** Server-Rendered (giữ layout chung `views/layouts/app.ejs`, header, thanh menu, nút đăng xuất) |
| **Tổ chức thư mục** | `routes/web.php`, `app/Http/Controllers/`, `resources/views/`, `public/css/`, `database/` | `routes/web.js`, `controllers/`, `repositories/` (thay Model Eloquent), `views/`, `public/css/`, **`db/`** (chứa trực tiếp các file `.sql`) |
| **Module CRUD** | 5 resource: `departments`, `employees`, `contracts`, `recruitments`, `attendances` + `/register` ảo | **Giữ:** `departments`, `employees`, `contracts` • **Cắt bỏ:** `recruitments`, `attendances`, `/register` ảo • **Bổ sung gọn:** `assignments` (phân công N–N), `profile` (`/me`), `admin` (SQL Role & `AuditLogs`) |
| **Mẫu giao diện** | Mỗi module gồm `index`, `create`, `edit`, `show`, `_form` | Giữ nguyên cấu trúc 4 view + partial `_form.ejs` cho `departments`, `employees`, `contracts`, `assignments` |
| **Quy ước tên cột** | `DepartmentID`, `DepartmentName`, `Description`, `PhoneNumber`, `Email`, `Status`, `FullName`, `DateOfBirth`, `Gender`, `ContractType`, `StartDate`, `EndDate`, `BaseSalary` | Giữ tối đa các tên cột quen thuộc để chuyển đổi nhanh biểu mẫu & controller |
| **Tầng dữ liệu & Bảo mật** | Eloquent ORM + SQLite (mọi user đăng nhập đều ngang quyền) | Bỏ ORM, thay bằng **`repositories/` dùng `mssql` kết nối theo đúng SQL Login của người dùng**, chỉ gọi **View / Function / Stored Procedure / Transaction** |

### 2.2. Phạm vi chức năng

**Trong phạm vi triển khai:**

- Quản lý danh mục đơn vị / khoa / phòng ban (`departments`: CRUD).
- Quản lý hồ sơ nhân sự (`employees`: CRUD không xóa vật lý).
- Quản lý phân công công tác & **kiêm nhiệm nhiều phòng ban (N–N)** (`assignments`: gán đơn vị chính, kiêm nhiệm, đổi đơn vị chính, kết thúc phân công).
- Quản lý hợp đồng lao động (`contracts`: tra cứu, tiếp nhận kèm HĐ đầu tiên, gia hạn, chấm dứt hợp đồng).
- Quản trị tài khoản SQL Server (`LOGIN` / `USER`), gán/đổi `DATABASE ROLE` và tra cứu ma trận quyền từ System Catalog (`admin`).
- Xem & tra cứu nhật ký kiểm toán biến động dữ liệu (`AuditLogs`).
- Dashboard thống kê nhân sự chính thức, nhân sự kiêm nhiệm & hợp đồng sắp hết hạn theo phạm vi quyền.

**Ngoài phạm vi triển khai (đã cắt gọn từ `projectQLNS`):**

- Tuyển dụng (`recruitments`).
- Chấm công (`attendances`), tính lương tháng chi tiết, thuế/bảo hiểm.
- Luồng đăng ký tài khoản ảo (`/register` không lưu DB).
- Phân quyền đa vai trò (multi-role) hoặc bảng quyền tùy biến giả lập ở tầng Web.

### 2.3. Định hướng 3 luồng nghiệp vụ chính cho Biểu đồ Swimlane (`1.2.1.1`)

1. **Luồng 1 – Tiếp nhận nhân sự mới, phân công đơn vị chính & ký hợp đồng đầu tiên:**
   *Actor:* `HR Manager` ↔ `ExpressJS MVC` ↔ `SQL Server (Transaction + Trigger)`.  
   Gửi biểu mẫu `employees/create` → gọi `sp_Tx_OnboardEmployee` → thêm `Employees` → thêm phân công chính (`IsPrimary = 1`) vào `EmployeeDepartments` → thêm `Contracts` đầu tiên → Trigger kiểm tra quy tắc hợp đồng & phân công → Trigger Audit ghi vết vào `AuditLogs` → `COMMIT` (hoặc `ROLLBACK` toàn bộ nếu lỗi).
2. **Luồng 2 – Phân công kiêm nhiệm, gia hạn hoặc chấm dứt hợp đồng & thu hồi quyền:**
   *Actor:* `HR Manager` ↔ `ExpressJS MVC` ↔ `SQL Server (Transaction + Security)`.  
   - Nhánh phân công / kiêm nhiệm: gọi `sp_Tx_AssignDepartment` thêm đơn vị kiêm nhiệm hoặc đổi đơn vị chính (tự động hạ `IsPrimary = 0` ở phân công chính cũ).  
   - Nhánh gia hạn: gọi `sp_Tx_RenewContract` (dùng khóa `UPDLOCK, HOLDLOCK`) đóng hợp đồng `Active` cũ sang `Expired`, tạo hợp đồng mới `Active`, cập nhật chức vụ phân công nếu có.  
   - Nhánh nghỉ việc: gọi `sp_Tx_TerminateEmployment` thanh lý hợp đồng, **kết thúc toàn bộ phân công đang `Active` ở mọi phòng ban**, chuyển `Employees.Status = 'Terminated'`, đặt `UserAccounts.IsLocked = 1` và thực thi `DENY CONNECT TO [sql_user]` ngay trong giao tác.
3. **Luồng 3 – Đăng nhập & tra cứu dữ liệu theo phân quyền SQL Server (Data Scope N–N):**
   *Actor:* Người dùng ↔ `ExpressJS MVC` ↔ `SQL Server Security Engine`.  
   Đăng nhập bằng SQL Login → Backend mở kết nối bằng chính SQL Login đó → gọi `sp_GetCurrentUserContext` lấy vai trò SQL & tập đơn vị phụ trách → truy vấn `vw_Employees_Scoped`, `vw_EmployeeAssignments_Scoped`, `vw_Contracts_Scoped` → SQL Server dùng `EXISTS` với `fn_GetCallerDepartments()` lọc dòng (`ALL` / `DEPARTMENT` / `SELF`) không trùng lặp và che cột nhạy cảm trước khi render EJS.

### 2.4. Danh mục Use Case theo 4 Actor (`1.2.1.2`)

Bốn Actor ánh xạ 1–1 với bốn `DATABASE ROLE` trong SQL Server:

- **`Administrator` (`role_admin`):** Đăng nhập, Xem Dashboard tổng quan, Quản lý tài khoản SQL (`CREATE LOGIN/USER`, khóa/mở khóa), Gán/đổi `DATABASE ROLE`, Xem ma trận phân quyền từ `sys.database_*`, Xem nhật ký `AuditLogs`.
- **`HR Manager` (`role_hr`):** Đăng nhập, Xem Dashboard thống kê toàn trường, Quản lý danh mục phòng ban (`departments` CRUD), Tiếp nhận/tra cứu/cập nhật hồ sơ nhân sự toàn trường, Phân công & quản lý kiêm nhiệm nhiều phòng ban (`assignments`), Tra cứu/gia hạn/chấm dứt hợp đồng lao động toàn trường, Xem hợp đồng sắp hết hạn, Xem hồ sơ cá nhân.
- **`Department Manager` (`role_dept_manager`):** Đăng nhập, Xem Dashboard phạm vi các đơn vị mình phụ trách, Xem danh sách phòng ban liên quan, Tra cứu nhân sự (bao gồm cả nhân sự kiêm nhiệm) thuộc đơn vị mình, Xem chi tiết phân công kiêm nhiệm của nhân sự đơn vị mình, Xem danh sách & thời hạn hợp đồng (bị che `BaseSalary`), Xem hợp đồng sắp hết hạn trong đơn vị, Xem hồ sơ cá nhân.
- **`Employee` (`role_employee`):** Đăng nhập, Xem hồ sơ cá nhân, Xem các phòng ban/chức vụ mình đang công tác và kiêm nhiệm, Xem lịch sử hợp đồng và thu nhập định mức của chính mình.

### 2.5. Luồng giao diện MVC kế thừa `projectQLNS` (`1.2.1.3`)

Thanh điều hướng trong `views/layouts/app.ejs` kế thừa bố cục từ `layouts/app.blade.php` của `projectQLNS`, hiển thị menu theo vai trò trả về từ SQL Server:

```mermaid
flowchart LR
    Login["Đăng nhập (SQL Login)"] --> Home["Trang chủ / Dashboard Thống kê"]
    Home --> Depts["Phòng ban (CRUD: index/create/edit/show)"]
    Home --> Emps["Nhân viên (index/create/edit/show)"]
    Emps --> Assigns["Phân công & Kiêm nhiệm N-N"]
    Home --> Contracts["Hợp đồng (index/show/renew/terminate)"]
    Home --> Profile["Hồ sơ Cá nhân (/me)"]
    Home --> AdminSec["Quản trị SQL Role & AuditLogs"]
```

---

## 3. Thiết kế Cơ sở Dữ liệu Quan hệ – 7 Bảng chuẩn 3NF (`1.2.1.4`)

### 3.1. Nguyên tắc thiết kế và hỗ trợ quan hệ N–N Nhân viên – Phòng ban

1. **Loại bỏ bảng `Roles` / `Permissions` giả lập ở tầng Web:** Quyền và vai trò được thiết lập trực tiếp bằng `DATABASE ROLE`, `GRANT`, `DENY`, `REVOKE` của SQL Server (`sys.database_principals`, `sys.database_role_members`, `sys.database_permissions`).
2. **Hỗ trợ 1 nhân viên làm việc tại nhiều phòng ban (N–N):** Trong thực tế tại Trường Đại học Thủy lợi, một giảng viên/cán bộ có thể công tác chính tại 1 khoa và **kiêm nhiệm tại một hoặc nhiều khoa/phòng khác** với chức vụ khác nhau tại mỗi đơn vị. Do đó, nhóm **tách `DepartmentID` và `PositionID` ra khỏi `Employees`** và tạo bảng trung gian **`EmployeeDepartments`**.
3. **Bổ sung bảng `AuditLogs`:** Lưu vết kiểm toán tự động do Trigger ghi lại. Tổng cộng CSDL có **đúng 7 bảng chuẩn 3NF** (khớp trọn vẹn giới hạn **5–7 bảng** của giảng viên).

### 3.2. Sơ đồ ERD (7 bảng)

```mermaid
erDiagram
    DEPARTMENTS ||--o{ EMPLOYEE_DEPARTMENTS : "tiep_nhan"
    POSITIONS ||--o{ EMPLOYEE_DEPARTMENTS : "chuc_vu_tai_don_vi"
    EMPLOYEES ||--o{ EMPLOYEE_DEPARTMENTS : "cong_tac_kiem_nhiem"
    EMPLOYEES ||--o{ CONTRACTS : "ky_hop_dong"
    EMPLOYEES |o--o| USER_ACCOUNTS : "anh_xa_sql_user"

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentCode UK
        nvarchar DepartmentName UK
        nvarchar Description
        varchar PhoneNumber
        varchar Email
        varchar Status
    }
    POSITIONS {
        int PositionID PK
        varchar PositionCode UK
        nvarchar PositionName UK
        decimal AllowanceCoeff
        varchar Status
    }
    EMPLOYEES {
        int EmployeeID PK
        varchar EmployeeCode UK
        nvarchar FullName
        nvarchar Gender
        date DateOfBirth
        varchar CitizenID UK
        varchar Email UK
        varchar PhoneNumber
        nvarchar Address
        date HireDate
        varchar Status
    }
    EMPLOYEE_DEPARTMENTS {
        int AssignmentID PK
        int EmployeeID FK
        int DepartmentID FK
        int PositionID FK
        bit IsPrimary
        date StartDate
        date EndDate
        varchar Status
    }
    CONTRACTS {
        int ContractID PK
        varchar ContractNumber UK
        int EmployeeID FK
        varchar ContractType
        date SignedDate
        date StartDate
        date EndDate
        decimal BaseSalary
        varchar Status
        nvarchar Note
    }
    USER_ACCOUNTS {
        int AccountID PK
        sysname SqlUserName UK
        int EmployeeID FK
        bit IsLocked
        datetime2 CreatedAt
        datetime2 LastLoginAt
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

> **Giải quyết khóa ngoại vòng tròn cho Trưởng đơn vị (hỗ trợ kiêm nhiệm):** Bảng `Departments` **không** chứa `ManagerEmployeeID` trỏ ngược về `Employees`. Các đơn vị mà `role_dept_manager` phụ trách được xác định một chiều qua chuỗi liên kết:  
> `USER_NAME()` → `UserAccounts.SqlUserName` → `UserAccounts.EmployeeID` → `EmployeeDepartments (Status = 'Active')` → tập `DepartmentID`.

### 3.3. Đặc tả chi tiết thuộc tính và ràng buộc của 7 bảng

| STT | Bảng | Thuộc tính chính | Khóa & Ràng buộc quan trọng | Mục đích |
|---|---|---|---|---|
| 1 | `Departments` | `DepartmentID`, `DepartmentCode`, `DepartmentName`, `Description`, `PhoneNumber`, `Email`, `Status` | PK `DepartmentID` (IDENTITY); UK `DepartmentCode`, `DepartmentName`; CHECK `Status IN ('Active', 'Inactive')`; DEFAULT `Status = 'Active'` | Danh mục khoa, phòng, đơn vị |
| 2 | `Positions` | `PositionID`, `PositionCode`, `PositionName`, `AllowanceCoeff`, `Status` | PK `PositionID` (IDENTITY); UK `PositionCode`, `PositionName`; CHECK `AllowanceCoeff >= 0 AND AllowanceCoeff <= 5.0`; CHECK `Status IN ('Active', 'Inactive')` | Danh mục chức vụ và hệ số phụ cấp |
| 3 | `Employees` | `EmployeeID`, `EmployeeCode`, `FullName`, `Gender`, `DateOfBirth`, `CitizenID`, `Email`, `PhoneNumber`, `Address`, `HireDate`, `Status` | PK `EmployeeID`; UK `EmployeeCode`, `CitizenID`, `Email`; CHECK `Status IN ('Active', 'OnLeave', 'Terminated')`; CHECK `DATEDIFF(YEAR, DateOfBirth, HireDate) >= 18` | Hồ sơ gốc nhân sự (không chứa khóa ngoại phòng ban/chức vụ) |
| 4 | `EmployeeDepartments` | `AssignmentID`, `EmployeeID`, `DepartmentID`, `PositionID`, `IsPrimary`, `StartDate`, `EndDate`, `Status` | PK `AssignmentID`; FK `EmployeeID` → `Employees`, `DepartmentID` → `Departments`, `PositionID` → `Positions`; CHECK `Status IN ('Active', 'Ended')`; CHECK `EndDate IS NULL OR EndDate >= StartDate`; **Filtered Unique Index** trên `(EmployeeID, DepartmentID) WHERE Status = 'Active'` (không trùng 2 phân công hiệu lực cùng phòng ban) và trên `(EmployeeID) WHERE IsPrimary = 1 AND Status = 'Active'` (tối đa 1 đơn vị chính) | Bảng trung gian N–N lưu phân công chính và kiêm nhiệm tại nhiều phòng ban |
| 5 | `Contracts` | `ContractID`, `ContractNumber`, `EmployeeID`, `ContractType`, `SignedDate`, `StartDate`, `EndDate`, `BaseSalary`, `Status`, `Note` | PK `ContractID`; UK `ContractNumber`; FK `EmployeeID` → `Employees`; CHECK `ContractType IN ('Probation', 'FixedTerm', 'Indefinite')`; CHECK `Status IN ('Active', 'Expired', 'Terminated')`; CHECK `BaseSalary > 0`; CHECK `EndDate IS NULL OR EndDate >= StartDate` | Hợp đồng lao động và lịch sử ký kết |
| 6 | `UserAccounts` | `AccountID`, `SqlUserName`, `EmployeeID`, `IsLocked`, `CreatedAt`, `LastLoginAt` | PK `AccountID`; UK `SqlUserName` (`sysname` khớp `USER_NAME()`); Filtered UK trên `EmployeeID WHERE EmployeeID IS NOT NULL` (cho phép tài khoản kỹ thuật Admin không gắn hồ sơ nhân sự); FK `EmployeeID` → `Employees`; DEFAULT `IsLocked = 0`, `CreatedAt = SYSDATETIME()` | Ánh xạ SQL Database User với hồ sơ nhân sự |
| 7 | `AuditLogs` | `LogID`, `TableName`, `RecordID`, `ActionType`, `OldData`, `NewData`, `ExecutedBySqlUser`, `ExecutedAt` | PK `LogID` (`BIGINT IDENTITY`); CHECK `ActionType IN ('INSERT', 'UPDATE', 'DELETE')`; DEFAULT `ExecutedAt = SYSDATETIME()`; không gắn FK cứng tới `UserAccounts` để vẫn ghi log khi thao tác từ SSMS | Nhật ký kiểm toán tự động do Trigger ghi |

### 3.4. Quy tắc kiêm nhiệm trên `EmployeeDepartments`

1. Một nhân sự có thể giữ nhiều phân công `Active` tại **nhiều phòng ban khác nhau** (với `PositionID` độc lập tại từng phòng ban).
2. Tại một thời điểm, mỗi nhân sự chỉ có **tối đa 1 đơn vị công tác chính** (`IsPrimary = 1` và `Status = 'Active'`), các đơn vị còn lại là kiêm nhiệm (`IsPrimary = 0`).
3. Không được tồn tại đồng thời 2 dòng `Active` cho cùng cặp `(EmployeeID, DepartmentID)`.
4. Quy tắc này được bảo vệ ở cả **2 lớp**: Filtered Unique Index trong định nghĩa bảng và Trigger `trg_EmployeeDepartments_ValidateRules`.

---

## 4. Thiết kế Mô hình Phân quyền sâu tại SQL Server (Trọng tâm Chương 2)

### 4.1. Định hướng lý thuyết cho mục `2.1` (Tổng quan các mô hình phân quyền)

- **DAC (Discretionary Access Control):** Cấp/thu hồi quyền trực tiếp trên đối tượng dữ liệu bằng DCL (`GRANT`, `REVOKE`, `DENY`).
- **RBAC (Role-Based Access Control):** Gom quyền vào **Vai trò (`DATABASE ROLE`)**, gán người dùng vào vai trò thay vì gán rời rạc từng người.
- **MAC / Row-Level & Column-Level Security (Data Scope):** Giới hạn dòng dữ liệu và cột nhạy cảm theo ngữ cảnh danh tính (`USER_NAME()`, `IS_ROLEMEMBER()`).
- **Kiến trúc bảo mật phân cấp của Microsoft SQL Server:**  
  `Server Login` → `Database User` → `Database Role` → `Object Permission (GRANT/DENY)` → `Row/Column Filtering (Scope)`.

### 4.2. Thiết kế phân quyền 100% tại SQL Server cho mục `2.2`

1. **4 Database Roles thật trong SQL Server (`CREATE ROLE`):**
   - `role_admin` – Quản trị SQL Login/User, gán Role, xem `vw_SqlSecurityMatrix` và đọc `AuditLogs`.
   - `role_hr` – Quản lý phòng ban, hồ sơ nhân sự, phân công kiêm nhiệm N–N và hợp đồng lao động toàn trường.
   - `role_dept_manager` – Xem nhân sự (kể cả kiêm nhiệm), phân công và thời hạn hợp đồng của những người **đang có phân công `Active` tại các đơn vị mình quản lý** (bị che `BaseSalary`).
   - `role_employee` – Chỉ xem hồ sơ cá nhân, các phân công/kiêm nhiệm của mình, lịch sử hợp đồng và thu nhập định mức của chính mình.
2. **Mỗi người dùng là một `SQL Login + Database User` thật:**
   - Tuyệt đối không dùng chung `sa`, `db_owner` hoặc 1 tài khoản dịch vụ quyền cao.
   - ExpressJS mở kết nối `mssql` bằng chính `SQL Login` của người đang đăng nhập → **kiểm thử qua Web hay mở SSMS gõ SQL trực tiếp đều chịu cùng một cơ chế kiểm soát**.
3. **Cấm truy cập bảng gốc & Ownership Chaining:**
   - `DENY SELECT, INSERT, UPDATE, DELETE` trực tiếp trên cả 7 bảng gốc cho `role_hr`, `role_dept_manager`, `role_employee` (và cấm sửa/xóa `AuditLogs` đối với cả `role_admin`).
   - Chỉ cấp `GRANT SELECT` trên các **View / Inline TVF** và `GRANT EXECUTE` trên các **Stored Procedure / Scalar Function** tương ứng từng Role.
4. **Lọc phạm vi dữ liệu N–N bằng `EXISTS` (chống nhân bản dòng):**
   - Với `role_dept_manager`, thay vì `INNER JOIN` trực tiếp gây lặp dòng khi nhân sự kiêm nhiệm ở 2 khoa cùng do người đó phụ trách, các View (`vw_Employees_Scoped`, `vw_Contracts_Scoped`) và TVF (`fn_GetExpiringContracts`) sử dụng:
     ```sql
     EXISTS (
         SELECT 1
         FROM dbo.EmployeeDepartments ed
         INNER JOIN dbo.fn_GetCallerDepartments() cd
             ON ed.DepartmentID = cd.DepartmentID
         WHERE ed.EmployeeID = e.EmployeeID
           AND ed.Status = 'Active'
     )
     ```
   - `role_admin` / `role_hr`: phạm vi `ALL` (che/mở cột theo ma trận quyền).
   - `role_employee`: phạm vi `SELF` (`ua.SqlUserName = USER_NAME()`).

```mermaid
flowchart TD
    UI["Giao diện Web (ExpressJS + EJS MVC)"] --> Auth["Repository kết nối bằng chính SQL Login của User"]
    SSMS["Kiểm thử trực tiếp trên SSMS bằng SQL Login"] --> Engine["SQL Server Security Engine"]
    Auth --> Engine
    Engine --> CheckRole["Kiểm tra Database Role (role_admin / role_hr / role_dept_manager / role_employee)"]
    CheckRole --> DCL["Kiểm tra DCL: DENY 7 Bảng gốc, chỉ GRANT View / SP / Function"]
    DCL --> Scope["Lọc dòng EXISTS qua fn_GetCallerDepartments() & Che cột nhạy cảm"]
    Scope --> Base["7 Bảng chuẩn 3NF + Trigger Validate & ghi AuditLogs"]
```

---

## 5. Ma trận Phân quyền Chốt (Nghiệp vụ & Đối tượng SQL Server)

### 5.1. Ma trận quyền chức năng & phạm vi dữ liệu

| Chức năng | `role_admin` | `role_hr` | `role_dept_manager` | `role_employee` |
|---|---|---|---|---|
| Quản trị SQL Login / User & Gán Role | Toàn quyền | Không | Không | Không |
| Xem ma trận quyền SQL (`sys.database_*`) | Có | Không | Không | Không |
| Xem nhật ký `AuditLogs` | Toàn hệ thống (Chỉ đọc) | Không | Không | Không |
| Sửa / Xóa `AuditLogs` | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** |
| Quản lý danh mục phòng ban (`departments` CRUD) | Xem | Toàn quyền (qua SP) | Xem đơn vị mình | Xem đơn vị mình |
| Xem hồ sơ nhân sự | Không | Toàn trường (`ALL`) | Đơn vị mình (`EXISTS`, che `CitizenID`) | Cá nhân (`SELF`) |
| Thêm mới nhân sự (kèm phân công chính & HĐ đầu) | Không | Có (qua Transaction) | Không | Không |
| Cập nhật hồ sơ nhân sự | Không | Có | Không | Không |
| Xóa vật lý hồ sơ nhân sự | **Cấm (Trigger)** | **Cấm (Trigger)** | **Cấm** | **Cấm** |
| Xem phân công / kiêm nhiệm (`assignments`) | Không | Toàn trường | Đơn vị mình (`DEPARTMENT`) | Cá nhân (`SELF`) |
| Thêm kiêm nhiệm / Đổi đơn vị chính / Kết thúc phân công | Không | Có (qua Transaction) | Không | Không |
| Xem danh sách & thời hạn hợp đồng | Không | Toàn trường (đầy đủ `BaseSalary`) | Đơn vị mình (**ẩn `BaseSalary`**) | Cá nhân (đầy đủ của mình) |
| Gia hạn / Chấm dứt hợp đồng | Không | Có (qua Transaction) | Không | Không |
| Xem hợp đồng sắp hết hạn | Không | Toàn trường | Đơn vị mình | Không |
| Thống kê nhân sự chính thức & kiêm nhiệm | Toàn trường | Toàn trường | Đơn vị mình | Không |

### 5.2. Ma trận phân quyền mức Đối tượng SQL Server (`GRANT` / `DENY`)

| Đối tượng SQL Server | Loại | `role_admin` | `role_hr` | `role_dept_manager` | `role_employee` |
|---|---|---|---|---|---|
| 7 bảng gốc | Table | `DENY` ghi/xóa (`SELECT` riêng `AuditLogs`, `UserAccounts`, `Departments`) | `DENY` trực tiếp | `DENY` trực tiếp | `DENY` trực tiếp |
| `vw_Employees_Scoped` | View | `DENY` | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` |
| `vw_EmployeeAssignments_Scoped` | View | `DENY` | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` |
| `vw_Contracts_Scoped` | View | `DENY` | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` |
| `vw_DepartmentHRStats` | View | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` | `DENY` |
| `vw_SqlSecurityMatrix` | View | `GRANT SELECT` | `DENY` | `DENY` | `DENY` |
| `sp_GetCurrentUserContext` | SP | `GRANT EXECUTE` | `GRANT EXECUTE` | `GRANT EXECUTE` | `GRANT EXECUTE` |
| `sp_ManageDepartment` | SP | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |
| `sp_SearchEmployees` | SP | `DENY` | `GRANT EXECUTE` | `GRANT EXECUTE` | `DENY` |
| `sp_UpdateEmployeeProfile` | SP | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |
| `sp_Admin_CreateSqlAccount` | SP | `GRANT EXECUTE` | `DENY` | `DENY` | `DENY` |
| `sp_Admin_ChangeUserRole` | SP | `GRANT EXECUTE` | `DENY` | `DENY` | `DENY` |
| `fn_GetCallerDepartments` | Inline TVF | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` |
| `fn_CalcContractRemainingDays` | Scalar FN | `DENY` | `GRANT EXECUTE` | `GRANT EXECUTE` | `GRANT EXECUTE` |
| `fn_CalcMonthlyTotalIncome` | Scalar FN | `DENY` | `GRANT EXECUTE` | `DENY` | `GRANT EXECUTE` |
| `fn_GetExpiringContracts` | Inline TVF | `DENY` | `GRANT SELECT` | `GRANT SELECT` | `DENY` |
| `sp_Tx_OnboardEmployee` | TX SP | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |
| `sp_Tx_AssignDepartment` | TX SP | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |
| `sp_Tx_RenewContract` | TX SP | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |
| `sp_Tx_TerminateEmployment` | TX SP | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |

> *Ghi chú bảo mật:* Tài khoản `role_admin` được cấp quyền tối thiểu để thực thi `CREATE LOGIN` / `CREATE USER` / `ALTER ROLE` / `DENY CONNECT` (ví dụ `ALTER ANY LOGIN` ở server-level và `ALTER ANY USER` / `ALTER ANY ROLE` ở database-level cho login quản trị chuyên biệt), **không** cấp `sa` hay `sysadmin`.

---

## 6. Công nghệ, Kiến trúc MVC EJS và Tổ chức Thư mục Dự án

### 6.1. Ngăn xếp công nghệ

| Thành phần | Công nghệ |
|---|---|
| Kiến trúc & Backend | Node.js, ExpressJS (MVC Server-Rendered giống `projectQLNS`) |
| Template giao diện | **EJS** (tương đương Blade của Laravel: layout, partial `_form.ejs`) |
| CSS / UI | CSS tĩnh (`public/css/app.css`) + Bootstrap gọn nhẹ |
| Hệ quản trị CSDL | Microsoft SQL Server (2019/2022) |
| Công cụ quản trị & kiểm thử | SQL Server Management Studio (SSMS) |
| Kết nối CSDL | Package `mssql` (Node.js) |
| Quản lý phiên | `express-session` + bản đồ Connection Pool gắn với từng `SQL Login` |

### 6.2. Cấu trúc thư mục mã nguồn (tương đồng `projectQLNS`, tích hợp `db/`)

```text
QLHSNSDHTL/
├── app.js                            # Khởi tạo ExpressJS, EJS, session, static, route
├── package.json
├── routes/
│   └── web.js                        # Tương đương routes/web.php (RESTful CRUD routes)
├── controllers/                      # Điều phối HTTP & render EJS (không chứa SQL thô)
│   ├── AuthController.js
│   ├── DashboardController.js
│   ├── DepartmentController.js       # CRUD departments (kế thừa projectQLNS)
│   ├── EmployeeController.js         # CRUD employees (kế thừa projectQLNS)
│   ├── AssignmentController.js       # Phân công & kiêm nhiệm N-N
│   ├── ContractController.js         # Hợp đồng, gia hạn & thanh lý
│   ├── ProfileController.js          # Hồ sơ cá nhân (/me)
│   └── AdminSecurityController.js    # SQL Login/Role & AuditLogs
├── repositories/                     # Thay Eloquent Model: chỉ gọi View/FN/SP/TX qua mssql
│   ├── sqlConnectionManager.js       # Quản lý Pool theo SQL Login của từng session
│   ├── departmentRepository.js
│   ├── employeeRepository.js
│   ├── assignmentRepository.js
│   ├── contractRepository.js
│   └── adminSecurityRepository.js
├── middlewares/
│   └── authSqlSession.js             # Kiểm tra phiên & gán ngữ cảnh user vào res.locals
├── views/                            # Tương đương resources/views/*.blade.php
│   ├── layouts/
│   │   └── app.ejs                   # Header, nav theo role, tên user, nút Đăng xuất
│   ├── home.ejs                      # Dashboard thống kê
│   ├── auth/
│   │   └── login.ejs
│   ├── departments/                  # index, create, edit, show, _form.ejs
│   ├── employees/                    # index, create, edit, show, _form.ejs
│   ├── assignments/                  # index, create, edit, _form.ejs
│   ├── contracts/                    # index, show, renew, terminate
│   ├── profile/
│   │   └── me.ejs
│   └── admin/                        # security.ejs, create_user.ejs, audit_logs.ejs
├── public/
│   └── css/
│       └── app.css
└── db/                               # Toàn bộ mã nguồn CSDL & đối tượng SQL Server
    ├── 01_Schema_Seed.sql            # Tạo DB, 7 bảng chuẩn 3NF, ràng buộc, index & dữ liệu mẫu
    ├── 02_Security_Roles.sql         # Tạo 4 Database Roles, SQL Logins/Users, GRANT/DENY
    ├── 03_Views.sql                  # 5 Views
    ├── 04_Functions.sql              # 2 Scalar Functions + 2 Inline TVFs
    ├── 05_Triggers.sql               # 4 nhóm Triggers (AFTER & INSTEAD OF)
    ├── 06_Procedures_Transactions.sql # 6 Stored Procedures + 4 Transaction SPs
    └── 07_Test_Scripts.sql           # Kịch bản kiểm thử phân quyền, N-N, Trigger & TX trên SSMS
```

### 6.3. Nguyên tắc kỹ thuật bắt buộc

1. **Không sử dụng `sa` hoặc `db_owner`** trong cấu hình kết nối của ứng dụng Web.
2. **Phiên kết nối theo đúng danh tính người dùng:** Đóng Connection Pool khi người dùng đăng xuất hoặc hết phiên; không lưu mật khẩu dạng văn bản thuần ra đĩa.
3. **Không viết câu SQL thô truy cập trực tiếp 7 bảng gốc trong `controllers/` hoặc `repositories/`.**
4. **Tham số hóa hoàn toàn** bằng `request.input(...)`; Dynamic SQL quản trị (`CREATE LOGIN`, `CREATE USER`, `ALTER ROLE`, `DENY CONNECT`) bắt buộc bọc tên định danh bằng `QUOTENAME(...)`.
5. **Bắt mã lỗi SQL Server** (`CHECK`, `UNIQUE`, `Trigger`, `THROW`, lỗi quyền `229`) và hiển thị thông báo flash rõ ràng trên giao diện EJS.

---

## 7. Đặc tả 23 Đối tượng SQL Server thuộc 5 nhóm & Cách ứng dụng (`3.1` → `3.6`)

Tổng cộng **23 đối tượng**: **5 Views + 6 Stored Procedures + 4 Functions + 4 nhóm Triggers + 4 Transactions**.

### 7.1. Nhóm View (`3.1` – 5 Views)

| STT | Tên View | Mục đích & Logic xử lý bảo mật |
|---|---|---|
| 1 | `vw_Employees_Scoped` | Danh sách hồ sơ nhân sự kèm tên **đơn vị chính**, chức vụ chính và **số đơn vị đang công tác (`ActiveDeptCount`)**. Lọc phạm vi `ALL` / `DEPARTMENT` / `SELF` dùng `EXISTS` với `fn_GetCallerDepartments()` (chống trùng dòng với nhân sự kiêm nhiệm); che `CitizenID` theo vai trò. |
| 2 | `vw_EmployeeAssignments_Scoped` | Hiển thị chi tiết phân công N–N (Nhân sự ↔ Phòng ban ↔ Chức vụ ↔ `IsPrimary` ↔ `StartDate` / `EndDate` ↔ `Status`), lọc theo phạm vi quyền (`ALL` / thuộc đơn vị quản lý / `SELF`). |
| 3 | `vw_Contracts_Scoped` | Nối `Contracts`, `Employees`, đơn vị chính và gọi `fn_CalcContractRemainingDays()`. Lọc dòng bằng `EXISTS` qua `EmployeeDepartments` + `fn_GetCallerDepartments()` (chống nhân bản dòng); dùng `CASE` che `BaseSalary` đối với `role_dept_manager`. |
| 4 | `vw_DepartmentHRStats` | Thống kê theo từng phòng ban: **số nhân sự chính thức (`IsPrimary = 1`)**, **số nhân sự kiêm nhiệm (`IsPrimary = 0`)**, số hợp đồng hiệu lực, số hợp đồng sắp hết hạn (≤ 30 ngày) và tổng quỹ lương (ẩn quỹ lương với `role_dept_manager`). Lọc theo `fn_GetCallerDepartments()` khi người gọi là Trưởng đơn vị. |
| 5 | `vw_SqlSecurityMatrix` | Truy vấn trực tiếp **System Catalog của SQL Server** (`sys.database_principals`, `sys.database_role_members`, `sys.database_permissions`, `sys.objects`) để hiển thị User, Database Role và quyền `GRANT`/`DENY` thật lên trang Admin. |

### 7.2. Nhóm Stored Procedure (`3.2` – 6 Procedures nghiệp vụ & quản trị)

| STT | Tên Stored Procedure | Tham số chính | Mục đích & Xử lý |
|---|---|---|---|
| 1 | `sp_GetCurrentUserContext` | *(không có)* | Dựa vào `USER_NAME()` và `IS_ROLEMEMBER()` trả về `SqlUserName`, `ActiveRole`, `EmployeeID`, `FullName`, `IsLocked` và danh sách đơn vị đang công tác `Active` (dạng chuỗi/JSON gọn hoặc result set thứ 2). |
| 2 | `sp_ManageDepartment` | `@Action` (`INSERT`/`UPDATE`/`DEACTIVATE`), `@DepartmentID`, `@DepartmentCode`, `@DepartmentName`, `@Description`, `@PhoneNumber`, `@Email` | Phục vụ CRUD phòng ban (`departments`) kế thừa `projectQLNS` (chỉ `GRANT EXECUTE` cho `role_hr`); chặn ngừng hoạt động (`Inactive`) nếu phòng ban vẫn còn phân công `Active`. |
| 3 | `sp_SearchEmployees` | `@Keyword`, `@DepartmentID`, `@PositionID`, `@Status` | Tìm kiếm, lọc nhân sự theo phòng ban/chức vụ thông qua `EXISTS` trên `EmployeeDepartments` kết hợp `vw_Employees_Scoped` (tự động kế thừa phân quyền SQL Role). |
| 4 | `sp_UpdateEmployeeProfile` | `@EmployeeID`, `@FullName`, `@Gender`, `@DateOfBirth`, `@Email`, `@PhoneNumber`, `@Address` | Cập nhật thông tin hồ sơ gốc nhân sự (chỉ `role_hr`), chặn cập nhật nhân sự đã `Terminated`. |
| 5 | `sp_Admin_CreateSqlAccount` | `@SqlUserName`, `@Password`, `@RoleName`, `@EmployeeID` | Tạo `SQL LOGIN`, `DATABASE USER`, gán `DATABASE ROLE` (`ALTER ROLE ... ADD MEMBER`) và chèn `UserAccounts` bằng Dynamic SQL an toàn (`QUOTENAME()`). *(Lưu ý kỹ thuật: `CREATE LOGIN` là lệnh server-level, phải đặt ngoài `BEGIN TRANSACTION`; phần `CREATE USER` / `ALTER ROLE` / `INSERT UserAccounts` chạy trong Transaction).* |
| 6 | `sp_Admin_ChangeUserRole` | `@SqlUserName`, `@NewRoleName` | Kiểm tra hợp lệ trong 4 Role cho phép, gỡ Role cũ (`ALTER ROLE ... DROP MEMBER`) và gán Role mới (`ALTER ROLE ... ADD MEMBER`). |

### 7.3. Nhóm Function (`3.3` – 4 Functions: 2 Scalar + 2 Inline TVF)

| STT | Tên Function | Loại | Tham số & Đầu ra | Mục đích |
|---|---|---|---|---|
| 1 | `fn_GetCallerDepartments()` | Inline TVF | *(không)* → `TABLE (DepartmentID INT)` | Trả về **tập `DepartmentID`** mà `USER_NAME()` hiện tại đang có phân công `Active` trong `EmployeeDepartments` (phục vụ lọc Data Scope N–N). |
| 2 | `fn_CalcContractRemainingDays` | Scalar FN | `(@EndDate DATE, @Status VARCHAR(20))` → `INT` | Tính số ngày hiệu lực còn lại của hợp đồng (`NULL` nếu không thời hạn hoặc không còn `Active`). |
| 3 | `fn_CalcMonthlyTotalIncome` | Scalar FN | `(@EmployeeID INT)` → `DECIMAL(18,2)` | Tính `BaseSalary * (1 + MAX(AllowanceCoeff))` dựa trên hợp đồng `Active` và **hệ số phụ cấp chức vụ cao nhất** trong các phân công `Active` (đúng quy chế kiêm nhiệm). |
| 4 | `fn_GetExpiringContracts` | Inline TVF | `(@DaysThreshold INT)` → `TABLE` | Trả về danh sách hợp đồng `Active` sắp hết hạn trong `@DaysThreshold` ngày; lọc phạm vi đơn vị bằng `EXISTS` qua `EmployeeDepartments` + `fn_GetCallerDepartments()`. |

### 7.4. Nhóm Trigger (`3.4` – 4 nhóm Trigger: `AFTER` & `INSTEAD OF`)

| STT | Tên Trigger | Bảng & Sự kiện | Loại | Mục đích nghiệp vụ |
|---|---|---|---|---|
| 1 | `trg_Contracts_ValidateRules` | `Contracts` – `INSERT, UPDATE` | `AFTER` | Chặn ký hợp đồng cho nhân sự đã `Terminated`; chặn 1 nhân sự có đồng thời 2 hợp đồng `Active` hoặc chồng lấn `[StartDate, EndDate]` (xử lý đa dòng trên `inserted`, dùng `THROW`). |
| 2 | `trg_EmployeeDepartments_ValidateRules` | `EmployeeDepartments` – `INSERT, UPDATE` | `AFTER` | Chặn phân công nhân sự đã `Terminated` hoặc phòng ban `Inactive`; chặn trùng 2 phân công `Active` cùng `(EmployeeID, DepartmentID)`; đảm bảo mỗi nhân sự có tối đa **1 đơn vị chính (`IsPrimary = 1`)** đang `Active`. |
| 3 | `trg_Audit_DataChanges` | `Contracts`, `Employees`, `EmployeeDepartments` – `INSERT, UPDATE, DELETE` | `AFTER` | Đọc `inserted`/`deleted` và `ORIGINAL_LOGIN()` / `USER_NAME()` để tự động ghi lịch sử thay đổi (`OldData`, `NewData`, `ActionType`) vào `AuditLogs`. *(Lưu ý kỹ thuật SQL Server: tách thành 3 trigger độc lập cùng ghi vào `AuditLogs`: `trg_Contracts_Audit`, `trg_Employees_Audit`, `trg_EmployeeDepartments_Audit`).* |
| 4 | `trg_Employees_PreventHardDelete` | `Employees` – `DELETE` | `INSTEAD OF` | Chặn hoàn toàn xóa vật lý hồ sơ nhân sự, hướng dẫn chuyển sang nghiệp vụ chấm dứt hợp đồng để bảo toàn lịch sử phân công, hợp đồng và vết kiểm toán. |

### 7.5. Nhóm Transaction (`3.5` – 4 Giao tác đa bảng nguyên tử)

Khuôn mẫu chuẩn cho cả 4 giao tác: `SET XACT_ABORT ON; BEGIN TRY BEGIN TRANSACTION ... COMMIT TRANSACTION; END TRY BEGIN CATCH IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION; THROW; END CATCH`.

| STT | Tên Transaction SP | Các bảng tác động | Kịch bản kiểm soát toàn vẹn & đồng thời |
|---|---|---|---|
| 1 | `sp_Tx_OnboardEmployee` | `Employees`, `EmployeeDepartments`, `Contracts`, `AuditLogs` | Thêm nhân sự mới + tạo phân công đơn vị chính (`IsPrimary = 1`) + ký hợp đồng đầu tiên trong 1 giao tác nguyên tử. Nếu bước phân công hoặc hợp đồng lỗi → `ROLLBACK` toàn bộ. |
| 2 | `sp_Tx_AssignDepartment` | `EmployeeDepartments`, `AuditLogs` | Phân công kiêm nhiệm mới, điều chuyển hoặc đổi đơn vị chính. Dùng gợi ý khóa `WITH (UPDLOCK, HOLDLOCK)` chống xung đột khi 2 HR thao tác cùng lúc: nếu gán `IsPrimary = 1` ở đơn vị mới thì tự động hạ `IsPrimary = 0` của phân công chính cũ trước khi chèn/cập nhật. |
| 3 | `sp_Tx_RenewContract` | `Contracts`, `EmployeeDepartments`, `AuditLogs` | Dùng khóa `WITH (UPDLOCK, HOLDLOCK)` đóng hợp đồng `Active` cũ (`Expired`), tạo hợp đồng mới (`Active`) và cập nhật chức vụ (`PositionID`) trên phân công chính (nếu có thay đổi). |
| 4 | `sp_Tx_TerminateEmployment` | `Contracts`, `EmployeeDepartments`, `Employees`, `UserAccounts`, `AuditLogs` + **SQL Security** | Thanh lý hợp đồng `Active` (`Terminated`) → **kết thúc toàn bộ phân công đang `Active` ở mọi phòng ban (`EmployeeDepartments.Status = 'Ended', EndDate = @TerminateDate`)** → chuyển `Employees.Status = 'Terminated'` → đặt `UserAccounts.IsLocked = 1` → thực thi **`DENY CONNECT TO [sql_user]` ngay bên trong Transaction** (lệnh mức Database hỗ trợ rollback đồng bộ). |

### 7.6. Ánh xạ MVC Route / Màn hình EJS ↔ Đối tượng SQL Server (`3.6`)

| Route / Màn hình EJS | Controller & Chức năng | Đối tượng SQL Server được gọi | Database Role được phép |
|---|---|---|---|
| `GET/POST /login`, `POST /logout` | `AuthController` – Xác thực bằng SQL Login | Kết nối `mssql` + `sp_GetCurrentUserContext` | Cả 4 Role |
| `GET /` (`home.ejs`) | `DashboardController` – Thống kê & cảnh báo hết hạn | `vw_DepartmentHRStats`, `fn_GetExpiringContracts(@Days)` | `role_admin`, `role_hr`, `role_dept_manager` |
| `/departments` (`index/create/edit/show`) | `DepartmentController` – CRUD phòng ban | `vw_DepartmentHRStats` (đọc), `sp_ManageDepartment` (ghi) | `role_hr` (CRUD), `role_admin`/`role_dept_manager` (xem) |
| `/employees` (`index/create/edit/show`) | `EmployeeController` – Danh sách, tiếp nhận, sửa hồ sơ | `sp_SearchEmployees`, `vw_Employees_Scoped`, `sp_Tx_OnboardEmployee`, `sp_UpdateEmployeeProfile`, Trigger Audit & Block Delete | `role_hr` (toàn quyền), `role_dept_manager` (xem đơn vị mình) |
| `/assignments` (`index/create/edit`) | `AssignmentController` – Phân công & kiêm nhiệm N–N | `vw_EmployeeAssignments_Scoped`, `sp_Tx_AssignDepartment`, Trigger Validate & Audit | `role_hr` (toàn quyền), `role_dept_manager` (xem đơn vị mình) |
| `/contracts` (`index/show/renew/terminate`) | `ContractController` – Hợp đồng, gia hạn, thanh lý | `vw_Contracts_Scoped`, `fn_CalcContractRemainingDays`, `sp_Tx_RenewContract`, `sp_Tx_TerminateEmployment`, Trigger Validate & Audit | `role_hr` (toàn quyền), `role_dept_manager` (chỉ xem, ẩn lương) |
| `GET /me` (`profile/me.ejs`) | `ProfileController` – Hồ sơ, kiêm nhiệm & thu nhập cá nhân | `vw_Employees_Scoped`, `vw_EmployeeAssignments_Scoped`, `vw_Contracts_Scoped`, `fn_CalcMonthlyTotalIncome` | `role_employee` (và các Role khác có hồ sơ cá nhân) |
| `/admin/security`, `/admin/users`, `/admin/audit-logs` | `AdminSecurityController` – Quản trị SQL Role & Audit | `vw_SqlSecurityMatrix`, `sp_Admin_CreateSqlAccount`, `sp_Admin_ChangeUserRole`, `SELECT AuditLogs` | `role_admin` |

---

## 8. Phạm vi Dữ liệu Mô phỏng và Tài khoản Demo

Hệ thống mô phỏng dữ liệu một số đơn vị thuộc Trường Đại học Thủy lợi (dữ liệu giả lập phục vụ học tập):

- **Đơn vị mẫu (5 đơn vị):** Khoa Công nghệ thông tin, Khoa Công trình, Khoa Kinh tế và Quản lý, Phòng Tổ chức - Cán bộ, Phòng Đào tạo.
- **Chức vụ mẫu (5 chức vụ):** Trưởng khoa/phòng, Phó trưởng khoa/phòng, Giảng viên chính, Giảng viên, Chuyên viên (mỗi chức vụ có `AllowanceCoeff` riêng).
- **Nhân sự, phân công N–N & hợp đồng mẫu:** 15–20 nhân sự, **ít nhất 4–5 nhân sự kiêm nhiệm từ 2 phòng ban trở lên** (để demo thực tế quan hệ N–N, `MAX(AllowanceCoeff)` và kiểm thử `EXISTS` chống trùng dòng), 20–25 hợp đồng đủ trạng thái (`Active`, `Expired`, `Terminated`, sắp hết hạn trong 30 ngày, không thời hạn).
- **Tài khoản SQL Login mẫu phục vụ demo trên cả Web và SSMS:**

| SQL Login / User | Database Role | Phân công mẫu (`EmployeeDepartments`) | Kịch bản kiểm thử trọng tâm |
|---|---|---|---|
| `login_admin_01` | `role_admin` | *(không gắn hồ sơ hoặc Phòng TC-CB)* | Tạo SQL user, đổi role, xem `vw_SqlSecurityMatrix`, đọc `AuditLogs` |
| `login_hr_01` | `role_hr` | Chính: Phòng Tổ chức - Cán bộ | CRUD phòng ban, 4 giao tác (Onboard / Assign / Renew / Terminate), xem toàn trường |
| `login_mgr_cntt` | `role_dept_manager` | Chính: Khoa Công nghệ thông tin | Xem nhân sự Khoa CNTT (gồm cả người kiêm nhiệm), không trùng dòng, bị ẩn `BaseSalary` |
| `login_emp_01` | `role_employee` | Chính: Khoa CNTT • **Kiêm nhiệm: Phòng Đào tạo** | Demo N–N, `fn_CalcMonthlyTotalIncome` lấy `MAX(AllowanceCoeff)`, chỉ xem hồ sơ của mình |
| `login_emp_02` | `role_employee` | Chính: Khoa Công trình | Kiểm thử chéo Data Scope (không xem được dữ liệu của `login_emp_01`) |

---

## 9. Phân công 5 Thành viên, Cấu trúc `db/` và Checklist Tuần 7

### 9.1. Gợi ý phân công 5 gói công việc cân bằng

| Thành viên | Trọng tâm CSDL / Bảo mật SQL Server | Trọng tâm MVC EJS & Báo cáo |
|---|---|---|
| **TV1 (Nhóm trưởng)** | `01_Schema_Seed.sql` (7 bảng 3NF + N–N), `vw_SqlSecurityMatrix`, `sp_Admin_CreateSqlAccount`, `sp_Admin_ChangeUserRole` | Khung `app.js` / `layouts/app.ejs`, module `admin/`, tổng hợp Chương 1 (ERD) |
| **TV2** | `02_Security_Roles.sql` (4 `DATABASE ROLE`, `LOGIN/USER`, `GRANT/DENY`, Ownership Chaining), `sp_GetCurrentUserContext` | `sqlConnectionManager.js`, `auth/login.ejs`, Chương 2 (`2.1`, `2.2`) & kịch bản test SSMS |
| **TV3** | `vw_Employees_Scoped`, `vw_DepartmentHRStats`, `sp_ManageDepartment`, `sp_SearchEmployees`, `sp_UpdateEmployeeProfile` | Module `departments/`, `employees/`, `home.ejs`, Swimlane & Use Case Chương 1 |
| **TV4** | `vw_EmployeeAssignments_Scoped`, `vw_Contracts_Scoped`, 4 Functions (`fn_GetCallerDepartments`, `fn_CalcContractRemainingDays`, `fn_CalcMonthlyTotalIncome`, `fn_GetExpiringContracts`) | Module `contracts/` (danh sách/chi tiết), `profile/me.ejs`, Chương 3 (`3.1`, `3.3`) |
| **TV5** | `05_Triggers.sql` (4 nhóm Trigger) & 4 Transaction SP (`sp_Tx_OnboardEmployee`, `sp_Tx_AssignDepartment`, `sp_Tx_RenewContract`, `sp_Tx_TerminateEmployment`) | Module `assignments/`, luồng gia hạn/thanh lý HĐ, Chương 3 (`3.4`, `3.5`) & test Rollback/Race Condition |

### 9.2. Danh sách file SQL trong thư mục `db/` của mã nguồn

Tách rõ đúng yêu cầu sản phẩm nộp (`Code CSDL` và `Code tạo các đối tượng`):

- `db/01_Schema_Seed.sql` — Tạo CSDL, 7 bảng chuẩn 3NF, ràng buộc `CHECK`/`UNIQUE`/`FILTERED INDEX`, dữ liệu mẫu (có kiêm nhiệm N–N).
- `db/02_Security_Roles.sql` — Tạo 4 `DATABASE ROLE`, SQL Logins/Users demo, ma trận `GRANT`/`DENY`.
- `db/03_Views.sql` — 5 Views.
- `db/04_Functions.sql` — 2 Scalar Functions + 2 Inline TVFs.
- `db/05_Triggers.sql` — 4 nhóm Triggers (`AFTER` Validate, Audit tách theo 3 bảng, `INSTEAD OF DELETE`).
- `db/06_Procedures_Transactions.sql` — 6 Stored Procedures + 4 Transaction SPs.
- `db/07_Test_Scripts.sql` — Kịch bản kiểm thử phân quyền, N–N không trùng dòng, Trigger & Rollback trên SSMS.

*(Khi đóng gói nộp cuối kỳ, đổi tên theo quy chuẩn `<Mã nhóm_Mã lớp_Tên tệp>`).*

### 9.3. Checklist chốt trước buổi báo cáo đề cương (Thứ 5, tuần 7)

1. Chốt tên đề tài, `Mã nhóm` và `Mã lớp`.
2. Vẽ xong 3 biểu đồ Swimlane (`1.2.1.1`), Use Case (`1.2.1.2`), Luồng giao diện MVC (`1.2.1.3`) và ERD **7 bảng** (`1.2.1.4`).
3. Xác nhận danh sách 4 `DATABASE ROLE`, ma trận `GRANT`/`DENY` và quy tắc `EXISTS` chống trùng dòng khi nhân sự kiêm nhiệm nhiều phòng ban.
4. Thống nhất 23 đối tượng SQL Server và phân công 5 thành viên.
5. Chốt cấu trúc thư mục ExpressJS + EJS + `db/` kế thừa từ `projectQLNS`.
6. Hoàn thiện slide trình bày đề cương và khung repository Git.

---

## 10. Kết luận Định hướng

Bản định hướng này kết hợp trọn vẹn ba tiêu chí quan trọng của nhóm:

- **Tái sử dụng nhanh kiến trúc quen thuộc:** Giữ khung MVC Server-Rendered CRUD, layout, route và tên trường của `projectQLNS` (chuyển sang **ExpressJS + EJS** và tổ chức file SQL ngay trong thư mục `db/`), cắt bỏ phần thừa (`recruitments`, `attendances`, `/register` ảo).
- **Thiết kế dữ liệu sát thực tế và đúng quy mô:** **7 bảng chuẩn 3NF** (nằm đúng khung **5–7 bảng**) với bảng trung gian `EmployeeDepartments` giải quyết bài toán **1 nhân viên công tác / kiêm nhiệm nhiều phòng ban** mà không gây tham chiếu vòng.
- **Khai thác sâu Hệ quản trị CSDL SQL Server:** Đưa 100% bảo mật (`LOGIN`, `USER`, `4 Database Roles`, `GRANT/DENY`, `EXISTS` Data Scope) và **23 đối tượng thực chiến** thuộc cả 5 nhóm (`View`, `Stored Procedure`, `Function`, `Trigger`, `Transaction`) vào trực tiếp SQL Server — kiểm thử đồng nhất trên cả Web lẫn SSMS.

--tài liệu đối chiếu : https://github.com/Stung1406/projectQLNS
