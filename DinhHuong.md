# ĐỊNH HƯỚNG ĐỀ TÀI, MÔ HÌNH PHÂN QUYỀN VÀ ĐỐI TƯỢNG SQL SERVER

**Học phần:** Hệ quản trị cơ sở dữ liệu  
**Bối cảnh:** Trường Đại học Thủy lợi  
**Quy mô nhóm:** 5 sinh viên / nhóm (cùng ca thực hành)  
**Mốc quan trọng:** Báo cáo đề cương vào **Thứ 5, tuần 7**  
**Trạng thái:** Bản định hướng kỹ thuật đã chuẩn hóa bám sát yêu cầu học phần (trọng tâm khai thác sâu SQL Server)

---

## 1. Bối cảnh, Yêu cầu Học phần và Ánh xạ Cấu trúc Báo cáo

Theo đề cương giảng viên cung cấp (`YeuCauBaiTapLonHeQuanTriCSDL.md`), nhóm cần xây dựng một ứng dụng quản lý nhỏ (khoảng **5–7 bảng**) có trọng tâm là:

1. **Ứng dụng mô hình phân quyền (bảo mật)** trực tiếp trong Hệ quản trị CSDL SQL Server.
2. **Xây dựng và ứng dụng đủ 5 nhóm đối tượng SQL Server:** View, Stored Procedure, Function, Trigger và Transaction (mỗi nhóm tối thiểu 5 đối tượng khác nhau tính trên tổng bài hoặc tối thiểu theo chuẩn đề cương nhóm thống nhất — tài liệu này thiết kế **19 đối tượng thực chiến** phủ đều 5 nhóm, đủ sâu và cân đối cho 5 thành viên).

Lưu ý thêm từ đề bài: có thể kế thừa ý tưởng nghiệp vụ từ môn Công nghệ Web nhưng **phải đặt trọng tâm kỹ thuật vào SQL Server**, không biến đề tài thành bài tập CRUD Web thuần túy.

### Bảng ánh xạ Yêu cầu Đề cương → Định hướng Kỹ thuật

| Mục trong Báo cáo (`YeuCauBaiTapLonHeQuanTriCSDL.md`) | Yêu cầu cần thể hiện | Nội dung kỹ thuật chốt trong tài liệu này |
|---|---|---|
| **Chương 1 – 1.1.** Mô tả chung bài toán | Giới thiệu bài toán, phạm vi chức năng | Mục 2.1, 2.2 (Hồ sơ nhân sự & Hợp đồng lao động ĐH Thủy lợi, gọn 6 màn hình) |
| **Chương 1 – 1.2.1.1.** Biểu đồ Swimlane / Hoạt động | Mô tả các luồng nghiệp vụ chính | Mục 2.3 (3 luồng nghiệp vụ Swimlane cốt lõi) |
| **Chương 1 – 1.2.1.2.** Biểu đồ Use Case | Mô tả chức năng hệ thống | Mục 2.4 (4 Actor gắn trực tiếp với 4 SQL Database Roles) |
| **Chương 1 – 1.2.1.3.** Biểu đồ luồng giao diện | Luồng di chuyển màn hình ứng dụng | Mục 2.5 (Sơ đồ 6 màn hình tối giản) |
| **Chương 1 – 1.2.1.4.** Thiết kế CSDL quan hệ | ERD + Mô tả thuộc tính CSDL | Mục 3 (6 bảng chuẩn 3NF + ERD + Ràng buộc toàn vẹn) |
| **Chương 2 – 2.1.** Tổng quan mô hình phân quyền | Lý thuyết các mô hình bảo mật HQTCSDL | Mục 4.1 (Đối sánh DAC, MAC/RLS, RBAC & phân cấp bảo mật SQL Server) |
| **Chương 2 – 2.2.** Thiết kế phân quyền hệ thống | Áp dụng mô hình bảo mật cụ thể | Mục 4.2 & Mục 5 (4 `DATABASE ROLE`, `LOGIN/USER` thật, `GRANT/DENY`, lọc dòng/che cột trong SQL Server) |
| **Chương 3 – 3.1.** Xây dựng View | Thiết kế và kiểm thử View | Mục 7.1 (4 View: Scope dữ liệu, che lương, thống kê, System Catalog) |
| **Chương 3 – 3.2.** Xây dựng Stored Procedure | Thiết kế và kiểm thử Procedure | Mục 7.2 (5 Stored Procedure: ngữ cảnh phiên, tra cứu, cập nhật, quản trị SQL Login/Role) |
| **Chương 3 – 3.3.** Xây dựng Function | Thiết kế và kiểm thử Function | Mục 7.3 (4 Function: 3 Scalar + 1 Inline Table-Valued Function) |
| **Chương 3 – 3.4.** Xây dựng Trigger | Thiết kế và kiểm thử Trigger | Mục 7.4 (3 nhóm Trigger bao quát cả `AFTER` và `INSTEAD OF`) |
| **Chương 3 – 3.5.** Xây dựng giao tác | Thiết kế và kiểm thử Transaction | Mục 7.5 (3 Giao tác đa bảng với `SET XACT_ABORT ON`, `TRY...CATCH`, khóa đồng thời, `DENY CONNECT`) |
| **Chương 3 – 3.6.** Ứng dụng đối tượng dữ liệu | Tích hợp đối tượng vào phần mềm | Mục 7.6 (Ánh xạ 6 màn hình Web ↔ Đối tượng SQL Server ↔ Database Role) |

### Quy cách sản phẩm nộp cuối kỳ

- Mã nguồn chương trình ứng dụng (Web app tinh gọn).
- Mã nguồn CSDL (`CREATE DATABASE`, `TABLE`, ràng buộc, dữ liệu mẫu).
- Mã nguồn tạo các đối tượng SQL Server và kịch bản phân quyền (tách file rõ ràng, xem Mục 9.2).
- Báo cáo bản Word (`.docx`) và PDF (`.pdf`).
- **Quy ước tên tệp nộp:** `<Mã nhóm_Mã lớp_Tên tệp>` (cần điền mã nhóm và mã lớp chính thức trước khi đóng gói nộp).

---

## 2. Định hướng Đề tài, Phạm vi Phần mềm nhỏ và Khung Chương 1

### 2.1. Đề tài lựa chọn

**Hệ thống quản lý hồ sơ nhân sự và hợp đồng lao động tại Trường Đại học Thủy lợi.**

Lý do lựa chọn:

