# ĐỊNH HƯỚNG ĐỀ TÀI, MÔ HÌNH PHÂN QUYỀN VÀ 5 ĐỐI TƯỢNG SQL SERVER

**Học phần:** Hệ quản trị cơ sở dữ liệu  
**Bối cảnh:** Trường Đại học Thủy lợi  
**Quy mô nhóm:** 5 sinh viên / nhóm (cùng ca thực hành)  
**Mốc quan trọng:** Báo cáo đề cương vào **Thứ 5, tuần 7**  
**Trạng thái:** Bản định hướng kỹ thuật đã chuẩn hóa (tái sử dụng kiến trúc MVC CRUD từ `projectQLNS`, CSDL **7 bảng chuẩn 3NF** hỗ trợ quan hệ **N–N Nhân viên – Phòng ban**, tập trung đúng **5 đối tượng SQL Server** – mỗi loại 1 đối tượng – và phân quyền trực tiếp tại SQL Server)

---

## 1. Bối cảnh, Yêu cầu Học phần và Ánh xạ Cấu trúc Báo cáo

Theo đề cương giảng viên cung cấp (`YeuCauBaiTapLonHeQuanTriCSDL.md`), nhóm cần xây dựng một ứng dụng quản lý nhỏ (khoảng **5–7 bảng**) có trọng tâm là:

1. **Ứng dụng mô hình phân quyền (bảo mật)** trực tiếp trong Hệ quản trị CSDL SQL Server.
2. **Xây dựng và ứng dụng đủ 5 nhóm đối tượng SQL Server:** mỗi nhóm đúng **1 đối tượng trọng tâm** (`View`, `Stored Procedure`, `Function`, `Trigger`, `Transaction` → tổng cộng **5 đối tượng** sâu, gắn chặt với nghiệp vụ và phân chia đều cho 5 thành viên trong nhóm).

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
| **Chương 3 – 3.1.** Xây dựng View | 1 View trọng tâm | Mục 7.1 (`vw_EmployeeOverview_Scoped`) |
| **Chương 3 – 3.2.** Xây dựng Stored Procedure | 1 Stored Procedure trọng tâm | Mục 7.2 (`sp_SearchEmployeesByScope`) |
| **Chương 3 – 3.3.** Xây dựng Function | 1 Function trọng tâm | Mục 7.3 (`fn_CalcMonthlyTotalIncome`) |
| **Chương 3 – 3.4.** Xây dựng Trigger | 1 Trigger trọng tâm | Mục 7.4 (`trg_Contracts_ValidateAndAudit`) |
| **Chương 3 – 3.5.** Xây dựng giao tác | 1 Transaction trọng tâm | Mục 7.5 (`sp_Tx_TerminateEmployment`) |
| **Chương 3 – 3.6.** Ứng dụng đối tượng dữ liệu | Tích hợp 5 đối tượng vào phần mềm | Mục 7.6 (Ánh xạ Route/Màn hình EJS ↔ 5 đối tượng SQL Server ↔ Database Role) |

### Quy cách sản phẩm nộp cuối kỳ