1. Phạm vi nghiệp vụ vừa sức với nhóm 5 sinh viên, dễ tinh gọn trong **6 bảng chuẩn 3NF** và **6 màn hình Web**.
2. Thực thể rõ ràng: đơn vị, chức vụ, nhân sự, hợp đồng, tài khoản SQL ánh xạ nhân sự và nhật ký kiểm toán.
3. Có 4 nhóm người dùng với ranh giới trách nhiệm và phạm vi dữ liệu khác biệt rõ rệt, cực kỳ phù hợp để thiết lập **SQL Server Database Roles** và lọc phạm vi dữ liệu (Data Scope).
4. Các nghiệp vụ tiếp nhận, gia hạn, thanh lý hợp đồng, khóa quyền kết nối và ghi nhật ký thay đổi là ngữ cảnh tự nhiên để khai thác sâu cả 5 nhóm đối tượng SQL Server.

### 2.2. Phạm vi chức năng

**Trong phạm vi triển khai:**

- Quản lý danh mục đơn vị / khoa / phòng ban (`Departments`).
- Quản lý danh mục chức vụ và hệ số phụ cấp (`Positions`).
- Quản lý hồ sơ nhân sự (`Employees`).
- Quản lý hợp đồng lao động và lịch sử ký kết (`Contracts`).
- Quản trị tài khoản SQL Server (`LOGIN` / `USER`), gán/đổi `DATABASE ROLE` và theo dõi ma trận quyền từ System Catalog.
- Tra cứu, thống kê nhân sự & hợp đồng theo đúng phạm vi quyền (Data Scope).
- Ghi nhận và tra cứu nhật ký kiểm toán biến động dữ liệu (`AuditLogs`).

**Ngoài phạm vi triển khai (chủ động loại bỏ để giữ bài nhỏ, sâu SQL Server):**

- Chấm công, tính lương tháng chi tiết, thuế/bảo hiểm xã hội.
- Tuyển dụng, đào tạo, đánh giá KPI và quy trình điều chuyển phức tạp.
- Phân quyền nhiều vai trò đồng thời (multi-role) hoặc phân quyền động qua bảng tùy biến ở tầng Web.

### 2.3. Định hướng 3 luồng nghiệp vụ chính cho Biểu đồ Swimlane (`1.2.1.1`)

1. **Luồng 1 – Tiếp nhận nhân sự mới & ký hợp đồng đầu tiên:**
   *Actor tham gia:* `HR Manager` ↔ `ExpressJS` ↔ `SQL Server (Transaction + Trigger)`.  
   Tiếp nhận hồ sơ → gọi `sp_Tx_OnboardEmployee` → thêm `Employees` → thêm `Contracts` đầu tiên → Trigger `trg_Contracts_ValidateRules` kiểm tra tính hợp lệ → Trigger Audit ghi vết vào `AuditLogs` → `COMMIT` (hoặc `ROLLBACK` toàn bộ nếu lỗi).
2. **Luồng 2 – Gia hạn hoặc chấm dứt hợp đồng lao động & cập nhật quyền truy cập:**
   *Actor tham gia:* `HR Manager` ↔ `ExpressJS` ↔ `SQL Server (Transaction + Security)`.  
   - Nhánh gia hạn: gọi `sp_Tx_RenewContract` (dùng khóa `UPDLOCK, HOLDLOCK`) đóng hợp đồng `Active` cũ sang `Expired`, tạo hợp đồng mới `Active`, cập nhật chức vụ/đơn vị nếu có.  
   - Nhánh nghỉ việc: gọi `sp_Tx_TerminateEmployment` thanh lý hợp đồng, chuyển nhân sự sang `Terminated`, khóa `UserAccounts.IsLocked = 1` và thực thi `DENY CONNECT TO [sql_user]` ngay trong giao tác.
3. **Luồng 3 – Đăng nhập & tra cứu dữ liệu theo phân quyền SQL Server:**
   *Actor tham gia:* Người dùng ↔ `ExpressJS` ↔ `SQL Server Security Engine`.  
   Nhập tài khoản SQL Login → Backend mở kết nối bằng chính SQL Login đó → gọi `sp_GetCurrentUserContext` để xác định `IS_ROLEMEMBER`, `EmployeeID`, `DepartmentID` → truy vấn `vw_Employees_Scoped` / `vw_Contracts_Scoped` → SQL Server tự động lọc dòng (`ALL` / `DEPARTMENT` / `SELF`) và che cột nhạy cảm trước khi trả về giao diện.

### 2.4. Danh mục Use Case theo 4 Actor (`1.2.1.2`)

Bốn Actor tương ứng 1-1 với bốn `DATABASE ROLE` trong SQL Server:

- **`Administrator` (`role_admin`):** Đăng nhập, Xem Dashboard tổng quan, Quản lý tài khoản SQL (`CREATE LOGIN/USER`, khóa/mở khóa), Gán/đổi `DATABASE ROLE`, Xem ma trận phân quyền từ `sys.database_*`, Xem nhật ký `AuditLogs`.
- **`HR Manager` (`role_hr`):** Đăng nhập, Xem Dashboard thống kê toàn trường, Quản lý danh mục đơn vị & chức vụ, Tra cứu/thêm/cập nhật hồ sơ nhân sự toàn trường, Tiếp nhận nhân sự mới (giao tác), Tra cứu/gia hạn/chấm dứt hợp đồng lao động toàn trường, Xem hợp đồng sắp hết hạn, Xem hồ sơ cá nhân.
- **`Department Manager` (`role_dept_manager`):** Đăng nhập, Xem Dashboard phạm vi đơn vị mình, Tra cứu danh sách nhân sự đơn vị mình, Xem danh sách & thời hạn hợp đồng nhân sự đơn vị mình (bị che mức lương `BaseSalary`), Xem danh sách hợp đồng sắp hết hạn trong đơn vị, Xem hồ sơ cá nhân.
- **`Employee` (`role_employee`):** Đăng nhập, Xem hồ sơ cá nhân, Xem lịch sử hợp đồng và thu nhập định mức của chính mình.

### 2.5. Luồng giao diện tối giản – 6 màn hình (`1.2.1.3`)

```mermaid
flowchart LR
    Login["1. Đăng nhập (SQL Login)"] --> Dashboard["2. Dashboard Thống kê"]
    Dashboard --> Employees["3. Hồ sơ Nhân sự"]
    Dashboard --> Contracts["4. Hợp đồng Lao động"]
    Dashboard --> Profile["5. Hồ sơ Cá nhân"]
    Dashboard --> AdminSec["6. Quản trị SQL Role & AuditLogs"]
```

- Không làm quá nhiều màn hình phụ để nhóm tập trung tối đa thời gian vào bảo mật SQL Server, 19 đối tượng dữ liệu và kịch bản kiểm thử cả trên Web lẫn SSMS.

---

## 3. Thiết kế Cơ sở Dữ liệu Quan hệ – 6 Bảng chuẩn 3NF (`1.2.1.4`)