- Mã nguồn chương trình ứng dụng (ExpressJS + EJS MVC tinh gọn).
- Mã nguồn CSDL và dữ liệu mẫu (toàn bộ file `.sql` trong `database/migration/` và `database/seeder/`).
- Mã nguồn tạo 5 đối tượng SQL Server và kịch bản phân quyền (toàn bộ file `.sql` trong `database/objects/` và `database/security/`).
- Báo cáo viết trong [baocao.md](file:///d:/QLHSNSDHTL/baocao.md), sau đó định dạng xuất sang bản Word (`.docx`) và PDF (`.pdf`).
- **Quy ước tên tệp nộp:** `<Mã nhóm_Mã lớp_Tên tệp>` (cần điền mã nhóm và mã lớp chính thức trước khi đóng gói nộp).

---

## 2. Tái sử dụng Kiến trúc `projectQLNS`, Phạm vi và Khung Chương 1

### 2.1. Đề tài lựa chọn và chiến lược tái sử dụng từ `projectQLNS`

**Hệ thống quản lý hồ sơ nhân sự, phân công phòng ban và hợp đồng lao động tại Trường Đại học Thủy lợi.**

Để tận dụng tối đa sự quen thuộc từ môn Công nghệ Web (`https://github.com/Stung1406/projectQLNS`), nhóm **giữ nguyên bộ khung kiến trúc MVC Server-Rendered CRUD, cách đặt tên route/view/thuộc tính quen thuộc**, nhưng **thay đổi công nghệ sang Node.js + ExpressJS + EJS + SQL Server**, **thu hẹp phạm vi nghiệp vụ** và **đặt trọng tâm vào phân quyền & 5 đối tượng SQL Server**:

| Thành phần kiến trúc | Trong `projectQLNS` (Môn Công nghệ Web) | Chuyển đổi sang Đề tài HQTCSDL |
|---|---|---|
| **Mô hình ứng dụng** | Laravel MVC + Blade Server-Rendered | **ExpressJS MVC + EJS** Server-Rendered (giữ layout chung `views/layouts/app.ejs`, header, thanh menu, nút đăng xuất) |
| **Tổ chức thư mục** | `routes/web.php`, `app/Http/Controllers/`, `resources/views/`, `public/css/`, `database/` | `routes/web.js`, `controllers/`, `repositories/` (thay Model Eloquent), `views/`, `public/css/`, **`database/`** (chứa `migration/`, `seeder/`, `security/`, `objects/`, thuần `.sql`) |
| **Module CRUD** | 5 resource: `departments`, `employees`, `contracts`, `recruitments`, `attendances` + `/register` ảo | **Giữ:** `departments`, `employees`, `contracts` • **Cắt bỏ:** `recruitments`, `attendances`, `/register` ảo • **Bổ sung gọn:** `assignments` (phân công N–N), `profile` (`/me`), `admin` (SQL Role & `AuditLogs`) |
| **Mẫu giao diện** | Mỗi module gồm `index`, `create`, `edit`, `show`, `_form` | Giữ nguyên cấu trúc 4 view + partial `_form.ejs` cho `departments`, `employees`, `contracts`, `assignments` |
| **Quy ước tên cột** | `DepartmentID`, `DepartmentName`, `Description`, `PhoneNumber`, `Email`, `Status`, `FullName`, `DateOfBirth`, `Gender`, `ContractType`, `StartDate`, `EndDate`, `BaseSalary` | Giữ tối đa các tên cột quen thuộc để chuyển đổi nhanh biểu mẫu & controller |
| **Tầng dữ liệu & Bảo mật** | Eloquent ORM + SQLite (mọi user đăng nhập đều ngang quyền) | Bỏ ORM, thay bằng **`repositories/` dùng `mssql` kết nối theo đúng SQL Login của người dùng**, kết hợp **5 đối tượng SQL Server** và **4 `DATABASE ROLE`** |

### 2.2. Phạm vi chức năng

**Trong phạm vi triển khai:**

- Quản lý danh mục đơn vị / khoa / phòng ban (`departments`: CRUD).
- Quản lý hồ sơ nhân sự (`employees`: CRUD không xóa vật lý).
- Quản lý phân công công tác & **kiêm nhiệm nhiều phòng ban (N–N)** (`assignments`: gán đơn vị chính, kiêm nhiệm, đổi đơn vị chính, kết thúc phân công).
- Quản lý hợp đồng lao động (`contracts`: tra cứu, thêm mới, cập nhật, chấm dứt hợp đồng).
- Quản trị tài khoản SQL Server (`LOGIN` / `USER`), gán/đổi `DATABASE ROLE` và theo dõi ma trận quyền từ System Catalog (`admin`).
- Xem & tra cứu nhật ký kiểm toán biến động dữ liệu (`AuditLogs`).
- Trang chủ tổng quan nhân sự & hợp đồng theo phạm vi quyền.

**Ngoài phạm vi triển khai (đã cắt gọn từ `projectQLNS`):**

- Tuyển dụng (`recruitments`).
- Chấm công (`attendances`), tính lương tháng chi tiết, thuế/bảo hiểm.
- Luồng đăng ký tài khoản ảo (`/register` không lưu DB).
- Phân quyền đa vai trò (multi-role) hoặc bảng quyền tùy biến giả lập ở tầng Web.

### 2.3. Định hướng 3 luồng nghiệp vụ chính cho Biểu đồ Swimlane (`1.2.1.1`)

1. **Luồng 1 – Tiếp nhận nhân sự, phân công phòng ban (N–N) & ký hợp đồng lao động:**
   *Actor:* `HR Manager` ↔ `ExpressJS MVC` ↔ `SQL Server (Trigger)`.  
   Tạo hồ sơ nhân sự (`Employees`) → gán đơn vị chính (`IsPrimary = 1`) và các đơn vị kiêm nhiệm (nếu có) trong `EmployeeDepartments` → tạo hợp đồng trong `Contracts` → Trigger `trg_Contracts_ValidateAndAudit` kiểm tra nhân sự hợp lệ, không trùng hợp đồng `Active`/chồng lấn thời gian và tự động ghi vết vào `AuditLogs`.
2. **Luồng 2 – Chấm dứt hợp đồng lao động & thu hồi quyền truy cập nguyên tử:**
   *Actor:* `HR Manager` ↔ `ExpressJS MVC` ↔ `SQL Server (Transaction + Trigger + Security)`.  
   Chọn nhân sự nghỉ việc → gọi Transaction `sp_Tx_TerminateEmployment` → thanh lý hợp đồng `Active` trong `Contracts` (kích hoạt Trigger Audit) → kết thúc toàn bộ phân công đang `Active` ở mọi phòng ban trong `EmployeeDepartments` → chuyển `Employees.Status = 'Terminated'` → đặt `UserAccounts.IsLocked = 1` và thực thi `DENY CONNECT TO [sql_user]` ngay trong giao tác → `COMMIT` (hoặc `ROLLBACK` toàn bộ nếu lỗi).
3. **Luồng 3 – Đăng nhập & tra cứu dữ liệu theo phân quyền SQL Server (Data Scope N–N):**
   *Actor:* Người dùng ↔ `ExpressJS MVC` ↔ `SQL Server Security Engine (View + SP + Function)`.  
   Đăng nhập bằng SQL Login → Backend mở kết nối bằng chính SQL Login đó → xác định vai trò bằng `IS_ROLEMEMBER()` & `USER_NAME()` → gọi `sp_SearchEmployeesByScope` hoặc truy vấn `vw_EmployeeOverview_Scoped` (có gọi `fn_CalcMonthlyTotalIncome`) → SQL Server lọc dòng (`ALL` / `DEPARTMENT` qua `EXISTS` trên `EmployeeDepartments` / `SELF`) không trùng lặp và che cột nhạy cảm trước khi render EJS.

### 2.4. Danh mục Use Case theo 4 Actor (`1.2.1.2`)

Bốn Actor ánh xạ 1–1 với bốn `DATABASE ROLE` trong SQL Server:

- **`Administrator` (`role_admin`):** Đăng nhập, Xem trang chủ tổng quan, Quản lý tài khoản SQL (`CREATE LOGIN/USER`, khóa/mở khóa), Gán/đổi `DATABASE ROLE`, Xem ma trận phân quyền từ `sys.database_*`, Xem nhật ký `AuditLogs`.
- **`HR Manager` (`role_hr`):** Đăng nhập, Xem trang chủ, CRUD phòng ban (`departments`), CRUD hồ sơ nhân sự (`employees` – không xóa vật lý), Phân công & quản lý kiêm nhiệm nhiều phòng ban (`assignments`), CRUD & chấm dứt hợp đồng lao động (`contracts` qua `sp_Tx_TerminateEmployment`), Tra cứu nhân sự qua `sp_SearchEmployeesByScope`, Xem hồ sơ cá nhân (`/me`).
- **`Department Manager` (`role_dept_manager`):** Đăng nhập, Xem trang chủ, Xem danh mục phòng ban/chức vụ, Tra cứu nhân sự (kể cả nhân sự kiêm nhiệm) thuộc đơn vị mình qua `vw_EmployeeOverview_Scoped` và `sp_SearchEmployeesByScope` (bị che `BaseSalary`, `CitizenID` và thu nhập định mức), Xem hồ sơ cá nhân (`/me`).
- **`Employee` (`role_employee`):** Đăng nhập, Xem hồ sơ cá nhân, đơn vị công tác/kiêm nhiệm, trạng thái hợp đồng và thu nhập định mức của chính mình qua `vw_EmployeeOverview_Scoped` và `fn_CalcMonthlyTotalIncome`.

### 2.5. Luồng giao diện MVC kế thừa `projectQLNS` (`1.2.1.3`)

Thanh điều hướng trong `views/layouts/app.ejs` kế thừa bố cục từ `layouts/app.blade.php` của `projectQLNS`, hiển thị menu theo vai trò SQL Server:

```mermaid
flowchart LR
    Login["Đăng nhập (SQL Login)"] --> Home["Trang chủ"]
    Home --> Depts["Phòng ban (CRUD: index/create/edit/show)"]
    Home --> Emps["Nhân viên (index/create/edit/show)"]
    Emps --> Assigns["Phân công & Kiêm nhiệm N-N"]
    Home --> Contracts["Hợp đồng (index/create/edit/show/terminate)"]
    Home --> Profile["Hồ sơ Cá nhân (/me)"]
    Home --> AdminSec["Quản trị SQL Role & AuditLogs"]
```

---

## 3. Thiết kế Cơ sở Dữ liệu Quan hệ – 7 Bảng chuẩn 3NF (`1.2.1.4`)

### 3.1. Nguyên tắc thiết kế và hỗ trợ quan hệ N–N Nhân viên – Phòng ban

1. **Loại bỏ bảng `Roles` / `Permissions` giả lập ở tầng Web:** Quyền và vai trò được thiết lập trực tiếp bằng `DATABASE ROLE`, `GRANT`, `DENY`, `REVOKE` của SQL Server (`sys.database_principals`, `sys.database_role_members`, `sys.database_permissions`).
2. **Hỗ trợ 1 nhân viên làm việc tại nhiều phòng ban (N–N):** Tại Trường Đại học Thủy lợi, một giảng viên/cán bộ có thể công tác chính tại 1 khoa và **kiêm nhiệm tại một hoặc nhiều khoa/phòng khác** với chức vụ khác nhau tại mỗi đơn vị. Do đó, nhóm **tách `DepartmentID` và `PositionID` ra khỏi `Employees`** và tạo bảng trung gian **`EmployeeDepartments`**.
3. **Bổ sung bảng `AuditLogs`:** Lưu vết kiểm toán tự động do Trigger `trg_Contracts_ValidateAndAudit` ghi lại. Tổng cộng CSDL có **đúng 7 bảng chuẩn 3NF** (khớp trọn vẹn giới hạn **5–7 bảng** của giảng viên).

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
| 4 | `EmployeeDepartments` | `AssignmentID`, `EmployeeID`, `DepartmentID`, `PositionID`, `IsPrimary`, `StartDate`, `EndDate`, `Status` | PK `AssignmentID`; FK `EmployeeID` → `Employees`, `DepartmentID` → `Departments`, `PositionID` → `Positions`; CHECK `Status IN ('Active', 'Ended')`; CHECK `EndDate IS NULL OR EndDate >= StartDate`; **Filtered Unique Index** trên `(EmployeeID, DepartmentID) WHERE Status = 'Active'` và trên `(EmployeeID) WHERE IsPrimary = 1 AND Status = 'Active'` | Bảng trung gian N–N lưu phân công chính và kiêm nhiệm tại nhiều phòng ban |
| 5 | `Contracts` | `ContractID`, `ContractNumber`, `EmployeeID`, `ContractType`, `SignedDate`, `StartDate`, `EndDate`, `BaseSalary`, `Status`, `Note` | PK `ContractID`; UK `ContractNumber`; FK `EmployeeID` → `Employees`; CHECK `ContractType IN ('Probation', 'FixedTerm', 'Indefinite')`; CHECK `Status IN ('Active', 'Expired', 'Terminated')`; CHECK `BaseSalary > 0`; CHECK `EndDate IS NULL OR EndDate >= StartDate` | Hợp đồng lao động và lịch sử ký kết |
| 6 | `UserAccounts` | `AccountID`, `SqlUserName`, `EmployeeID`, `IsLocked`, `CreatedAt`, `LastLoginAt` | PK `AccountID`; UK `SqlUserName` (`sysname` khớp `USER_NAME()`); Filtered UK trên `EmployeeID WHERE EmployeeID IS NOT NULL` (cho phép tài khoản kỹ thuật Admin không gắn hồ sơ nhân sự); FK `EmployeeID` → `Employees`; DEFAULT `IsLocked = 0`, `CreatedAt = SYSDATETIME()` | Ánh xạ SQL Database User với hồ sơ nhân sự |
| 7 | `AuditLogs` | `LogID`, `TableName`, `RecordID`, `ActionType`, `OldData`, `NewData`, `ExecutedBySqlUser`, `ExecutedAt` | PK `LogID` (`BIGINT IDENTITY`); CHECK `ActionType IN ('INSERT', 'UPDATE', 'DELETE')`; DEFAULT `ExecutedAt = SYSDATETIME()`; không gắn FK cứng tới `UserAccounts` để vẫn ghi log khi thao tác từ SSMS | Nhật ký kiểm toán tự động do Trigger ghi |

### 3.4. Quy tắc kiêm nhiệm trên `EmployeeDepartments`

1. Một nhân sự có thể giữ nhiều phân công `Active` tại **nhiều phòng ban khác nhau** (với `PositionID` độc lập tại từng phòng ban).
2. Tại một thời điểm, mỗi nhân sự chỉ có **tối đa 1 đơn vị công tác chính** (`IsPrimary = 1` và `Status = 'Active'`), các đơn vị còn lại là kiêm nhiệm (`IsPrimary = 0`).
3. Không được tồn tại đồng thời 2 dòng `Active` cho cùng cặp `(EmployeeID, DepartmentID)`.
4. Hai **Filtered Unique Index** trong `database/migration/04_create_employee_departments.sql` đảm bảo trực tiếp các ràng buộc trên ngay ở mức lưu trữ SQL Server.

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
   - `role_admin` – Quản trị SQL Login/User, gán Role, xem `vw_EmployeeOverview_Scoped`, `UserAccounts`, `Departments`, ma trận quyền từ `sys.database_*` và đọc `AuditLogs`.
   - `role_hr` – Vận hành CRUD nghiệp vụ (trừ xóa vật lý) trên 5 bảng nghiệp vụ (`Departments`, `Positions`, `Employees`, `EmployeeDepartments`, `Contracts`) và thực thi đầy đủ View, SP, Function, Transaction.
   - `role_dept_manager` – Chỉ được truy cập qua `vw_EmployeeOverview_Scoped` và `sp_SearchEmployeesByScope` (cùng đọc danh mục `Departments`, `Positions`); **bị `DENY` trực tiếp `Employees`, `Contracts`, `UserAccounts`, `AuditLogs`** và bị che `BaseSalary`, `CitizenID`, thu nhập định mức.
   - `role_employee` – Bị **`DENY` toàn bộ 7 bảng gốc**; chỉ `GRANT SELECT` trên `vw_EmployeeOverview_Scoped` (tự động lọc đúng 1 dòng của chính `USER_NAME()`) và `GRANT EXECUTE` trên `fn_CalcMonthlyTotalIncome`.
2. **Mỗi người dùng là một `SQL Login + Database User` thật:**
   - Tuyệt đối không dùng chung `sa`, `db_owner` hoặc 1 tài khoản dịch vụ quyền cao.
   - ExpressJS mở kết nối `mssql` bằng chính `SQL Login` của người đang đăng nhập → **kiểm thử qua Web hay mở SSMS gõ SQL trực tiếp đều chịu cùng một cơ chế kiểm soát**.
3. **Lọc phạm vi dữ liệu N–N bằng `EXISTS` (chống nhân bản dòng):**
   - Với `role_dept_manager`, `vw_EmployeeOverview_Scoped` dùng mệnh đề `EXISTS` lồng trực tiếp (không cần thêm Function phụ) để tìm những nhân sự có ít nhất 1 phân công `Active` trùng với phòng ban mà `USER_NAME()` hiện tại đang công tác `Active`:
     ```sql
     EXISTS (
         SELECT 1
         FROM dbo.EmployeeDepartments ed_emp
         INNER JOIN dbo.EmployeeDepartments ed_mgr
             ON ed_emp.DepartmentID = ed_mgr.DepartmentID
            AND ed_mgr.Status = 'Active'
         INNER JOIN dbo.UserAccounts ua_mgr
             ON ua_mgr.EmployeeID = ed_mgr.EmployeeID
            AND ua_mgr.SqlUserName = USER_NAME()
            AND ua_mgr.IsLocked = 0
         WHERE ed_emp.EmployeeID = e.EmployeeID
           AND ed_emp.Status = 'Active'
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
    CheckRole --> DCL["Kiểm tra DCL: GRANT / DENY trên Bảng gốc & 5 Đối tượng SQL Server"]
    DCL --> Scope["Lọc dòng EXISTS N-N & Che cột nhạy cảm theo USER_NAME() / IS_ROLEMEMBER()"]
    Scope --> Base["7 Bảng chuẩn 3NF + Trigger Validate & ghi AuditLogs"]
```

---

## 5. Ma trận Phân quyền Chốt (Nghiệp vụ & Đối tượng SQL Server)

### 5.1. Ma trận quyền chức năng & phạm vi dữ liệu

| Chức năng | `role_admin` | `role_hr` | `role_dept_manager` | `role_employee` |
|---|---|---|---|---|
| Quản trị SQL Login / User & Gán Role | Toàn quyền (quyền tối thiểu) | Không | Không | Không |
| Xem ma trận quyền SQL (`sys.database_*`) | Có | Không | Không | Không |
| Xem nhật ký `AuditLogs` | Toàn hệ thống (Chỉ đọc) | Không | Không | Không |
| Sửa / Xóa `AuditLogs` | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** |
| Quản lý danh mục phòng ban (`departments` CRUD) | Xem | Toàn quyền (không xóa vật lý) | Xem | Không (chỉ xem qua View) |
| Xem hồ sơ nhân sự tổng quan | Toàn trường | Toàn trường (`ALL`) | Đơn vị mình (`EXISTS`, che `CitizenID`) | Cá nhân (`SELF`) |
| Thêm mới / Cập nhật hồ sơ nhân sự | Không | Có | Không | Không |
| Xóa vật lý hồ sơ nhân sự | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** |
| Quản lý phân công / kiêm nhiệm N–N (`assignments`) | Không | Toàn quyền (thêm/sửa/kết thúc) | Không | Không |
| Xem lương cơ bản & thu nhập định mức | Không (ẩn trong View) | Toàn trường | **Cấm / Ẩn trong View** | Cá nhân (`SELF`) |
| Thêm / Cập nhật hợp đồng lao động | Không | Có (Trigger kiểm tra & ghi Audit) | Không | Không |
| Chấm dứt hợp đồng & khóa tài khoản (`sp_Tx_TerminateEmployment`) | Không | Có (qua Transaction) | Không | Không |

### 5.2. Ma trận phân quyền mức Bảng & 5 Đối tượng SQL Server (`GRANT` / `DENY`)

| Đối tượng SQL Server | Loại | `role_admin` | `role_hr` | `role_dept_manager` | `role_employee` |
|---|---|---|---|---|---|
| `Departments` | Table | `GRANT SELECT` | `GRANT SELECT, INSERT, UPDATE` (`DENY DELETE`) | `GRANT SELECT` | `DENY` |
| `Positions` | Table | `GRANT SELECT` | `GRANT SELECT, INSERT, UPDATE` (`DENY DELETE`) | `GRANT SELECT` | `DENY` |
| `Employees` | Table | `DENY` | `GRANT SELECT, INSERT, UPDATE` (`DENY DELETE`) | `DENY` | `DENY` |
| `EmployeeDepartments` | Table | `DENY` | `GRANT SELECT, INSERT, UPDATE` (`DENY DELETE`) | `DENY` | `DENY` |
| `Contracts` | Table | `DENY` | `GRANT SELECT, INSERT, UPDATE` (`DENY DELETE`) | `DENY` | `DENY` |
| `UserAccounts` | Table | `GRANT SELECT, INSERT, UPDATE` | `DENY` | `DENY` | `DENY` |
| `AuditLogs` | Table | `GRANT SELECT` (`DENY INSERT, UPDATE, DELETE`) | `DENY` | `DENY` | `DENY` |
| `vw_EmployeeOverview_Scoped` | **View** | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` |
| `sp_SearchEmployeesByScope` | **SP** | `DENY` | `GRANT EXECUTE` | `GRANT EXECUTE` | `DENY` |
| `fn_CalcMonthlyTotalIncome` | **Function** | `DENY` | `GRANT EXECUTE` | `DENY` | `GRANT EXECUTE` |
| `sp_Tx_TerminateEmployment` | **Transaction** | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |

> *Ghi chú bảo mật:*
> - `trg_Contracts_ValidateAndAudit` tự động kích hoạt mỗi khi `role_hr` thực hiện `INSERT/UPDATE` trên `Contracts` (kể cả khi được gọi từ `sp_Tx_TerminateEmployment`). Vì Trigger chạy dưới cơ chế **Ownership Chaining** của schema `dbo`, `role_hr` vẫn ghi được log vào `AuditLogs` thông qua Trigger dù bị `DENY` truy cập trực tiếp bảng `AuditLogs`.
> - `role_admin` được cấp quyền tối thiểu (`ALTER ANY LOGIN` ở server-level, `ALTER ANY USER` / `ALTER ANY ROLE` ở database-level cho tài khoản quản trị chuyên biệt), **không** cấp `sa` hay `sysadmin`.
> - `sp_Tx_TerminateEmployment` thực thi `DENY CONNECT TO [sql_user]` khi thanh lý nhân sự: trong script `01_roles_logins_permissions.sql`, cấu hình quyền thực thi tối thiểu (ví dụ `EXECUTE AS` user có quyền `ALTER ANY USER` / `DENY CONNECT` hoặc certificate signing cho SP) để `role_hr` chỉ thu hồi được quyền `CONNECT` thông qua đúng giao tác này mà không có quyền tự do quản trị user khác.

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

### 6.2. Cấu trúc thư mục mã nguồn (kế thừa `projectQLNS`, chuẩn hóa `database/` thuần `.sql` & `baocao.md`)

```text
QLHSNSDHTL/
├── baocao.md                                 # File soạn thảo báo cáo nộp cô (xuất Word/PDF)
├── DinhHuong.md                              # Tài liệu định hướng kỹ thuật
├── app.js                                    # Khởi tạo ExpressJS, EJS, session, static, route
├── package.json
├── routes/
│   └── web.js                                # Tương đương routes/web.php (RESTful CRUD routes)
├── controllers/                              # Điều phối HTTP & render EJS (không chứa SQL thô)
│   ├── AuthController.js
│   ├── DashboardController.js
│   ├── DepartmentController.js               # CRUD departments (kế thừa projectQLNS)
│   ├── EmployeeController.js                 # CRUD employees (kế thừa projectQLNS)
│   ├── AssignmentController.js               # Phân công & kiêm nhiệm N-N
│   ├── ContractController.js                 # Hợp đồng & chấm dứt (gọi Transaction)
│   ├── ProfileController.js                  # Hồ sơ cá nhân (/me)
│   └── AdminSecurityController.js            # Quản trị SQL Login/Role & AuditLogs
├── repositories/                             # Thay Eloquent Model: truy vấn tham số hóa qua mssql
│   ├── sqlConnectionManager.js               # Quản lý Pool theo SQL Login của từng session
│   ├── departmentRepository.js
│   ├── employeeRepository.js
│   ├── assignmentRepository.js
│   ├── contractRepository.js
│   └── adminSecurityRepository.js
├── middlewares/
│   └── authSqlSession.js                     # Kiểm tra phiên & gán ngữ cảnh user vào res.locals
├── views/                                    # Tương đương resources/views/*.blade.php
│   ├── layouts/
│   │   └── app.ejs                           # Header, nav theo role, tên user, nút Đăng xuất
│   ├── home.ejs                              # Trang chủ
│   ├── auth/
│   │   └── login.ejs
│   ├── departments/                          # index, create, edit, show, _form.ejs
│   ├── employees/                            # index, create, edit, show, _form.ejs
│   ├── assignments/                          # index, create, edit, _form.ejs
│   ├── contracts/                            # index, create, edit, show, terminate, _form.ejs
│   ├── profile/
│   │   └── me.ejs
│   └── admin/                                # security.ejs, create_user.ejs, audit_logs.ejs
├── public/
│   └── css/
│       └── app.css
└── database/                                 # Toàn bộ file truy vấn thuần .sql
    ├── migration/                            # Tạo CSDL, 7 bảng chuẩn 3NF & ràng buộc (.sql)
    │   ├── 00_create_database.sql
    │   ├── 01_create_departments.sql
    │   ├── 02_create_positions.sql
    │   ├── 03_create_employees.sql
    │   ├── 04_create_employee_departments.sql # Kèm 2 Filtered Unique Index kiêm nhiệm
    │   ├── 05_create_contracts.sql
    │   ├── 06_create_user_accounts.sql
    │   └── 07_create_audit_logs.sql
    ├── seeder/                               # Thêm dữ liệu mẫu vào các bảng (.sql)
    │   ├── 01_seed_departments_positions.sql
    │   ├── 02_seed_employees_assignments.sql # Có nhân sự kiêm nhiệm nhiều phòng ban
    │   └── 03_seed_contracts_accounts.sql
    ├── security/                             # Thiết lập 4 Database Roles, Logins/Users, GRANT/DENY
    │   └── 01_roles_logins_permissions.sql
    ├── objects/                              # Đúng 5 đối tượng SQL Server (mỗi loại 1 file .sql)
    │   ├── 01_view_employee_overview.sql
    │   ├── 02_procedure_search_employees.sql
    │   ├── 03_function_calc_total_income.sql
    │   ├── 04_trigger_contracts_validate_audit.sql
    │   └── 05_transaction_terminate_employment.sql
    └── test_scripts.sql                      # Kịch bản kiểm thử phân quyền & 5 đối tượng trên SSMS
```

### 6.3. Nguyên tắc kỹ thuật bắt buộc

1. **Không sử dụng `sa` hoặc `db_owner`** trong cấu hình kết nối của ứng dụng Web.
2. **Phiên kết nối theo đúng danh tính người dùng:** Đóng Connection Pool khi đăng xuất hoặc hết phiên; không lưu mật khẩu dạng văn bản thuần ra đĩa.
3. **Truy vấn tham số hóa hoàn toàn** bằng `request.input(...)` của `mssql`; với Dynamic SQL quản trị (`CREATE LOGIN`, `CREATE USER`, `ALTER ROLE`, `DENY CONNECT`), bắt buộc bọc tên định danh bằng `QUOTENAME(...)`.
4. **Không xóa vật lý dữ liệu nghiệp vụ** (`DENY DELETE` trên cả 5 bảng nghiệp vụ và `AuditLogs`).
5. **Bắt mã lỗi SQL Server** (`CHECK`, `UNIQUE`, `Filtered Index`, `Trigger THROW`, lỗi quyền `229`) và hiển thị thông báo rõ ràng trên giao diện EJS.

---

## 7. Đặc tả Đúng 5 Đối tượng SQL Server Trọng tâm & Cách ứng dụng (`3.1` → `3.6`)

Mỗi nhóm yêu cầu trong Chương 3 có **đúng 1 đối tượng** được thiết kế đủ sâu, bám chặt quan hệ N–N (`EmployeeDepartments`) và mô hình bảo mật SQL Server.

### 7.1. View (`3.1`): `vw_EmployeeOverview_Scoped`

- **File:** `database/objects/01_view_employee_overview.sql`
- **Các bảng liên kết:** `Employees`, `EmployeeDepartments` (lấy phân công chính `IsPrimary = 1, Status = 'Active'` và đếm `ActiveDeptCount` qua subquery), `Departments`, `Positions`, `Contracts` (`Status = 'Active'`), `UserAccounts`.
- **Logic bảo mật & nghiệp vụ:**
  - **Lọc dòng (Data Scope)** theo `IS_ROLEMEMBER()` và `USER_NAME()`:
    - `role_admin` / `role_hr`: xem toàn trường (`ALL`).
    - `role_dept_manager`: chỉ xem nhân sự thỏa `EXISTS` có phân công `Active` thuộc cùng phòng ban đang quản lý (không bị nhân bản dòng khi nhân sự kiêm nhiệm).
    - `role_employee`: chỉ xem đúng bản ghi gắn với `USER_NAME()` (`SELF`).
  - **Che cột nhạy cảm (Column-Level Masking):** Dùng `CASE` trả về `NULL` cho `CitizenID`, `BaseSalary` và `EstimatedTotalIncome` đối với `role_dept_manager` (và ẩn `BaseSalary`, `EstimatedTotalIncome` đối với `role_admin`).
  - **Tích hợp Function:** Gọi trực tiếp `dbo.fn_CalcMonthlyTotalIncome(e.EmployeeID)` đối với các vai trò được phép xem thu nhập (`role_hr` và chính chủ `role_employee`).

### 7.2. Stored Procedure (`3.2`): `sp_SearchEmployeesByScope`

- **File:** `database/objects/02_procedure_search_employees.sql`
- **Tham số đầu vào:** `@Keyword NVARCHAR(100) = NULL`, `@DepartmentID INT = NULL`, `@PositionID INT = NULL`, `@Status VARCHAR(20) = NULL`.
- **Logic xử lý:**
  - Truy vấn trên nền `vw_EmployeeOverview_Scoped` nên **tự động thừa hưởng toàn bộ quy tắc Data Scope & che cột nhạy cảm** của SQL Role đang gọi.
  - Khi người dùng lọc theo `@DepartmentID` hoặc `@PositionID`, sử dụng mệnh đề `EXISTS` trên `dbo.EmployeeDepartments` để tìm được **cả nhân sự công tác chính lẫn nhân sự đang kiêm nhiệm** tại phòng ban/chức vụ đó mà không trùng lặp bản ghi.

### 7.3. Function (`3.3`): `fn_CalcMonthlyTotalIncome`

- **File:** `database/objects/03_function_calc_total_income.sql`
- **Loại:** Scalar Function (`RETURNS DECIMAL(18,2)`).
- **Tham số đầu vào:** `@EmployeeID INT`.
- **Logic xử lý:**
  - Lấy `BaseSalary` của hợp đồng đang `Active` trong `Contracts`.
  - Lấy **hệ số phụ cấp chức vụ cao nhất (`MAX(AllowanceCoeff)`)** trong tất cả phân công `Active` của nhân sự tại `EmployeeDepartments` nối `Positions` (phản ánh đúng thực tế kiêm nhiệm nhiều phòng ban/chức vụ).
  - Công thức trả về: `BaseSalary * (1 + ISNULL(MaxAllowanceCoeff, 0))`; trả về `0` hoặc `NULL` nếu nhân sự chưa có hợp đồng `Active`.

### 7.4. Trigger (`3.4`): `trg_Contracts_ValidateAndAudit`

- **File:** `database/objects/04_trigger_contracts_validate_audit.sql`
- **Bảng & Sự kiện:** `AFTER INSERT, UPDATE` trên `Contracts`.
- **Logic xử lý (xử lý tập nhiều dòng trên bảng ảo `inserted` / `deleted`):**
  1. **Kiểm tra ràng buộc nghiệp vụ:**
     - Chặn thêm/sửa hợp đồng `Active` cho nhân sự có `Employees.Status = 'Terminated'`.
     - Chặn một nhân sự có đồng thời từ **2 hợp đồng `Active` trở lên** hoặc khoảng thời gian hiệu lực `[StartDate, EndDate]` bị chồng lấn giữa các hợp đồng `Active`.
     - Khi vi phạm → phát sinh lỗi nghiệp vụ bằng `THROW` để SQL Server hủy bỏ toàn bộ thao tác (`ROLLBACK`).
  2. **Ghi nhật ký kiểm toán tự động (Audit Log):**
     - Tự động chèn bản ghi vào `AuditLogs` với `TableName = 'Contracts'`, `ActionType` (`'INSERT'` hoặc `'UPDATE'`), `OldData` / `NewData` (định dạng JSON gọn bằng `FOR JSON PATH, WITHOUT_ARRAY_WRAPPER` hoặc chuỗi khóa–giá trị), `ExecutedBySqlUser = ORIGINAL_LOGIN()` (hoặc `USER_NAME()`) và `ExecutedAt = SYSDATETIME()`.

### 7.5. Transaction (`3.5`): `sp_Tx_TerminateEmployment`

- **File:** `database/objects/05_transaction_terminate_employment.sql`
- **Tham số đầu vào:** `@EmployeeID INT`, `@TerminateDate DATE`, `@Reason NVARCHAR(255) = NULL`.
- **Các bảng tác động:** `Contracts`, `EmployeeDepartments`, `Employees`, `UserAccounts`, `AuditLogs` (qua Trigger) + **quyền `CONNECT` trong SQL Server**.
- **Khuôn mẫu chuẩn:** `SET XACT_ABORT ON; BEGIN TRY BEGIN TRANSACTION ... COMMIT TRANSACTION; END TRY BEGIN CATCH IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION; THROW; END CATCH`.
- **4 bước nguyên tử trong cùng 1 giao tác:**
  1. Kiểm tra nhân sự tồn tại và chưa ở trạng thái `'Terminated'` (dùng gợi ý khóa `WITH (UPDLOCK, HOLDLOCK)` chống 2 HR thao tác đồng thời).
  2. Chuyển toàn bộ hợp đồng `Active` của nhân sự trong `Contracts` sang `'Terminated'` (ghi chú lý do; **tự động kích hoạt `trg_Contracts_ValidateAndAudit`** để lưu vết vào `AuditLogs`).
  3. Kết thúc **toàn bộ phân công đang `Active` ở tất cả các phòng ban** trong `EmployeeDepartments` (`Status = 'Ended'`, `EndDate = @TerminateDate`) và cập nhật `Employees.Status = 'Terminated'`.
  4. Nếu nhân sự có tài khoản trong `UserAccounts`: đặt `IsLocked = 1` và thực thi Dynamic SQL **`DENY CONNECT TO [sql_user]`** (bọc bằng `QUOTENAME`) ngay bên trong Transaction để thu hồi tức thì quyền kết nối CSDL. Nếu bất kỳ bước nào lỗi → `ROLLBACK` đồng bộ cả dữ liệu lẫn quyền `CONNECT`.

### 7.6. Ánh xạ MVC Route / Màn hình EJS ↔ 5 Đối tượng SQL Server (`3.6`)

| Route / Màn hình EJS | Controller & Chức năng | Đối tượng SQL Server / Quyền bảng sử dụng | Database Role được phép |
|---|---|---|---|
| `GET/POST /login`, `POST /logout` | `AuthController` – Xác thực bằng SQL Login | Kết nối `mssql` bằng chính SQL Login + kiểm tra `USER_NAME()`, `IS_ROLEMEMBER()` | Cả 4 Role |
| `GET /` (`home.ejs`) | `DashboardController` – Trang chủ tổng quan | `vw_EmployeeOverview_Scoped` (tổng hợp quân số theo phạm vi quyền) | Cả 4 Role |
| `/departments` (`index/create/edit/show`) | `DepartmentController` – CRUD phòng ban | `Departments` (`SELECT`/`INSERT`/`UPDATE` tham số hóa; `DENY DELETE`) | `role_hr` (CRUD), `role_admin`/`role_dept_manager` (xem) |
| `/employees` (`index/create/edit/show`) | `EmployeeController` – Danh sách, tìm kiếm, thêm/sửa | **`sp_SearchEmployeesByScope`**, **`vw_EmployeeOverview_Scoped`**, `Employees` (ghi bởi `role_hr`) | `role_hr` (CRUD), `role_dept_manager` (xem & tìm đơn vị mình) |
| `/assignments` (`index/create/edit`) | `AssignmentController` – Phân công & kiêm nhiệm N–N | `EmployeeDepartments` (`SELECT`/`INSERT`/`UPDATE`, bảo vệ bởi 2 Filtered Unique Index) | `role_hr` |
| `/contracts` (`index/create/edit/show`) | `ContractController` – CRUD hợp đồng | `Contracts` (ghi bởi `role_hr` → kích hoạt **`trg_Contracts_ValidateAndAudit`**), **`vw_EmployeeOverview_Scoped`** (xem tổng quan) | `role_hr` |
| `POST /contracts/:employeeId/terminate` | `ContractController` – Chấm dứt làm việc & khóa quyền | **`sp_Tx_TerminateEmployment`** (kéo theo **`trg_Contracts_ValidateAndAudit`**) | `role_hr` |
| `GET /me` (`profile/me.ejs`) | `ProfileController` – Hồ sơ, kiêm nhiệm & thu nhập cá nhân | **`vw_EmployeeOverview_Scoped`**, **`fn_CalcMonthlyTotalIncome(@EmployeeID)`** | `role_employee` (và `role_hr`) |
| `/admin/security`, `/admin/users`, `/admin/audit-logs` | `AdminSecurityController` – Quản trị SQL Role & Audit | Truy vấn System Catalog (`sys.database_*`), `CREATE LOGIN/USER`, `ALTER ROLE`, `SELECT AuditLogs`, `SELECT UserAccounts` | `role_admin` |

---

## 8. Phạm vi Dữ liệu Mô phỏng và Tài khoản Demo

Hệ thống mô phỏng dữ liệu một số đơn vị thuộc Trường Đại học Thủy lợi (dữ liệu giả lập phục vụ học tập):

- **Đơn vị mẫu (5 đơn vị):** Khoa Công nghệ thông tin, Khoa Công trình, Khoa Kinh tế và Quản lý, Phòng Tổ chức - Cán bộ, Phòng Đào tạo.
- **Chức vụ mẫu (5 chức vụ):** Trưởng khoa/phòng, Phó trưởng khoa/phòng, Giảng viên chính, Giảng viên, Chuyên viên (mỗi chức vụ có `AllowanceCoeff` riêng).
- **Nhân sự, phân công N–N & hợp đồng mẫu:** 15–20 nhân sự, **ít nhất 4–5 nhân sự kiêm nhiệm từ 2 phòng ban trở lên** (demo thực tế quan hệ N–N, `MAX(AllowanceCoeff)` và kiểm thử `EXISTS` chống trùng dòng), 20–25 hợp đồng đủ trạng thái (`Active`, `Expired`, `Terminated`).
- **Tài khoản SQL Login mẫu phục vụ demo trên cả Web và SSMS:**

| SQL Login / User | Database Role | Phân công mẫu (`EmployeeDepartments`) | Kịch bản kiểm thử trọng tâm |
|---|---|---|---|
| `login_admin_01` | `role_admin` | *(không gắn hồ sơ hoặc Phòng TC-CB)* | Tạo SQL user, đổi role, xem `sys.database_*`, đọc `AuditLogs` (bị chặn sửa/xóa) |
| `login_hr_01` | `role_hr` | Chính: Phòng Tổ chức - Cán bộ | CRUD phòng ban/nhân sự/kiêm nhiệm/HĐ, kích hoạt Trigger Audit & gọi `sp_Tx_TerminateEmployment` |
| `login_mgr_cntt` | `role_dept_manager` | Chính: Khoa Công nghệ thông tin | Xem nhân sự Khoa CNTT (gồm cả người kiêm nhiệm) qua `vw_EmployeeOverview_Scoped`, không trùng dòng, bị ẩn `BaseSalary` & `CitizenID` |
| `login_emp_01` | `role_employee` | Chính: Khoa CNTT • **Kiêm nhiệm: Phòng Đào tạo** | Demo N–N, `fn_CalcMonthlyTotalIncome` lấy `MAX(AllowanceCoeff)`, chỉ xem đúng dòng của mình |
| `login_emp_02` | `role_employee` | Chính: Khoa Công trình | Kiểm thử chéo Data Scope (bị `DENY` bảng gốc và không xem được dữ liệu của `login_emp_01`) |

---

## 9. Phân công 5 Thành viên, Cấu trúc `database/` và Checklist Tuần 7

### 9.1. Gợi ý phân công 5 gói công việc cân bằng (mỗi SV làm chủ đúng 1 đối tượng)

| Thành viên | Đối tượng SQL Server phụ trách chính | Phần CSDL / Bảo mật, MVC EJS & Báo cáo |
|---|---|---|
| **TV1 (Nhóm trưởng)** | **View:** `vw_EmployeeOverview_Scoped` | `database/migration/` (7 bảng 3NF), khung `app.js` / `layouts/app.ejs`, `home.ejs`, mục `3.1` & ERD Chương 1 trong `baocao.md` |
| **TV2** | **Stored Procedure:** `sp_SearchEmployeesByScope` | `database/security/` (4 `DATABASE ROLE`, `LOGIN/USER`, `GRANT/DENY`), `sqlConnectionManager.js`, `auth/login.ejs`, `admin/`, Chương 2 & mục `3.2` |
| **TV3** | **Function:** `fn_CalcMonthlyTotalIncome` | `database/seeder/` (dữ liệu mẫu có kiêm nhiệm N–N), module `departments/`, `employees/`, `profile/me.ejs`, Swimlane/Use Case Chương 1 & mục `3.3` |
| **TV4** | **Trigger:** `trg_Contracts_ValidateAndAudit` | Module `contracts/` (CRUD), kịch bản test Validate & Audit Log trên SSMS, mục `3.4` & phần tích hợp `3.6` |
| **TV5** | **Transaction:** `sp_Tx_TerminateEmployment` | Module `assignments/` (kiêm nhiệm N–N) & luồng `terminate`, `database/test_scripts.sql` (test Rollback & `DENY CONNECT`), mục `3.5` |

### 9.2. Danh sách file `.sql` dự kiến trong thư mục `database/`

Toàn bộ file truy vấn CSDL đều viết thuần `.sql`, chia tách rõ giữa tạo cấu trúc (`migration/`), thêm dữ liệu (`seeder/`), phân quyền (`security/`) và 5 đối tượng (`objects/`):

- `database/migration/`: `00_create_database.sql` → `07_create_audit_logs.sql`
- `database/seeder/`: `01_seed_departments_positions.sql`, `02_seed_employees_assignments.sql`, `03_seed_contracts_accounts.sql`
- `database/security/`: `01_roles_logins_permissions.sql`
- `database/objects/`: `01_view_employee_overview.sql`, `02_procedure_search_employees.sql`, `03_function_calc_total_income.sql`, `04_trigger_contracts_validate_audit.sql`, `05_transaction_terminate_employment.sql`
- `database/test_scripts.sql`

*(Khi đóng gói nộp cuối kỳ, đổi tên theo quy chuẩn `<Mã nhóm_Mã lớp_Tên tệp>`).*

### 9.3. Checklist chốt trước buổi báo cáo đề cương (Thứ 5, tuần 7)

1. Chốt tên đề tài, `Mã nhóm` và `Mã lớp`.
2. Phác thảo nội dung đề cương vào [baocao.md](file:///d:/QLHSNSDHTL/baocao.md): 3 biểu đồ Swimlane (`1.2.1.1`), Use Case (`1.2.1.2`), Luồng giao diện MVC (`1.2.1.3`) và ERD **7 bảng** (`1.2.1.4`).
3. Xác nhận danh sách 4 `DATABASE ROLE`, ma trận `GRANT`/`DENY` và quy tắc `EXISTS` chống trùng dòng khi nhân sự kiêm nhiệm nhiều phòng ban.
4. Xác nhận đúng **5 đối tượng SQL Server** (mỗi loại 1 đối tượng) và phân công 5 thành viên (mỗi người 1 đối tượng chính).
5. Chốt cấu trúc thư mục ExpressJS + EJS + `database/{migration,seeder,security,objects}` thuần `.sql`.
6. Hoàn thiện slide trình bày đề cương và khung repository Git.

---

## 10. Kết luận Định hướng

Bản định hướng này tập trung tối đa vào đúng yêu cầu của giảng viên và thế mạnh của nhóm:

- **Tái sử dụng nhanh kiến trúc quen thuộc:** Giữ khung MVC Server-Rendered CRUD, layout, route và tên trường của `projectQLNS` (chuyển sang **ExpressJS + EJS**), tổ chức thư mục **`database/`** với `migration/` và `seeder/` thuần `.sql`, kèm file [baocao.md](file:///d:/QLHSNSDHTL/baocao.md) để tổng hợp báo cáo nộp cô.
- **Thiết kế dữ liệu sát thực tế và đúng quy mô:** **7 bảng chuẩn 3NF** (nằm gọn trong khung **5–7 bảng**) với bảng trung gian `EmployeeDepartments` giải quyết bài toán **1 nhân viên công tác / kiêm nhiệm nhiều phòng ban** mà không gây tham chiếu vòng.
- **Khai thác sâu phân quyền & đúng 5 đối tượng SQL Server:** Đưa `LOGIN`, `USER`, `4 Database Roles`, `GRANT/DENY`, `EXISTS` Data Scope vào trực tiếp SQL Server cùng đúng **5 đối tượng trọng tâm** (`vw_EmployeeOverview_Scoped`, `sp_SearchEmployeesByScope`, `fn_CalcMonthlyTotalIncome`, `trg_Contracts_ValidateAndAudit`, `sp_Tx_TerminateEmployment`) — kiểm thử đồng nhất trên cả Web lẫn SSMS.

--tài liệu đối chiếu : https://github.com/Stung1406/projectQLNS