### 3.1. Nguyên tắc thiết kế và lý do chọn 6 bảng

Thay vì tự tạo các bảng `Roles` và `Permissions` giả lập ở tầng Web (vốn dễ gây dư thừa/lặp tên quyền vi phạm 3NF và làm mờ vai trò bảo mật của HQTCSDL), hệ thống **tận dụng trực tiếp cơ chế bảo mật nội tại của SQL Server** (`sys.database_principals`, `sys.database_role_members`, `sys.database_permissions`).

Do đó, nhóm **loại bỏ 2 bảng `Roles` và `Permissions`**, đồng thời **bổ sung bảng `AuditLogs`** để Trigger tự động ghi lịch sử thay đổi. CSDL còn đúng **6 bảng chuẩn 3NF** (nằm chính giữa khung 5–7 bảng của giảng viên).

### 3.2. Sơ đồ ERD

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
        varchar Phone
        nvarchar OfficeLocation
        bit IsActive
    }
    POSITIONS {
        int PositionID PK
        varchar PositionCode UK
        nvarchar PositionName
        decimal AllowanceCoeff
        bit IsActive
    }
    EMPLOYEES {
        int EmployeeID PK
        varchar EmployeeCode UK
        nvarchar FullName
        nvarchar Gender
        date DateOfBirth
        varchar CitizenID UK
        varchar Email UK
        varchar Phone
        nvarchar Address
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
        date SignedDate
        date StartDate
        date EndDate
        decimal BaseSalary
        varchar ContractStatus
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

> **Giải quyết khóa ngoại vòng tròn cho Trưởng đơn vị:** Bảng `Departments` **không** chứa cột `ManagerEmployeeID` trỏ ngược về `Employees`. Đơn vị mà `Department Manager` phụ trách được xác định một chiều qua chuỗi liên kết:  
> `USER_NAME()` → `UserAccounts.SqlUserName` → `UserAccounts.EmployeeID` → `Employees.DepartmentID`.  
> Nhờ đó loại bỏ hoàn toàn tham chiếu vòng khi tạo/nhập dữ liệu mẫu và giữ cấu trúc bảng sạch chuẩn 3NF.

### 3.3. Đặc tả chi tiết thuộc tính và ràng buộc của 6 bảng

| STT | Bảng | Thuộc tính chính | Khóa & Ràng buộc quan trọng | Mục đích |
|---|---|---|---|---|
| 1 | `Departments` | `DepartmentID`, `DepartmentCode`, `DepartmentName`, `Phone`, `OfficeLocation`, `IsActive` | PK `DepartmentID` (IDENTITY); UK `DepartmentCode`; DEFAULT `IsActive = 1` | Lưu danh mục khoa, phòng, đơn vị |
| 2 | `Positions` | `PositionID`, `PositionCode`, `PositionName`, `AllowanceCoeff`, `IsActive` | PK `PositionID` (IDENTITY); UK `PositionCode`; CHECK `AllowanceCoeff >= 0 AND AllowanceCoeff <= 5.0`; DEFAULT `IsActive = 1` | Lưu chức vụ và hệ số phụ cấp cho Function tính thu nhập |
| 3 | `Employees` | `EmployeeID`, `EmployeeCode`, `FullName`, `Gender`, `DateOfBirth`, `CitizenID`, `Email`, `Phone`, `Address`, `HireDate`, `DepartmentID`, `PositionID`, `EmploymentStatus` | PK `EmployeeID`; UK `EmployeeCode`, `CitizenID`, `Email`; FK `DepartmentID` → `Departments`, `PositionID` → `Positions`; CHECK `EmploymentStatus IN ('Active', 'OnLeave', 'Terminated')`; CHECK tuổi hợp lệ (`DATEDIFF` ≥ 18) | Lưu hồ sơ nhân sự gốc |
| 4 | `Contracts` | `ContractID`, `ContractNumber`, `EmployeeID`, `ContractType`, `SignedDate`, `StartDate`, `EndDate`, `BaseSalary`, `ContractStatus`, `Note` | PK `ContractID`; UK `ContractNumber`; FK `EmployeeID` → `Employees`; CHECK `ContractType IN ('Probation', 'FixedTerm', 'Indefinite')`; CHECK `ContractStatus IN ('Active', 'Expired', 'Terminated')`; CHECK `BaseSalary > 0`; CHECK `EndDate IS NULL OR EndDate >= StartDate` | Lưu hợp đồng và lịch sử ký kết |
| 5 | `UserAccounts` | `AccountID`, `SqlUserName`, `EmployeeID`, `IsLocked`, `CreatedAt`, `LastLoginAt` | PK `AccountID`; UK `SqlUserName` (kiểu `sysname` khớp `USER_NAME()`); UK có điều kiện (`WHERE EmployeeID IS NOT NULL`) cho FK `EmployeeID` → `Employees` (cho phép tài khoản kỹ thuật Admin không gắn hồ sơ nhân sự); DEFAULT `IsLocked = 0`, `CreatedAt = SYSDATETIME()` | Bảng cầu nối ánh xạ SQL Database User với hồ sơ nhân sự |
| 6 | `AuditLogs` | `LogID`, `TableName`, `RecordID`, `ActionType`, `OldData`, `NewData`, `ExecutedBySqlUser`, `ExecutedAt` | PK `LogID` (`BIGINT IDENTITY`); CHECK `ActionType IN ('INSERT', 'UPDATE', 'DELETE')`; DEFAULT `ExecutedAt = SYSDATETIME()`; không gắn FK cứng tới `UserAccounts` để vẫn lưu được log khi thao tác từ SQL User/SSMS | Lưu vết kiểm toán tự động do Trigger ghi lại |

### 3.4. Ghi chú về phạm vi lịch sử dữ liệu

- Bảng `Contracts` lưu đầy đủ lịch sử các hợp đồng theo thời gian của từng nhân sự.
- Bảng `AuditLogs` lưu vết JSON/chuỗi trước–sau (`OldData`, `NewData`) của các thao tác thay đổi trên `Contracts` và `Employees`.
- Phiên bản này chưa tách bảng lịch sử quá trình công tác riêng (`WorkHistory`), nên không tuyên bố quản lý đầy đủ biến động điều chuyển chức vụ/đơn vị theo từng giai đoạn.

---

## 4. Thiết kế Mô hình Phân quyền sâu tại SQL Server (Trọng tâm Chương 2)

### 4.1. Định hướng lý thuyết cho mục `2.1` (Tổng quan các mô hình phân quyền)

Phần 2.1 trong báo cáo trình bày ngắn gọn, so sánh và chỉ ra lý do lựa chọn mô hình kết hợp trong SQL Server:

- **DAC (Discretionary Access Control):** Cấp/thu hồi quyền trực tiếp trên đối tượng dữ liệu bằng các lệnh DCL (`GRANT`, `REVOKE`, `DENY`).
- **RBAC (Role-Based Access Control):** Gom quyền vào **Vai trò (`DATABASE ROLE`)**, gán người dùng vào vai trò thay vì gán quyền rời rạc cho từng cá nhân.
- **MAC / Row-Level & Column-Level Security (Data Scope):** Giới hạn dòng bản ghi và cột nhạy cảm mà người dùng được phép nhìn thấy dựa trên ngữ cảnh danh tính (`USER_NAME()`, `IS_ROLEMEMBER()`).
- **Kiến trúc bảo mật phân cấp của Microsoft SQL Server:**  
  `Server Login` → `Database User` → `Database Role` → `Object Permission (GRANT/DENY)` → `Row/Column Filtering (Scope)`.

### 4.2. Thiết kế phân quyền 100% tại SQL Server cho mục `2.2`

Điểm khác biệt cốt lõi của đề tài là **đưa toàn bộ cơ chế phân quyền vào trong SQL Server** thay vì kiểm tra `if/else` ở code ExpressJS:

1. **4 Database Roles thật trong SQL Server (`CREATE ROLE`):**
   - `role_admin` – Quản trị tài khoản SQL, gán Role, xem `vw_SqlSecurityMatrix` và nhật ký `AuditLogs`.
   - `role_hr` – Quản lý danh mục, hồ sơ nhân sự và hợp đồng lao động toàn trường.
   - `role_dept_manager` – Xem nhân sự và thời hạn hợp đồng thuộc đúng đơn vị mình (bị che mức lương `BaseSalary`).
   - `role_employee` – Chỉ xem hồ sơ cá nhân, lịch sử hợp đồng và thu nhập định mức của chính mình.
2. **Mỗi người dùng là một `SQL Login + Database User` thật:**
   - Tuyệt đối không dùng chung tài khoản `sa`, `db_owner` hoặc một tài khoản dịch vụ quyền cao cho ứng dụng Web.
   - Khi đăng nhập trên Web, Backend (`mssql`) mở phiên kết nối bằng chính `SQL Login` của người dùng đó.
   - **Lợi ích khi bảo vệ đồ án:** Giảng viên kiểm thử **qua giao diện Web** hay **mở SSMS đăng nhập bằng chính SQL Login của nhân viên/trưởng khoa để gõ `SELECT * FROM Employees` hoặc `EXEC sp_Tx_OnboardEmployee`** đều bị SQL Server kiểm soát và chặn/lọc chính xác như nhau.
3. **Cấm truy cập bảng gốc & áp dụng Ownership Chaining:**
   - Không cấp quyền (và chủ động `DENY SELECT, INSERT, UPDATE, DELETE`) trực tiếp trên cả 6 bảng gốc cho `role_hr`, `role_dept_manager`, `role_employee` (và cấm sửa/xóa `AuditLogs` kể cả với `role_admin`).
   - Chỉ cấp `GRANT SELECT` trên các **View / Inline TVF** và `GRANT EXECUTE` trên các **Stored Procedure / Scalar Function** tương ứng từng Role.
   - Vì các View/SP/Function và 6 bảng gốc cùng thuộc schema `dbo` (cùng owner), **Ownership Chaining** cho phép người dùng thực thi View/SP hợp lệ mà vẫn bị chặn hoàn toàn khi truy vấn thẳng bảng gốc.
4. **Lọc phạm vi dữ liệu (Data Scope) và che cột nhạy cảm ngay trong SQL Server:**
   - Kết hợp `USER_NAME()`, `IS_ROLEMEMBER('role_...')` và hàm `dbo.fn_GetCallerDepartmentID()` bên trong `WHERE` và biểu thức `CASE` của View / Stored Procedure / Function:
     - `role_admin` / `role_hr`: phạm vi `ALL` (trừ cột nhạy cảm theo quy tắc nghiệp vụ).
     - `role_dept_manager`: phạm vi `DEPARTMENT` (`e.DepartmentID = dbo.fn_GetCallerDepartmentID()`); che `BaseSalary` và `CitizenID`.
     - `role_employee`: phạm vi `SELF` (`ua.SqlUserName = USER_NAME()`).
5. **Nguyên tắc kiểm tra lớp Web (phối hợp mỏng):**
   - ExpressJS chỉ hiển thị menu/nút bấm tương ứng vai trò trả về từ `sp_GetCurrentUserContext` và chuyển tiếp lỗi bảo mật (error code SQL Server) thành HTTP `401/403` — không tin tưởng `RoleID`, `EmployeeID` hay `DepartmentID` do trình duyệt tự gửi lên.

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

---

## 5. Ma trận Phân quyền Chốt (Nghiệp vụ & Đối tượng SQL Server)

### 5.1. Ma trận quyền chức năng & phạm vi dữ liệu (Không còn ô bỏ ngỏ)

| Chức năng | `role_admin` | `role_hr` | `role_dept_manager` | `role_employee` |
|---|---|---|---|---|
| Quản trị SQL Login / User & Gán Role | Toàn quyền | Không | Không | Không |
| Xem ma trận quyền SQL (`sys.database_*`) | Có | Không | Không | Không |
| Xem nhật ký `AuditLogs` | Toàn hệ thống (Chỉ đọc) | Không | Không | Không |
| Sửa / Xóa `AuditLogs` | **Cấm (DENY)** | **Cấm (DENY)** | **Cấm (DENY)** | **Cấm (DENY)** |
| Xem hồ sơ nhân sự | Không (chỉ xem định danh gắn tài khoản) | Toàn trường (`ALL`) | Đơn vị mình (`DEPARTMENT`, che `CitizenID`) | Cá nhân (`SELF`) |
| Thêm mới nhân sự & HĐ đầu tiên | Không | Có (qua Transaction) | Không | Không |
| Cập nhật hồ sơ nhân sự | Không | Có | Không | Không |
| Xóa vật lý hồ sơ nhân sự | **Cấm (Trigger `INSTEAD OF DELETE`)** | **Cấm (Trigger `INSTEAD OF DELETE`)** | **Cấm** | **Cấm** |
| Xem danh sách & thời hạn hợp đồng | Không | Toàn trường (đầy đủ `BaseSalary`) | Đơn vị mình (**ẩn `BaseSalary`**) | Cá nhân (đầy đủ của chính mình) |
| Gia hạn / Chấm dứt hợp đồng | Không | Có (qua Transaction) | Không | Không |
| Xem hợp đồng sắp hết hạn | Không | Toàn trường | Đơn vị mình | Không |
| Thống kê nhân sự theo đơn vị | Toàn trường | Toàn trường | Đơn vị mình | Không |

> **Chốt rõ 4 điểm trước đây để ngỏ:**  
> (1) **Không xóa vật lý** hồ sơ nhân sự; nghỉ việc thực hiện bằng nghiệp vụ `sp_Tx_TerminateEmployment`.  
> (2) **`Department Manager`** được xem danh sách và thời hạn hợp đồng nhân sự trong đơn vị để theo dõi gia hạn, nhưng **bị ẩn mức lương (`BaseSalary`)** ngay trong `vw_Contracts_Scoped`.  
> (3) **`Employee`** được xem toàn bộ hồ sơ cá nhân, lịch sử hợp đồng và thu nhập định mức của riêng mình (chỉ đọc, không tự sửa hồ sơ gốc).  
> (4) **Mọi thay đổi** trên `Contracts` và `Employees` đều tự động ghi vết vào `AuditLogs` kèm `ExecutedBySqlUser` và `ExecutedAt`.

### 5.2. Ma trận phân quyền mức Đối tượng SQL Server (`GRANT` / `DENY`)

| Đối tượng SQL Server | Loại | `role_admin` | `role_hr` | `role_dept_manager` | `role_employee` |
|---|---|---|---|---|---|
| 6 bảng gốc (`Departments`, `Positions`, `Employees`, `Contracts`, `UserAccounts`, `AuditLogs`) | Table | `DENY` ghi/xóa (`SELECT` riêng `AuditLogs` & `UserAccounts`) | `DENY` trực tiếp | `DENY` trực tiếp | `DENY` trực tiếp |
| `vw_Employees_Scoped` | View | `DENY` | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` |
| `vw_Contracts_Scoped` | View | `DENY` | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` |
| `vw_DepartmentHRStats` | View | `GRANT SELECT` | `GRANT SELECT` | `GRANT SELECT` | `DENY` |
| `vw_SqlSecurityMatrix` | View | `GRANT SELECT` | `DENY` | `DENY` | `DENY` |
| `sp_GetCurrentUserContext` | SP | `GRANT EXECUTE` | `GRANT EXECUTE` | `GRANT EXECUTE` | `GRANT EXECUTE` |
| `sp_SearchEmployees` | SP | `DENY` | `GRANT EXECUTE` | `GRANT EXECUTE` | `DENY` |
| `sp_UpdateEmployeeProfile` | SP | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |
| `sp_Admin_CreateSqlAccount` | SP | `GRANT EXECUTE` | `DENY` | `DENY` | `DENY` |
| `sp_Admin_ChangeUserRole` | SP | `GRANT EXECUTE` | `DENY` | `DENY` | `DENY` |
| `fn_GetCallerDepartmentID` | Scalar FN | `GRANT EXECUTE` | `GRANT EXECUTE` | `GRANT EXECUTE` | `GRANT EXECUTE` |
| `fn_CalcContractRemainingDays` | Scalar FN | `DENY` | `GRANT EXECUTE` | `GRANT EXECUTE` | `GRANT EXECUTE` |
| `fn_CalcMonthlyTotalIncome` | Scalar FN | `DENY` | `GRANT EXECUTE` | `DENY` | `GRANT EXECUTE` |
| `fn_GetExpiringContracts` | Inline TVF | `DENY` | `GRANT SELECT` | `GRANT SELECT` | `DENY` |
| `sp_Tx_OnboardEmployee` | TX SP | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |
| `sp_Tx_RenewContract` | TX SP | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |
| `sp_Tx_TerminateEmployment` | TX SP | `DENY` | `GRANT EXECUTE` | `DENY` | `DENY` |

> *Ghi chú:* Đối với `role_admin` cần quyền tối thiểu để thực thi `CREATE LOGIN` / `CREATE USER` / `ALTER ROLE` / `DENY CONNECT` (ví dụ thông qua gán quyền `ALTER ANY LOGIN` ở server-level và `ALTER ANY USER` / `ALTER ANY ROLE` ở database-level cho login quản trị chuyên biệt, hoặc `EXECUTE AS` có kiểm soát). Kịch bản `02_Security_Roles.sql` sẽ mô tả rõ cấp quyền tối thiểu này thay vì dùng `sa` hoặc `sysadmin`.

---

## 6. Công nghệ và Nguyên tắc Kiến trúc Tích hợp SQL Server

| Thành phần | Công nghệ |
|---|---|
| Frontend | HTML, CSS, JavaScript, Bootstrap (tinh gọn 6 màn hình) |
| Backend | Node.js, ExpressJS |
| Hệ quản trị CSDL | Microsoft SQL Server (SQL Server 2019/2022) |
| Công cụ quản trị & kiểm thử | SQL Server Management Studio (SSMS) |
| Kết nối CSDL | Package `mssql` (Node.js) |
| Quản lý phiên đăng nhập | Session + bản đồ Connection Pool gắn với từng `SQL Login` |

### Nguyên tắc kiến trúc bắt buộc

1. **Không sử dụng `sa` hoặc `db_owner`** trong cấu hình kết nối của ứng dụng Web.
2. **Phiên kết nối theo đúng danh tính người dùng:** Khi đăng nhập, ExpressJS xác thực bằng cách tạo kết nối SQL Server với `user/password` do người dùng nhập; lưu ánh xạ pool riêng theo session (không giữ mật khẩu dạng văn bản thuần trên ổ đĩa) và đóng pool khi đăng xuất hoặc hết phiên.
3. **Không viết câu lệnh SQL thô trực tiếp trên bảng gốc ở Backend:** Mọi API đều phải gọi thông qua **View, Function, Stored Procedure hoặc Transaction SP**.
4. **Truy vấn tham số hóa hoàn toàn:** Sử dụng `request.input(...)` của `mssql`; đối với Dynamic SQL quản trị (`CREATE LOGIN`, `CREATE USER`, `ALTER ROLE`, `DENY CONNECT`), bắt buộc bọc tên định danh bằng `QUOTENAME(...)` để chống SQL Injection.
5. **Tôn trọng lỗi từ SQL Server:** Các lỗi nghiệp vụ do `CHECK`, `Trigger`, `Transaction` (`THROW` / `RAISERROR`) và lỗi phân quyền (`229` – permission denied) được Backend bắt và trả về thông điệp rõ ràng trên giao diện Web.

---

## 7. Đặc tả 19 Đối tượng SQL Server thuộc 5 nhóm & Cách ứng dụng (Trọng tâm Chương 3)

Hệ thống thiết kế **19 đối tượng** phủ đều cả 5 nhóm yêu cầu của đề cương (`3.1` → `3.5`): **4 View + 5 Stored Procedure nghiệp vụ/quản trị + 4 Function + 3 nhóm Trigger + 3 Transaction SP**.

### 7.1. Nhóm View (`3.1` – 4 Views)

| STT | Tên View | Mục đích & Logic xử lý bảo mật |
|---|---|---|
| 1 | `vw_Employees_Scoped` | Nối `Employees`, `Departments`, `Positions` để hiển thị hồ sơ nhân sự. Dùng `IS_ROLEMEMBER()` + `USER_NAME()` + `fn_GetCallerDepartmentID()` lọc phạm vi `ALL` / `DEPARTMENT` / `SELF` và che số `CitizenID` (chỉ hiển thị đầy đủ cho `role_hr` hoặc chính chủ `role_employee`). |
| 2 | `vw_Contracts_Scoped` | Nối `Contracts`, `Employees`, `Departments`, gọi `fn_CalcContractRemainingDays()` tính số ngày còn lại. Tự động lọc theo phạm vi quyền và dùng `CASE` che `BaseSalary = NULL` (hoặc ẩn) đối với `role_dept_manager`. |
| 3 | `vw_DepartmentHRStats` | Thống kê tổng hợp theo từng đơn vị: số nhân sự đang làm việc (`Active`), số hợp đồng hiệu lực, số hợp đồng sắp hết hạn (≤ 30 ngày) và tổng quỹ lương cơ bản (chỉ hiện quỹ lương cho `role_hr`/`role_admin`, ẩn với `role_dept_manager`). Lọc theo đơn vị khi người gọi là `role_dept_manager`. |
| 4 | `vw_SqlSecurityMatrix` | Truy vấn trực tiếp **System Catalog của SQL Server** (`sys.database_principals`, `sys.database_role_members`, `sys.database_permissions`, `sys.objects`) để hiển thị danh sách User, Database Role và quyền `GRANT`/`DENY` thật lên màn hình Admin. |

### 7.2. Nhóm Stored Procedure (`3.2` – 5 Procedures nghiệp vụ & quản trị)

| STT | Tên Stored Procedure | Tham số chính | Mục đích & Xử lý |
|---|---|---|---|
| 1 | `sp_GetCurrentUserContext` | *(không có)* | Dựa hoàn toàn vào `USER_NAME()` và `IS_ROLEMEMBER()` trả về: `SqlUserName`, `ActiveRole`, `EmployeeID`, `FullName`, `DepartmentID`, `DepartmentName`, `IsLocked`. |
| 2 | `sp_SearchEmployees` | `@Keyword`, `@DepartmentID`, `@PositionID`, `@Status` | Tra cứu đa điều kiện trên `vw_Employees_Scoped` (tự động kế thừa phạm vi phân quyền của SQL Role đang gọi). |
| 3 | `sp_UpdateEmployeeProfile` | `@EmployeeID`, `@FullName`, `@Phone`, `@Email`, `@Address`, `@PositionID`, `@DepartmentID` | Cập nhật thông tin hồ sơ nhân sự (chỉ `GRANT EXECUTE` cho `role_hr`); kiểm tra tồn tại bản ghi và tránh cập nhật nhân sự đã `Terminated`. |
| 4 | `sp_Admin_CreateSqlAccount` | `@SqlUserName`, `@Password`, `@RoleName`, `@EmployeeID` | Tạo `SQL LOGIN`, `DATABASE USER`, gán `DATABASE ROLE` (`ALTER ROLE ... ADD MEMBER`) và chèn bản ghi ánh xạ vào `UserAccounts`. Dùng Dynamic SQL an toàn với `QUOTENAME()`. *(Lưu ý kỹ thuật: `CREATE LOGIN` là lệnh cấp Server không được đặt bên trong `BEGIN TRANSACTION`, cần thực hiện ở bước đầu trước khi mở Transaction cho phần `CREATE USER` / `ALTER ROLE` / `INSERT UserAccounts`).* |
| 5 | `sp_Admin_ChangeUserRole` | `@SqlUserName`, `@NewRoleName` | Kiểm tra hợp lệ danh sách 4 Role cho phép, thu hồi Role nghiệp vụ cũ (`ALTER ROLE ... DROP MEMBER`) và gán Role mới (`ALTER ROLE ... ADD MEMBER`) trong SQL Server. |

### 7.3. Nhóm Function (`3.3` – 4 Functions: 3 Scalar + 1 Inline TVF)

| STT | Tên Function | Loại | Tham số & Đầu ra | Mục đích |
|---|---|---|---|---|
| 1 | `fn_GetCallerDepartmentID()` | Scalar Function | *(không)* → `INT` | Trả về `DepartmentID` của `USER_NAME()` hiện tại thông qua `UserAccounts` → `Employees`; tái sử dụng trong View/TVF để lọc Data Scope. |
| 2 | `fn_CalcContractRemainingDays` | Scalar Function | `(@EndDate DATE, @ContractStatus VARCHAR(20))` → `INT` | Tính số ngày hiệu lực còn lại của hợp đồng (`NULL` nếu hợp đồng không thời hạn hoặc không còn `Active`). |
| 3 | `fn_CalcMonthlyTotalIncome` | Scalar Function | `(@EmployeeID INT)` → `DECIMAL(18,2)` | Lấy `BaseSalary` của hợp đồng `Active` nhân với `(1 + AllowanceCoeff)` của chức vụ hiện tại (chỉ cấp cho `role_hr` và `role_employee` cho bản thân). |
| 4 | `fn_GetExpiringContracts` | Inline TVF | `(@DaysThreshold INT)` → `TABLE` | Trả về bảng danh sách hợp đồng `Active` sắp hết hạn trong `@DaysThreshold` ngày; tự động áp điều kiện lọc đơn vị khi người gọi là `role_dept_manager`. |

### 7.4. Nhóm Trigger (`3.4` – 3 nhóm Trigger: `AFTER` & `INSTEAD OF`)

| STT | Tên Trigger | Bảng & Sự kiện | Loại | Mục đích nghiệp vụ |
|---|---|---|---|---|
| 1 | `trg_Contracts_ValidateRules` | `Contracts` – `INSERT, UPDATE` | `AFTER` | Chặn ký hợp đồng cho nhân sự đã `Terminated`; chặn 1 nhân sự có đồng thời 2 hợp đồng `Active` hoặc khoảng thời gian `[StartDate, EndDate]` bị chồng lấn (xử lý tập nhiều dòng qua bảng `inserted`, dùng `THROW` để kích hoạt rollback). |
| 2 | `trg_Contracts_Employees_Audit` | `Contracts` & `Employees` – `INSERT, UPDATE, DELETE` | `AFTER` | Đọc bảng ảo `inserted`/`deleted` kết hợp `ORIGINAL_LOGIN()` / `USER_NAME()` để tự động ghi lịch sử thay đổi (`OldData`, `NewData`, `ActionType`) vào `AuditLogs`. *(Lưu ý kỹ thuật SQL Server: mỗi DML Trigger chỉ gắn được trên 1 bảng, nên khi viết file `05_Triggers.sql` sẽ tách thành 2 trigger độc lập cùng ghi vào `AuditLogs`: `trg_Contracts_Audit` trên `Contracts` và `trg_Employees_Audit` trên `Employees`).* |
| 3 | `trg_Employees_PreventHardDelete` | `Employees` – `DELETE` | `INSTEAD OF` | Chặn hoàn toàn lệnh xóa vật lý hồ sơ nhân sự, trả thông báo hướng dẫn chuyển sang nghiệp vụ chấm dứt hợp đồng để bảo toàn lịch sử hợp đồng và vết kiểm toán. |

### 7.5. Nhóm Transaction (`3.5` – 3 Giao tác đa bảng nguyên tử)

Cả 3 giao tác đều dùng khuôn mẫu chuẩn: `SET XACT_ABORT ON; BEGIN TRY BEGIN TRANSACTION ... COMMIT TRANSACTION; END TRY BEGIN CATCH IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION; THROW; END CATCH`.

| STT | Tên Stored Procedure Giao tác | Các bảng tác động | Kịch bản kiểm soát tính toàn vẹn & đồng thời |
|---|---|---|---|
| 1 | `sp_Tx_OnboardEmployee` | `Employees`, `Contracts`, `AuditLogs` | Tiếp nhận nhân sự mới + ký hợp đồng đầu tiên trong 1 giao tác nguyên tử. Nếu bước tạo hợp đồng vi phạm `CHECK` hoặc `trg_Contracts_ValidateRules` (ví dụ lương ≤ 0, ngày kết thúc < ngày bắt đầu) → `ROLLBACK` cả bản ghi `Employees`, không để lọt nhân sự không có hợp đồng. |
| 2 | `sp_Tx_RenewContract` | `Contracts`, `Employees`, `AuditLogs` | Sử dụng gợi ý khóa `WITH (UPDLOCK, HOLDLOCK)` khi đọc hợp đồng `Active` hiện tại để **chống xung đột đồng thời** (race condition) khi 2 nhân viên HR cùng gia hạn cho 1 người. Chuyển hợp đồng cũ → `Expired`, thêm hợp đồng mới → `Active`, đồng thời cập nhật `PositionID`/`DepartmentID` mới (nếu có). |
| 3 | `sp_Tx_TerminateEmployment` | `Contracts`, `Employees`, `UserAccounts`, `AuditLogs` + **SQL Security** | Thanh lý hợp đồng `Active` (`Terminated`) → chuyển `Employees.EmploymentStatus = 'Terminated'` → đặt `UserAccounts.IsLocked = 1` → thực thi **`DENY CONNECT TO [sql_user]` ngay bên trong Transaction** (lệnh mức Database được SQL Server hỗ trợ transactional rollback) để thu hồi tức thì quyền kết nối CSDL. Nếu bất kỳ bước nào lỗi → `ROLLBACK` đồng bộ cả dữ liệu lẫn quyền `CONNECT`. |

### 7.6. Ứng dụng đối tượng dữ liệu vào phần mềm (`3.6`)

| Màn hình Web (6 màn hình) | Chức năng / API tiêu biểu | Đối tượng SQL Server được gọi | Database Role được phép |
|---|---|---|---|
| **1. Đăng nhập** | `POST /api/auth/login` | Kết nối `mssql` bằng SQL Login + `EXEC sp_GetCurrentUserContext` | Cả 4 Role |
| **2. Dashboard Thống kê** | `GET /api/dashboard` | `SELECT * FROM vw_DepartmentHRStats`; `SELECT * FROM fn_GetExpiringContracts(@Days)` | `role_admin`, `role_hr`, `role_dept_manager` |
| **3. Hồ sơ Nhân sự** | `GET /api/employees` / `POST /api/employees/onboard` / `PUT /api/employees/:id` | `sp_SearchEmployees`, `vw_Employees_Scoped`, `sp_Tx_OnboardEmployee`, `sp_UpdateEmployeeProfile`, Trigger Audit & Block Delete | `role_hr` (toàn quyền), `role_dept_manager` (chỉ xem đơn vị) |
| **4. Hợp đồng Lao động** | `GET /api/contracts` / `POST /api/contracts/renew` / `POST /api/contracts/terminate` | `vw_Contracts_Scoped`, `fn_CalcContractRemainingDays`, `sp_Tx_RenewContract`, `sp_Tx_TerminateEmployment`, Trigger Validate & Audit | `role_hr` (toàn quyền), `role_dept_manager` (chỉ xem, ẩn lương) |
| **5. Hồ sơ Cá nhân** | `GET /api/me` | `vw_Employees_Scoped`, `vw_Contracts_Scoped`, `fn_CalcMonthlyTotalIncome(@EmployeeID)` | `role_employee` (và `role_hr`/`role_dept_manager` xem bản thân) |
| **6. Quản trị SQL Role & Audit** | `GET /api/admin/security` / `POST /api/admin/users` / `PUT /api/admin/users/:name/role` / `GET /api/admin/audit-logs` | `vw_SqlSecurityMatrix`, `sp_Admin_CreateSqlAccount`, `sp_Admin_ChangeUserRole`, `SELECT` trên `AuditLogs` (chỉ đọc) | `role_admin` |

---

## 8. Phạm vi Dữ liệu Mô phỏng và Tài khoản Demo

Hệ thống mô phỏng dữ liệu của một số đơn vị thuộc Trường Đại học Thủy lợi (dữ liệu giả lập cho mục đích học tập, không mặc định là cơ cấu chính thức đầy đủ):

- **Đơn vị mẫu (4–5 đơn vị):** Khoa Công nghệ thông tin, Khoa Công trình, Khoa Kinh tế và Quản lý, Phòng Tổ chức - Cán bộ, Phòng Đào tạo.
- **Chức vụ mẫu (4–5 chức vụ):** Trưởng khoa/phòng, Phó trưởng khoa/phòng, Giảng viên chính, Giảng viên, Chuyên viên (kèm `AllowanceCoeff` khác nhau).
- **Nhân sự & hợp đồng mẫu:** Khoảng 15–20 nhân sự và 20–25 hợp đồng (gồm đủ `Active`, `Expired`, `Terminated`, hợp đồng sắp hết hạn trong 30 ngày và hợp đồng không thời hạn).
- **Tài khoản SQL Login mẫu phục vụ demo trực tiếp trên cả Web và SSMS:**

| SQL Login / User | Database Role | Đơn vị gắn kết | Mục đích kiểm thử |
|---|---|---|---|
| `login_admin_01` | `role_admin` | *(không gắn hoặc Phòng TC-CB)* | Demo tạo user, đổi role, xem `vw_SqlSecurityMatrix`, đọc `AuditLogs` |
| `login_hr_01` | `role_hr` | Phòng Tổ chức - Cán bộ | Demo CRUD, 3 giao tác Onboarding/Renew/Terminate, xem toàn trường |
| `login_mgr_cntt` | `role_dept_manager` | Khoa Công nghệ thông tin | Demo chỉ xem nhân sự Khoa CNTT & bị ẩn `BaseSalary` |
| `login_emp_01` | `role_employee` | Khoa Công nghệ thông tin | Demo chỉ xem hồ sơ & hợp đồng của chính mình |
| `login_emp_02` | `role_employee` | Khoa Công trình | Demo kiểm thử chéo Data Scope (không xem được dữ liệu `login_emp_01`) |

---

## 9. Phân công 5 Thành viên, Cấu trúc Script SQL và Checklist Tuần 7

### 9.1. Gợi ý phân công 5 gói công việc cân bằng

Để mỗi thành viên đều có sản phẩm và đối tượng SQL Server độc lập khi vấn đáp:

| Thành viên | Trọng tâm CSDL / Bảo mật SQL Server | Trọng tâm Báo cáo & Ứng dụng |
|---|---|---|
| **TV1 (Nhóm trưởng)** | Thiết kế 6 bảng 3NF (`01_Schema_Seed.sql`), `vw_SqlSecurityMatrix`, `sp_Admin_CreateSqlAccount`, `sp_Admin_ChangeUserRole` | Tổng hợp Chương 1 (ERD), Màn hình 6 (Quản trị SQL Role & AuditLogs), tích hợp Git |
| **TV2** | Thiết lập 4 `DATABASE ROLE`, `LOGIN/USER`, `GRANT/DENY`, Ownership Chaining (`02_Security_Roles.sql`), `sp_GetCurrentUserContext` | Chương 2 (`2.1`, `2.2`), kiểm thử chặn quyền trên SSMS, Màn hình 1 (Đăng nhập) |
| **TV3** | `vw_Employees_Scoped`, `vw_DepartmentHRStats`, `sp_SearchEmployees`, `sp_UpdateEmployeeProfile` | Swimlane/Use Case Chương 1, Màn hình 2 (Dashboard) & Màn hình 3 (Nhân sự) |
| **TV4** | `vw_Contracts_Scoped`, 4 Functions (`fn_GetCallerDepartmentID`, `fn_CalcContractRemainingDays`, `fn_CalcMonthlyTotalIncome`, `fn_GetExpiringContracts`) | Chương 3 (`3.1`, `3.3`), Màn hình 4 (danh sách HĐ) & Màn hình 5 (Hồ sơ cá nhân) |
| **TV5** | 3 nhóm Triggers (`05_Triggers.sql`) và 3 Transaction SP (`sp_Tx_OnboardEmployee`, `sp_Tx_RenewContract`, `sp_Tx_TerminateEmployment`) | Chương 3 (`3.4`, `3.5`), kịch bản test Rollback & Race Condition trên SSMS |

### 9.2. Cấu trúc thư mục Script SQL nộp bài

Tách riêng theo đúng yêu cầu sản phẩm nộp (`Code CSDL` và `Code tạo các đối tượng`):

```text
database/
├── 01_Schema_Seed.sql               # Tạo DB, 6 bảng chuẩn 3NF, ràng buộc & dữ liệu mẫu
├── 02_Security_Roles.sql            # Tạo 4 Database Roles, SQL Logins/Users, ma trận GRANT/DENY
├── 03_Views.sql                     # 4 Views (Scope, che cột, thống kê, System Catalog)
├── 04_Functions.sql                 # 3 Scalar Functions + 1 Inline TVF
├── 05_Triggers.sql                  # Triggers AFTER (Validate, Audit) & INSTEAD OF DELETE
├── 06_Procedures_Transactions.sql   # 5 Stored Procedures + 3 Transaction SP
└── 07_Test_Scripts.sql              # Kịch bản kiểm thử phân quyền, Trigger & Transaction trên SSMS
```

*(Khi nộp cuối kỳ, đổi tên hoặc đóng gói đúng quy chuẩn `<Mã nhóm_Mã lớp_Tên tệp>`).*

### 9.3. Checklist chốt trước buổi báo cáo đề cương (Thứ 5, tuần 7)

1. Chốt tên đề tài, `Mã nhóm` và `Mã lớp`.
2. Vẽ xong 3 biểu đồ Swimlane (`1.2.1.1`), Use Case (`1.2.1.2`), Luồng giao diện 6 màn hình (`1.2.1.3`) và ERD 6 bảng (`1.2.1.4`).
3. Xác nhận hoàn tất danh sách 4 `DATABASE ROLE` và ma trận `GRANT`/`DENY` trong SQL Server.
4. Thống nhất danh sách 19 đối tượng SQL Server và phân công cho 5 thành viên.
5. Xác nhận tài khoản demo trên SQL Server (`login_admin_01`, `login_hr_01`, `login_mgr_cntt`, `login_emp_01`, `login_emp_02`).
6. Tạo khung repository Git, quy ước nhánh và hoàn thiện slide trình bày đề cương.

---

## 10. Kết luận Định hướng

Bản định hướng này đặt **Hệ quản trị CSDL SQL Server làm trung tâm** của đề tài *Quản lý hồ sơ nhân sự và hợp đồng lao động tại Trường Đại học Thủy lợi*:

- **Đúng quy mô giảng viên mong muốn:** 6 bảng chuẩn 3NF (nằm chính giữa khung 5–7 bảng), ứng dụng Web tinh gọn 6 màn hình.
- **Khai thác sâu bảo mật tại SQL Server:** Thiết lập trực tiếp `SQL Login`, `Database User`, `4 Database Roles`, `GRANT/DENY`, Ownership Chaining và lọc phạm vi dữ liệu ngay trong SQL Server — kiểm thử đồng nhất trên cả Web lẫn SSMS.
- **Khai thác sâu 5 nhóm đối tượng dữ liệu:** 19 đối tượng (4 View, 5 Stored Procedure, 4 Function, 3 nhóm Trigger, 3 Transaction) gắn chặt với nghiệp vụ thực tế và tích hợp trực tiếp vào ứng dụng, không viết SQL thô bỏ qua đối tượng.
- **Khớp 100% bố cục báo cáo 3 Chương** và phân chia công bằng, rõ ràng cho nhóm 5 sinh viên.

--tài liệu đối chiếu : https://github.com/Stung1406/projectQLNS
