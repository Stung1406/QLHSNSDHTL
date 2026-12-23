# BÁO CÁO BÀI TẬP LỚN

**HỌC PHẦN:** HỆ QUẢN TRỊ CƠ SỞ DỮ LIỆU  
**TRƯỜNG:** ĐẠI HỌC THỦY LỢI  

---

## THÔNG TIN CHUNG

- **Tên đề tài:** Xây dựng hệ thống quản lý hồ sơ nhân sự, phân công phòng ban và hợp đồng lao động tại Trường Đại học Thủy lợi
- **Mã nhóm:** `<Điền mã nhóm>`
- **Mã lớp:** `<Điền mã lớp>`
- **Ca thực hành:** `<Điền ca thực hành>`
- **Giảng viên hướng dẫn:** `<Điền họ tên giảng viên>`
- **Tên tệp nộp theo quy chuẩn:** `<Mã nhóm_Mã lớp_Tên tệp>`

### Danh sách thành viên và phân công

| STT | Mã sinh viên | Họ và tên | Đối tượng SQL Server phụ trách chính | Nhiệm vụ chính |
|---|---|---|---|---|
| 1 | `<MSSV 1>` | `<Họ tên TV1 (Nhóm trưởng)>` | **View:** `vw_EmployeeOverview_Scoped` | `database/migration/` (7 bảng 3NF), khung ExpressJS + EJS, mục `3.1` & ERD Chương 1 |
| 2 | `<MSSV 2>` | `<Họ tên TV2>` | **Stored Procedure:** `sp_SearchEmployeesByScope` | `database/security/` (4 `DATABASE ROLE`, `LOGIN/USER`, `GRANT/DENY`), `sqlConnectionManager.js`, `auth`, `admin`, Chương 2 & mục `3.2` |
| 3 | `<MSSV 3>` | `<Họ tên TV3>` | **Function:** `fn_CalcMonthlyTotalIncome` | `database/seeder/`, module `departments`, `employees`, `profile/me`, Swimlane/Use Case Chương 1 & mục `3.3` |
| 4 | `<MSSV 4>` | `<Họ tên TV4>` | **Trigger:** `trg_Contracts_ValidateAndAudit` | Module `contracts` (CRUD), kịch bản test Validate & Audit Log trên SSMS, mục `3.4` & mục `3.6` |
| 5 | `<MSSV 5>` | `<Họ tên TV5>` | **Transaction:** `sp_Tx_TerminateEmployment` | Module `assignments` (kiêm nhiệm N–N) & luồng chấm dứt làm việc, `database/test_scripts.sql`, mục `3.5` |

---

## CHƯƠNG 1. TÓM TẮT PHÂN TÍCH VÀ THIẾT KẾ HỆ THỐNG

### 1.1. Mô tả chung bài toán quản lý

#### 1.1.1. Bối cảnh và lý do chọn đề tài

Tại Trường Đại học Thủy lợi, công tác quản lý cán bộ, giảng viên và chuyên viên gắn liền với nhiều đơn vị trực thuộc như các Khoa chuyên môn và các Phòng chức năng. Trong thực tế vận hành, bài toán quản lý nhân sự đặt ra ba yêu cầu trọng tâm:

1. **Quản lý quan hệ công tác và kiêm nhiệm nhiều phòng ban (N–N):** Một giảng viên hoặc cán bộ không nhất thiết chỉ thuộc duy nhất một đơn vị, mà có thể công tác chính tại một khoa/phòng và đồng thời kiêm nhiệm tại một hoặc nhiều đơn vị khác với chức vụ độc lập ở từng đơn vị (ảnh hưởng trực tiếp tới hệ số phụ cấp chức vụ và phạm vi quản lý).
2. **Theo dõi hợp đồng lao động xuyên suốt và toàn vẹn dữ liệu:** Mỗi nhân sự có lịch sử ký kết nhiều hợp đồng theo thời gian (thử việc, xác định thời hạn, không xác định thời hạn). Hệ thống cần ngăn chặn tình trạng một nhân sự có hai hợp đồng đang hiệu lực chồng lấn thời gian, không cho phép xóa vật lý làm mất dấu lịch sử và phải thu hồi quyền truy cập đồng bộ khi nhân sự nghỉ việc.
3. **Bảo mật và phân quyền chặt chẽ ngay tại Hệ quản trị CSDL:** Hồ sơ nhân sự chứa thông tin nhạy cảm như số căn cước công dân (`CitizenID`), mức lương cơ bản (`BaseSalary`), thu nhập định mức và nhật ký thay đổi dữ liệu (`AuditLogs`). Việc chỉ kiểm tra quyền ở giao diện hoặc code ứng dụng Web là chưa đủ an toàn; phân quyền cần được thực thi trực tiếp trong **Microsoft SQL Server** để đảm bảo tính nhất quán dù truy cập từ ứng dụng Web hay trực tiếp qua công cụ SQL Server Management Studio (SSMS).

Từ các nhu cầu trên, nhóm lựa chọn đề tài **“Xây dựng hệ thống quản lý hồ sơ nhân sự, phân công phòng ban và hợp đồng lao động tại Trường Đại học Thủy lợi”** với quy mô tinh gọn (**7 bảng chuẩn 3NF**), dồn trọng tâm kỹ thuật vào **mô hình phân quyền SQL Server** và **5 đối tượng dữ liệu cốt lõi**.

#### 1.1.2. Mục tiêu và định hướng kiến trúc hệ thống

- **Kế thừa kiến trúc quen thuộc từ môn Công nghệ Web:** Tái sử dụng bố cục MVC Server-Rendered CRUD, cấu trúc route, cách đặt tên view (`index`, `create`, `edit`, `show`, `_form`) và quy ước tên trường quen thuộc từ dự án tham khảo `projectQLNS` (Laravel + Blade + SQLite), chuyển sang **Node.js + ExpressJS + EJS + Bootstrap/CSS + `mssql` + Microsoft SQL Server**.
- **Thiết kế tầng ứng dụng tối giản:** Ứng dụng sử dụng thuần **Server-Rendered MVC với phương thức HTTP `GET` và `POST`** kèm thông báo **Flash Message (alert xanh/đỏ)**, không tách JSON REST API và không dùng `method-override`. Mỗi phiên đăng nhập gắn với một kết nối SQL Server riêng (`Map<sessionId, sql.ConnectionPool>` trên RAM) sử dụng chính **SQL Login thật** của người dùng; khi bị chặn quyền (mã lỗi `229`) hoặc vi phạm Trigger/Transaction (`THROW`), thông báo lỗi từ SQL Server được phản hồi trực tiếp lên giao diện và có thể kiểm chứng song song trên SSMS.
- **Tổ chức mã nguồn CSDL thuần `.sql`:** Toàn bộ tệp tạo bảng, dữ liệu mẫu, phân quyền và 5 đối tượng SQL Server được đặt trong thư mục `database/` (`migration/`, `seeder/`, `security/`, `objects/` và `test_scripts.sql`).
- **Tập trung vào đúng 5 đối tượng SQL Server trọng tâm (mỗi loại 1 đối tượng):**
  - **View (`3.1`):** `vw_EmployeeOverview_Scoped`
  - **Stored Procedure (`3.2`):** `sp_SearchEmployeesByScope`
  - **Function (`3.3`):** `fn_CalcMonthlyTotalIncome`
  - **Trigger (`3.4`):** `trg_Contracts_ValidateAndAudit`
  - **Transaction (`3.5`):** `sp_Tx_TerminateEmployment`

#### 1.1.3. Phạm vi chức năng

**Các chức năng trong phạm vi triển khai:**

- Đăng nhập và đăng xuất bằng tài khoản **SQL Server Login** thực của từng người dùng.
- Trang chủ tổng quan hiển thị số liệu nhân sự phù hợp với phạm vi quyền.
- Quản lý danh mục phòng ban / khoa / đơn vị (`departments`: xem, thêm mới, chỉnh sửa, ngừng hoạt động; không xóa vật lý).
- Quản lý hồ sơ nhân sự (`employees`: tra cứu, lọc theo phòng ban/chức vụ kể cả kiêm nhiệm, thêm mới, cập nhật; không xóa vật lý).
- Quản lý phân công công tác và **kiêm nhiệm nhiều phòng ban (N–N)** (`assignments`: gán đơn vị chính, thêm/sửa phân công kiêm nhiệm, kết thúc phân công).
- Quản lý hợp đồng lao động (`contracts`: xem, thêm mới, cập nhật hợp đồng có Trigger kiểm tra & ghi log; chấm dứt làm việc và thu hồi quyền truy cập qua Transaction).
- Xem hồ sơ cá nhân (`/me`): thông tin bản thân, các đơn vị đang công tác/kiêm nhiệm, trạng thái hợp đồng và thu nhập định mức.
- Quản trị tài khoản SQL và kiểm toán (`admin`): tạo `SQL LOGIN`/`DATABASE USER`, gán/đổi `DATABASE ROLE`, xem ma trận quyền từ System Catalog (`sys.database_*`) và đọc nhật ký `AuditLogs` (chỉ đọc).

**Các chức năng ngoài phạm vi triển khai (chủ động loại bỏ để giữ hệ thống gọn và sâu về SQL Server):**

- Quản lý tuyển dụng (`recruitments`).
- Chấm công (`attendances`), tính lương tháng chi tiết, thuế thu nhập cá nhân và bảo hiểm xã hội.
- Luồng đăng ký tài khoản tự do (`/register` ảo không lưu CSDL).
- Cơ chế gán đồng thời nhiều vai trò nghiệp vụ (multi-role) hoặc bảng quyền tùy biến giả lập ở tầng Web.

#### 1.1.4. Các nhóm người dùng (tương ứng 4 `DATABASE ROLE` trong SQL Server)

| Nhóm người dùng (Actor) | `DATABASE ROLE` trong SQL Server | Trách nhiệm chính và phạm vi dữ liệu |
|---|---|---|
| **Administrator** | `role_admin` | Quản trị `SQL Login` / `Database User`, gán/đổi Role, xem ma trận quyền hệ thống (`sys.database_*`), xem nhật ký `AuditLogs` (chỉ đọc) và xem tổng quan nhân sự toàn trường (ẩn lương/thu nhập). |
| **HR Manager** | `role_hr` | Quản lý danh mục phòng ban, chức vụ, hồ sơ nhân sự, phân công kiêm nhiệm N–N và hợp đồng lao động toàn trường (`ALL`); không xóa vật lý dữ liệu; thực thi giao tác chấm dứt làm việc. |
| **Department Manager** | `role_dept_manager` | Tra cứu và theo dõi nhân sự (bao gồm cả nhân sự kiêm nhiệm) thuộc các đơn vị mà mình đang công tác `Active` (`DEPARTMENT`); **bị che `CitizenID`, `BaseSalary` và thu nhập định mức**. |
| **Employee** | `role_employee` | Chỉ được xem hồ sơ cá nhân, các đơn vị mình đang công tác/kiêm nhiệm, trạng thái hợp đồng hiện hành và thu nhập định mức của chính mình (`SELF`). |

---

### 1.2. Phân tích và thiết kế hệ thống

#### 1.2.1.1. Biểu đồ swimlane/ biểu đồ hoạt động mô tả các luồng nghiệp vụ chính

##### Biểu đồ 1.1. Luồng tiếp nhận hồ sơ nhân sự, phân công phòng ban (N–N) và ký hợp đồng lao động

```plantuml
@startuml
title Biểu đồ 1.1: Tiếp nhận hồ sơ nhân sự, phân công phòng ban (N-N) và ký hợp đồng lao động
skinparam shadowing false
skinparam roundCorner 0
skinparam defaultFontName Arial
skinparam swimlaneWidth same
skinparam swimlaneBorderColor #1B4F72
skinparam swimlaneTitleBackgroundColor #D6EAF8
skinparam activity {
  BackgroundColor #72F2F5
  BorderColor #1B4F72
  DiamondBackgroundColor #72F2F5
  DiamondBorderColor #1B4F72
}
skinparam note {
  BackgroundColor #FFFFFF
  BorderColor #1B4F72
}

|HR Manager|
start
:Tiếp nhận hồ sơ nhân sự mới;

repeat
  |HR Manager|
  :Nhập / chỉnh sửa hồ sơ nhân sự\n(employees/create);
  |Ứng dụng ExpressJS + EJS|
  :Nhận POST /employees/store\nGửi INSERT tham số hóa;
  |SQL Server (CSDL & Trigger)|
  :INSERT Employees\nkiểm tra CHECK, UNIQUE;
repeat while (Ràng buộc hợp lệ?) is (Không) not (Vâng)

repeat
  |HR Manager|
  :Gán đơn vị chính (IsPrimary = 1)\nvà các đơn vị kiêm nhiệm;
  |Ứng dụng ExpressJS + EJS|
  :Nhận POST /assignments/store;
  |SQL Server (CSDL & Trigger)|
  :INSERT EmployeeDepartments;
  note right
    UX_EmpDept_ActivePair
    UX_EmpDept_OnePrimary
  end note
repeat while (Filtered Unique Index hợp lệ?) is (Không) not (Vâng)

|HR Manager|
:Nhập thông tin hợp đồng lao động;
|Ứng dụng ExpressJS + EJS|
:Nhận POST /contracts/store;
|SQL Server (CSDL & Trigger)|
:INSERT Contracts;
note right
  trg_Contracts_ValidateAndAudit:
  chặn nhân sự Terminated,
  chặn 2 HĐ Active chồng lấn
end note
if (Trigger xác nhận hợp lệ?) then (Vâng)
  |Bảng AuditLogs|
  :Ghi vết INSERT\nkèm ORIGINAL_LOGIN();
  |Ứng dụng ExpressJS + EJS|
  :Flash Message thành công\nredirect /contracts;
else (Không)
  |SQL Server (CSDL & Trigger)|
  :THROW lỗi nghiệp vụ\nROLLBACK lệnh INSERT;
  |Ứng dụng ExpressJS + EJS|
  :Flash Message lỗi;
endif

|HR Manager|
:Xem kết quả tiếp nhận;
:Kết thúc quy trình;
stop
@enduml
```

**Thuyết minh Biểu đồ 1.1:**
- Hồ sơ gốc được lưu tại `Employees` (không gắn trực tiếp phòng ban/chức vụ). Sau đó `HR Manager` có thể gán nhân sự vào một đơn vị chính (`IsPrimary = 1`) và các đơn vị kiêm nhiệm (`IsPrimary = 0`) tại `EmployeeDepartments`; hai **Filtered Unique Index** bảo vệ trực tiếp quy tắc không trùng phân công `Active` cùng phòng ban và tối đa một đơn vị chính.
- Khi thêm hợp đồng vào `Contracts`, Trigger `trg_Contracts_ValidateAndAudit` tự động chặn trường hợp nhân sự đã nghỉ việc (`Terminated`) hoặc bị chồng lấn hợp đồng `Active`, đồng thời ghi nhận vết kiểm toán vào `AuditLogs` thông qua cơ chế Ownership Chaining dù `role_hr` bị cấm truy cập trực tiếp bảng `AuditLogs`.

##### Biểu đồ 1.2. Luồng chấm dứt hợp đồng lao động và thu hồi quyền truy cập nguyên tử

```plantuml
@startuml
title Biểu đồ 1.2: Chấm dứt hợp đồng lao động và thu hồi quyền truy cập nguyên tử
skinparam shadowing false
skinparam roundCorner 0
skinparam defaultFontName Arial
skinparam swimlaneWidth same
skinparam swimlaneBorderColor #1B4F72
skinparam swimlaneTitleBackgroundColor #D6EAF8
skinparam activity {
  BackgroundColor #72F2F5
  BorderColor #1B4F72
  DiamondBackgroundColor #72F2F5
  DiamondBorderColor #1B4F72
}
skinparam note {
  BackgroundColor #FFFFFF
  BorderColor #1B4F72
}

|HR Manager|
start
:Yêu cầu xử lý nghỉ việc;
:Chọn nhân sự, nhập ngày nghỉ và lý do;

|Ứng dụng ExpressJS + EJS|
:Nhận POST /contracts/:employeeId/terminate;
:EXEC sp_Tx_TerminateEmployment;

|SQL Server (Transaction)|
:SET XACT_ABORT ON\nBEGIN TRANSACTION;
note right
  Lỗi ở bất kỳ bước nào
  sẽ ROLLBACK toàn bộ
end note
:Khóa Employees\nWITH (UPDLOCK, HOLDLOCK);

if (Nhân sự hợp lệ để chấm dứt?) then (Vâng)
  :UPDATE Contracts\nActive sang Terminated;
  |SQL Server Security & Audit|
  :trg_Contracts_ValidateAndAudit\nghi vết vào AuditLogs;
  |SQL Server (Transaction)|
  :UPDATE mọi EmployeeDepartments\nActive sang Ended;
  :UPDATE Employees.Status\nsang Terminated;
  if (Có tài khoản trong UserAccounts?) then (Vâng)
    |SQL Server Security & Audit|
    :UPDATE UserAccounts.IsLocked = 1;
    :DENY CONNECT TO [sql_user];
  else (Không)
  endif
  |SQL Server (Transaction)|
  :COMMIT TRANSACTION;
  |Ứng dụng ExpressJS + EJS|
  :Flash Message thành công;
else (Không)
  |SQL Server (Transaction)|
  :ROLLBACK TRANSACTION\nTHROW lỗi;
  |Ứng dụng ExpressJS + EJS|
  :Flash Message lỗi;
endif

|HR Manager|
:Xem kết quả xử lý;
:Kết thúc quy trình;
stop
@enduml
```

**Thuyết minh Biểu đồ 1.2:**
- Toàn bộ 4 thao tác trên `Contracts`, `EmployeeDepartments`, `Employees`, `UserAccounts` cùng lệnh `DENY CONNECT TO [sql_user]` được bao trong **một giao tác duy nhất** (`sp_Tx_TerminateEmployment`).
- Việc thu hồi toàn bộ phân công ở tất cả các phòng ban đảm bảo nhân sự kiêm nhiệm nhiều đơn vị không bị treo quyền quản lý ở đơn vị phụ. Nếu bất kỳ bước nào phát sinh lỗi, SQL Server tự động `ROLLBACK` đồng bộ cả dữ liệu lẫn quyền `CONNECT`.

##### Biểu đồ 1.3. Luồng đăng nhập bằng SQL Login và tra cứu dữ liệu theo phân quyền SQL Server

```plantuml
@startuml
title Biểu đồ 1.3: Đăng nhập bằng SQL Login và tra cứu dữ liệu theo phân quyền SQL Server
skinparam shadowing false
skinparam roundCorner 0
skinparam defaultFontName Arial
skinparam swimlaneWidth same
skinparam swimlaneBorderColor #1B4F72
skinparam swimlaneTitleBackgroundColor #D6EAF8
skinparam activity {
  BackgroundColor #72F2F5
  BorderColor #1B4F72
  DiamondBackgroundColor #72F2F5
  DiamondBorderColor #1B4F72
}
skinparam note {
  BackgroundColor #FFFFFF
  BorderColor #1B4F72
}

|Người dùng (4 Role)|
start
:Truy cập hệ thống;

repeat
  |Người dùng (4 Role)|
  :Nhập SQL Login và mật khẩu\n(/login);
  |Ứng dụng ExpressJS + EJS|
  :Nhận POST /login\nMở ConnectionPool bằng chính SQL Login;
  |SQL Server Security Engine|
  :Xác thực Login và quyền CONNECT;
  note right
    Tài khoản bị DENY CONNECT
    sẽ không đăng nhập được
  end note
repeat while (Đăng nhập hợp lệ?) is (Không) not (Vâng)

|Ứng dụng ExpressJS + EJS|
:Lưu Map sessionId - ConnectionPool trên RAM\nrender home.ejs theo vai trò;

repeat
  |Người dùng (4 Role)|
  :Gửi yêu cầu tra cứu\nhoặc gõ thẳng URL;
  |Ứng dụng ExpressJS + EJS|
  :Thực thi truy vấn bằng Pool\nriêng của session;
  |SQL Server Security Engine|
  if (DCL GRANT/DENY cho phép?) then (Vâng)
    :Chạy vw_EmployeeOverview_Scoped\nsp_SearchEmployeesByScope\nfn_CalcMonthlyTotalIncome;
    :Lọc EXISTS N-N theo USER_NAME()\nche CitizenID, BaseSalary;
    |Ứng dụng ExpressJS + EJS|
    :Render EJS dữ liệu đã lọc;
  else (Không)
    |SQL Server Security Engine|
    :Từ chối truy cập\nlỗi 229 permission denied;
    |Ứng dụng ExpressJS + EJS|
    :Flash Message cảnh báo;
  endif
  |Người dùng (4 Role)|
repeat while (Tiếp tục làm việc?) is (Vâng) not (Không)

:Đăng xuất (POST /logout);
|Ứng dụng ExpressJS + EJS|
:Đóng ConnectionPool, hủy session;
|Người dùng (4 Role)|
:Kết thúc phiên;
stop
@enduml
```

**Thuyết minh Biểu đồ 1.3:**
- Ứng dụng không dùng chung tài khoản quyền cao như `sa` hay `db_owner`, mà mở kết nối `mssql` theo đúng `SQL Login` của từng phiên làm việc.
- Khi người dùng đăng xuất hoặc hết phiên, ExpressJS đóng `ConnectionPool` tương ứng trên RAM và không lưu mật khẩu ra cookie hoặc ổ đĩa. Dù thao tác qua trình duyệt hay mở SSMS đăng nhập bằng cùng tài khoản, SQL Server đều áp dụng đúng một bộ quy tắc bảo mật duy nhất.

---

#### 1.2.1.2. Biểu đồ ca sử dụng mô tả chức năng hệ thống

##### Biểu đồ 1.4. Biểu đồ ca sử dụng tổng quát của hệ thống

```mermaid
flowchart LR
    Admin["Administrator (role_admin)"]
    HR["HR Manager (role_hr)"]
    Mgr["Department Manager (role_dept_manager)"]
    Emp["Employee (role_employee)"]

    subgraph SYS["Hệ thống Quản lý Hồ sơ Nhân sự, Phân công Phòng ban & Hợp đồng (ĐH Thủy lợi)"]
        UC01(["UC01: Đăng nhập / Đăng xuất (SQL Login)"])
        UC02(["UC02: Xem trang chủ tổng quan"])
        UC03(["UC03: Quản trị SQL Login, User & gán Role"])
        UC04(["UC04: Xem ma trận quyền hệ thống (sys.database_*)"])
        UC05(["UC05: Xem nhật ký AuditLogs (chỉ đọc)"])
        UC06(["UC06: Quản lý danh mục phòng ban (CRUD)"])
        UC07(["UC07: Quản lý hồ sơ nhân sự (CRUD, không xóa)"])
        UC08(["UC08: Quản lý phân công & kiêm nhiệm N-N"])
        UC09(["UC09: Quản lý hợp đồng lao động (CRUD)"])
        UC10(["UC10: Chấm dứt hợp đồng & khóa quyền (TX)"])
        UC11(["UC11: Tra cứu & lọc nhân sự theo phạm vi quyền"])
        UC12(["UC12: Xem hồ sơ, kiêm nhiệm & thu nhập cá nhân"])
    end

    Admin --> UC01
    Admin --> UC02
    Admin --> UC03
    Admin --> UC04
    Admin --> UC05
    Admin --> UC11

    HR --> UC01
    HR --> UC02
    HR --> UC06
    HR --> UC07
    HR --> UC08
    HR --> UC09
    HR --> UC10
    HR --> UC11
    HR --> UC12

    Mgr --> UC01
    Mgr --> UC02
    Mgr --> UC11
    Mgr --> UC12

    Emp --> UC01
    Emp --> UC02
    Emp --> UC12
```

##### Bảng 1.1. Đặc tả danh mục ca sử dụng

| Mã UC | Tên ca sử dụng | Tác nhân | Mô tả nghiệp vụ & liên hệ SQL Server |
|---|---|---|---|
| `UC01` | Đăng nhập / Đăng xuất | Cả 4 tác nhân | Xác thực trực tiếp bằng `SQL Login`, khởi tạo/đóng `ConnectionPool` trên RAM, đọc `USER_NAME()` và `IS_ROLEMEMBER()`. |
| `UC02` | Xem trang chủ tổng quan | Cả 4 tác nhân | Hiển thị thống kê tổng quan phù hợp phạm vi quyền thông qua `vw_EmployeeOverview_Scoped`. |
| `UC03` | Quản trị SQL Login, User & gán Role | `Administrator` | Tạo `SQL LOGIN` / `DATABASE USER`, ánh xạ bảng `UserAccounts`, gán/đổi giữa 4 `DATABASE ROLE` (bọc định danh bằng `QUOTENAME`). |
| `UC04` | Xem ma trận quyền hệ thống | `Administrator` | Đọc cấu hình phân quyền thực tế từ System Catalog (`sys.database_principals`, `sys.database_role_members`, `sys.database_permissions`). |
| `UC05` | Xem nhật ký `AuditLogs` | `Administrator` | Xem vết thay đổi hợp đồng do Trigger ghi lại; bị `DENY INSERT, UPDATE, DELETE` để bảo toàn bằng chứng kiểm toán. |
| `UC06` | Quản lý danh mục phòng ban | `HR Manager` (CRUD), `Admin`/`Dept Mgr` (xem) | Xem, thêm, sửa và chuyển trạng thái `Active`/`Inactive` trên bảng `Departments` (`DENY DELETE`). |
| `UC07` | Quản lý hồ sơ nhân sự | `HR Manager` | Thêm mới và cập nhật hồ sơ trong bảng `Employees` (không cho phép xóa vật lý). |
| `UC08` | Quản lý phân công & kiêm nhiệm N–N | `HR Manager` | Gán đơn vị chính (`IsPrimary = 1`), thêm phân công kiêm nhiệm (`IsPrimary = 0`), điều chỉnh hoặc kết thúc phân công trên `EmployeeDepartments`. |
| `UC09` | Quản lý hợp đồng lao động | `HR Manager` | Thêm mới/cập nhật hợp đồng trong `Contracts`; tự động kích hoạt Trigger `trg_Contracts_ValidateAndAudit`. |
| `UC10` | Chấm dứt hợp đồng & khóa quyền | `HR Manager` | Gọi Transaction `sp_Tx_TerminateEmployment` để thanh lý HĐ, kết thúc mọi phân công N–N, chuyển `Terminated`, khóa `UserAccounts` và `DENY CONNECT`. |
| `UC11` | Tra cứu & lọc nhân sự theo phạm vi | `Admin`, `HR Manager`, `Department Manager` | Gọi `sp_SearchEmployeesByScope` và `vw_EmployeeOverview_Scoped`; tự động lọc `EXISTS` chống trùng dòng và che `CitizenID`, `BaseSalary`, thu nhập với `role_dept_manager`. |
| `UC12` | Xem hồ sơ, kiêm nhiệm & thu nhập cá nhân | `Employee`, `HR Manager`, `Department Manager` | Xem thông tin chính chủ trên `vw_EmployeeOverview_Scoped`; `role_employee` và `role_hr` gọi `fn_CalcMonthlyTotalIncome` tính thu nhập định mức theo `MAX(AllowanceCoeff)`. |

---

#### 1.2.1.3. Biểu đồ luồng giao diện

##### Biểu đồ 1.5. Biểu đồ luồng giao diện MVC Server-Rendered EJS

Giao diện kế thừa trực tiếp bố cục thanh điều hướng (`views/layouts/app.ejs`) và bộ 4 trang chuẩn (`index`, `create`, `edit`, `show` cùng partial `_form.ejs`) từ dự án `projectQLNS`.

```mermaid
flowchart TD
    L["/login (auth/login.ejs)"] -- "POST /login thành công" --> H["/ (home.ejs - Trang chủ)"]
    L -- "Đăng nhập sai / bị DENY CONNECT" --> L

    H --> D1["/departments (index.ejs)"]
    D1 --> D2["/departments/create"]
    D1 --> D3["/departments/:id (show.ejs)"]
    D3 --> D4["/departments/:id/edit"]

    H --> E1["/employees (index.ejs + Form lọc SP)"]
    E1 --> E2["/employees/create"]
    E1 --> E3["/employees/:id (show.ejs)"]
    E3 --> E4["/employees/:id/edit"]
    E3 --> A1["/assignments (index/create/edit)"]

    H --> C1["/contracts (index.ejs)"]
    C1 --> C2["/contracts/create"]
    C1 --> C3["/contracts/:id (show.ejs)"]
    C3 --> C4["/contracts/:id/edit"]
    C3 --> C5["/contracts/:employeeId/terminate (TX)"]

    H --> P["/me (profile/me.ejs)"]

    H --> AD1["/admin/security (security.ejs)"]
    AD1 --> AD2["/admin/users/create (create_user.ejs)"]
    AD1 --> AD3["/admin/audit-logs (audit_logs.ejs)"]

    H -- "POST /logout (đóng ConnectionPool)" --> L
```

##### Bảng 1.2. Danh mục màn hình và tuyến đường (GET/POST thuần MVC)

| Nhóm màn hình | Đường dẫn (`GET` / `POST`) | Template EJS | Chức năng chính & vai trò sử dụng |
|---|---|---|---|
| Xác thực | `GET /login`, `POST /login`, `POST /logout` | `auth/login.ejs` | Đăng nhập bằng `SQL Login`, đóng `ConnectionPool` khi đăng xuất (cả 4 Role). |
| Trang chủ | `GET /` | `home.ejs` | Thống kê tổng quan nhân sự theo phạm vi quyền (cả 4 Role). |
| Phòng ban | `GET /departments`, `/create`, `/:id`, `/:id/edit`; `POST /departments/store`, `/:id/update` | `departments/{index,create,edit,show,_form}.ejs` | CRUD danh mục phòng ban kế thừa `projectQLNS` (`role_hr` CRUD; `role_admin`, `role_dept_manager` xem). |
| Nhân sự | `GET /employees`, `/create`, `/:id`, `/:id/edit`; `POST /employees/store`, `/:id/update` | `employees/{index,create,edit,show,_form}.ejs` | Tra cứu nhân sự qua `sp_SearchEmployeesByScope`, CRUD hồ sơ gốc (`role_hr` CRUD; `role_dept_manager` xem & lọc đơn vị mình). |
| Phân công N–N | `GET /assignments`, `/create`, `/:id/edit`; `POST /assignments/store`, `/:id/update` | `assignments/{index,create,edit,_form}.ejs` | Gán đơn vị chính, kiêm nhiệm nhiều phòng ban và kết thúc phân công (`role_hr`). |
| Hợp đồng | `GET /contracts`, `/create`, `/:id`, `/:id/edit`; `POST /contracts/store`, `/:id/update`, `/:employeeId/terminate` | `contracts/{index,create,edit,show,terminate,_form}.ejs` | CRUD hợp đồng (kích hoạt Trigger) và chấm dứt làm việc qua Transaction (`role_hr`). |
| Hồ sơ cá nhân | `GET /me` | `profile/me.ejs` | Xem thông tin cá nhân, các phòng ban đang công tác và thu nhập định mức (`role_employee`, `role_hr`, `role_dept_manager`). |
| Quản trị SQL | `GET /admin/security`, `/admin/users/create`, `/admin/audit-logs`; `POST /admin/users/store`, `/admin/users/:name/role` | `admin/{security,create_user,audit_logs}.ejs` | Quản trị `SQL Login`/`User`/`Role`, xem `sys.database_*` và đọc `AuditLogs` (`role_admin`). |

---

#### 1.2.1.4. Thiết kế CSDL quan hệ

##### a) Biểu đồ CSDL quan hệ (ERD – 7 bảng chuẩn 3NF)

**Cơ sở thiết kế và chuẩn hóa:**
- **Loại bỏ bảng `Roles` và `Permissions` giả lập** vì hệ thống quản lý vai trò và quyền hạn trực tiếp bằng cơ chế bảo mật nội tại của SQL Server (`CREATE ROLE`, `GRANT`, `DENY`, `sys.database_*`).
- **Tách `DepartmentID` và `PositionID` khỏi `Employees` để tạo bảng trung gian `EmployeeDepartments`**, giải quyết triệt để quan hệ nhiều–nhiều (1 nhân sự có thể công tác chính tại 1 đơn vị và kiêm nhiệm tại nhiều đơn vị khác với chức vụ độc lập).
- **Tránh khóa ngoại vòng tròn:** Bảng `Departments` không chứa `ManagerEmployeeID` trỏ ngược về `Employees`; phạm vi của `role_dept_manager` được xác định một chiều qua `UserAccounts` → `EmployeeDepartments (Status = 'Active')`.
- **Bổ sung `AuditLogs`** để Trigger `trg_Contracts_ValidateAndAudit` tự động ghi vết kiểm toán. CSDL đạt đúng **7 bảng chuẩn 3NF** (phù hợp khung **5–7 bảng** theo yêu cầu học phần).

##### Biểu đồ 1.6. Biểu đồ thực thể – liên kết (ERD 7 bảng)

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

##### b) Mô tả thuộc tính CSDL (7 bảng chi tiết)

**1. Bảng `Departments` – Danh mục phòng ban / khoa / đơn vị**

| STT | Tên thuộc tính | Kiểu dữ liệu | Khóa / Ràng buộc | Diễn giải |
|---|---|---|---|---|
| 1 | `DepartmentID` | `INT IDENTITY(1,1)` | `PRIMARY KEY` | Mã định danh tự tăng của phòng ban/đơn vị |
| 2 | `DepartmentCode` | `VARCHAR(20)` | `NOT NULL`, `UNIQUE` | Mã nghiệp vụ đơn vị (ví dụ: `CNTT`, `TCCB`) |
| 3 | `DepartmentName` | `NVARCHAR(100)` | `NOT NULL`, `UNIQUE` | Tên đầy đủ khoa/phòng/đơn vị |
| 4 | `Description` | `NVARCHAR(255)` | `NULL` | Mô tả chức năng, nhiệm vụ đơn vị |
| 5 | `PhoneNumber` | `VARCHAR(20)` | `NULL` | Số điện thoại liên hệ đơn vị |
| 6 | `Email` | `VARCHAR(100)` | `NULL` | Địa chỉ email liên hệ đơn vị |
| 7 | `Status` | `VARCHAR(20)` | `NOT NULL`, `DEFAULT 'Active'`, `CHECK IN ('Active', 'Inactive')` | Trạng thái hoạt động của đơn vị |

**2. Bảng `Positions` – Danh mục chức vụ và hệ số phụ cấp**

| STT | Tên thuộc tính | Kiểu dữ liệu | Khóa / Ràng buộc | Diễn giải |
|---|---|---|---|---|
| 1 | `PositionID` | `INT IDENTITY(1,1)` | `PRIMARY KEY` | Mã định danh tự tăng của chức vụ |
| 2 | `PositionCode` | `VARCHAR(20)` | `NOT NULL`, `UNIQUE` | Mã nghiệp vụ chức vụ (ví dụ: `TK`, `GV`, `CV`) |
| 3 | `PositionName` | `NVARCHAR(100)` | `NOT NULL`, `UNIQUE` | Tên chức vụ |
| 4 | `AllowanceCoeff` | `DECIMAL(5,2)` | `NOT NULL`, `DEFAULT 0`, `CHECK (AllowanceCoeff >= 0 AND AllowanceCoeff <= 5.0)` | Hệ số phụ cấp chức vụ (dùng trong `fn_CalcMonthlyTotalIncome`) |
| 5 | `Status` | `VARCHAR(20)` | `NOT NULL`, `DEFAULT 'Active'`, `CHECK IN ('Active', 'Inactive')` | Trạng thái sử dụng của chức vụ |

**3. Bảng `Employees` – Hồ sơ nhân sự gốc**

| STT | Tên thuộc tính | Kiểu dữ liệu | Khóa / Ràng buộc | Diễn giải |
|---|---|---|---|---|
| 1 | `EmployeeID` | `INT IDENTITY(1,1)` | `PRIMARY KEY` | Mã định danh tự tăng của nhân sự |
| 2 | `EmployeeCode` | `VARCHAR(20)` | `NOT NULL`, `UNIQUE` | Mã cán bộ/giảng viên (ví dụ: `NV001`) |
| 3 | `FullName` | `NVARCHAR(100)` | `NOT NULL` | Họ và tên đầy đủ |
| 4 | `Gender` | `NVARCHAR(10)` | `NULL`, `CHECK IN (N'Nam', N'Nữ', N'Khác')` | Giới tính |
| 5 | `DateOfBirth` | `DATE` | `NOT NULL` | Ngày sinh |
| 6 | `CitizenID` | `VARCHAR(20)` | `NOT NULL`, `UNIQUE` | Số CCCD (được che với `role_dept_manager` trong View) |
| 7 | `Email` | `VARCHAR(100)` | `NOT NULL`, `UNIQUE` | Email công vụ/liên hệ |
| 8 | `PhoneNumber` | `VARCHAR(20)` | `NULL` | Số điện thoại cá nhân |
| 9 | `Address` | `NVARCHAR(255)` | `NULL` | Địa chỉ liên hệ |
| 10 | `HireDate` | `DATE` | `NOT NULL`, `CHECK (DATEDIFF(YEAR, DateOfBirth, HireDate) >= 18)` | Ngày vào làm (ràng buộc đủ 18 tuổi) |
| 11 | `Status` | `VARCHAR(20)` | `NOT NULL`, `DEFAULT 'Active'`, `CHECK IN ('Active', 'OnLeave', 'Terminated')` | Trạng thái làm việc của nhân sự |

**4. Bảng `EmployeeDepartments` – Bảng trung gian N–N phân công chính và kiêm nhiệm**

| STT | Tên thuộc tính | Kiểu dữ liệu | Khóa / Ràng buộc | Diễn giải |
|---|---|---|---|---|
| 1 | `AssignmentID` | `INT IDENTITY(1,1)` | `PRIMARY KEY` | Mã định danh tự tăng của lần phân công |
| 2 | `EmployeeID` | `INT` | `NOT NULL`, `FK` → `Employees(EmployeeID)` | Nhân sự được phân công |
| 3 | `DepartmentID` | `INT` | `NOT NULL`, `FK` → `Departments(DepartmentID)` | Đơn vị/phòng ban công tác hoặc kiêm nhiệm |
| 4 | `PositionID` | `INT` | `NOT NULL`, `FK` → `Positions(PositionID)` | Chức vụ đảm nhiệm tại chính đơn vị đó |
| 5 | `IsPrimary` | `BIT` | `NOT NULL`, `DEFAULT 0` | `1`: đơn vị công tác chính; `0`: đơn vị kiêm nhiệm |
| 6 | `StartDate` | `DATE` | `NOT NULL` | Ngày bắt đầu phân công |
| 7 | `EndDate` | `DATE` | `NULL`, `CHECK (EndDate IS NULL OR EndDate >= StartDate)` | Ngày kết thúc phân công (`NULL` nếu đang hiệu lực không xác định hạn) |
| 8 | `Status` | `VARCHAR(20)` | `NOT NULL`, `DEFAULT 'Active'`, `CHECK IN ('Active', 'Ended')` | Trạng thái phân công |

> **Hai chỉ mục duy nhất có điều kiện (Filtered Unique Index) trên `EmployeeDepartments`:**
> - `UX_EmpDept_ActivePair`: `UNIQUE (EmployeeID, DepartmentID) WHERE Status = 'Active'` — ngăn trùng hai phân công đang hiệu lực của cùng một nhân sự tại cùng một phòng ban.
> - `UX_EmpDept_OnePrimary`: `UNIQUE (EmployeeID) WHERE IsPrimary = 1 AND Status = 'Active'` — đảm bảo mỗi nhân sự chỉ có tối đa một đơn vị công tác chính tại một thời điểm.

**5. Bảng `Contracts` – Hợp đồng lao động và lịch sử ký kết**

| STT | Tên thuộc tính | Kiểu dữ liệu | Khóa / Ràng buộc | Diễn giải |
|---|---|---|---|---|
| 1 | `ContractID` | `INT IDENTITY(1,1)` | `PRIMARY KEY` | Mã định danh tự tăng của hợp đồng |
| 2 | `ContractNumber` | `VARCHAR(30)` | `NOT NULL`, `UNIQUE` | Số hiệu hợp đồng lao động |
| 3 | `EmployeeID` | `INT` | `NOT NULL`, `FK` → `Employees(EmployeeID)` | Nhân sự ký hợp đồng |
| 4 | `ContractType` | `VARCHAR(20)` | `NOT NULL`, `CHECK IN ('Probation', 'FixedTerm', 'Indefinite')` | Loại hợp đồng (thử việc / xác định hạn / không xác định hạn) |
| 5 | `SignedDate` | `DATE` | `NOT NULL` | Ngày ký kết hợp đồng |
| 6 | `StartDate` | `DATE` | `NOT NULL` | Ngày bắt đầu có hiệu lực |
| 7 | `EndDate` | `DATE` | `NULL`, `CHECK (EndDate IS NULL OR EndDate >= StartDate)` | Ngày hết hạn (`NULL` nếu không thời hạn) |
| 8 | `BaseSalary` | `DECIMAL(18,2)` | `NOT NULL`, `CHECK (BaseSalary > 0)` | Mức lương cơ bản theo hợp đồng (che với `role_dept_manager`) |
| 9 | `Status` | `VARCHAR(20)` | `NOT NULL`, `DEFAULT 'Active'`, `CHECK IN ('Active', 'Expired', 'Terminated')` | Trạng thái hợp đồng |
| 10 | `Note` | `NVARCHAR(255)` | `NULL` | Ghi chú hợp đồng hoặc lý do thanh lý |

**6. Bảng `UserAccounts` – Ánh xạ SQL Database User với hồ sơ nhân sự**

| STT | Tên thuộc tính | Kiểu dữ liệu | Khóa / Ràng buộc | Diễn giải |
|---|---|---|---|---|
| 1 | `AccountID` | `INT IDENTITY(1,1)` | `PRIMARY KEY` | Mã định danh tự tăng của bản ghi ánh xạ |
| 2 | `SqlUserName` | `SYSNAME` | `NOT NULL`, `UNIQUE` | Tên `Database User` trong SQL Server (khớp trực tiếp `USER_NAME()`) |
| 3 | `EmployeeID` | `INT` | `NULL`, `FK` → `Employees(EmployeeID)`, Filtered `UNIQUE WHERE EmployeeID IS NOT NULL` | Hồ sơ nhân sự gắn với tài khoản (`NULL` cho phép tài khoản kỹ thuật Admin) |
| 4 | `IsLocked` | `BIT` | `NOT NULL`, `DEFAULT 0` | Cờ khóa tài khoản (chuyển sang `1` khi chạy `sp_Tx_TerminateEmployment`) |
| 5 | `CreatedAt` | `DATETIME2` | `NOT NULL`, `DEFAULT SYSDATETIME()` | Thời điểm tạo ánh xạ tài khoản |
| 6 | `LastLoginAt` | `DATETIME2` | `NULL` | Thời điểm đăng nhập gần nhất |

**7. Bảng `AuditLogs` – Nhật ký kiểm toán biến động dữ liệu**

| STT | Tên thuộc tính | Kiểu dữ liệu | Khóa / Ràng buộc | Diễn giải |
|---|---|---|---|---|
| 1 | `LogID` | `BIGINT IDENTITY(1,1)` | `PRIMARY KEY` | Mã định danh tự tăng của bản ghi nhật ký |
| 2 | `TableName` | `VARCHAR(50)` | `NOT NULL` | Tên bảng phát sinh biến động (ví dụ: `'Contracts'`) |
| 3 | `RecordID` | `INT` | `NOT NULL` | Giá trị khóa chính của bản ghi bị thay đổi |
| 4 | `ActionType` | `VARCHAR(10)` | `NOT NULL`, `CHECK IN ('INSERT', 'UPDATE', 'DELETE')` | Loại thao tác DML |
| 5 | `OldData` | `NVARCHAR(MAX)` | `NULL` | Trạng thái dữ liệu trước khi thay đổi (chuỗi JSON gọn) |
| 6 | `NewData` | `NVARCHAR(MAX)` | `NULL` | Trạng thái dữ liệu sau khi thay đổi (chuỗi JSON gọn) |
| 7 | `ExecutedBySqlUser` | `SYSNAME` | `NOT NULL` | Danh tính SQL thực thi (`ORIGINAL_LOGIN()` / `USER_NAME()`) |
| 8 | `ExecutedAt` | `DATETIME2` | `NOT NULL`, `DEFAULT SYSDATETIME()` | Thời điểm Trigger ghi nhật ký |

*(Bảng `AuditLogs` cố ý không đặt khóa ngoại cứng tới `UserAccounts` để vẫn ghi nhận đầy đủ vết kiểm toán khi thao tác trực tiếp bằng tài khoản SQL trên SSMS).*

---

## CHƯƠNG 2. THIẾT KẾ PHÂN QUYỀN ỨNG DỤNG

### 2.1. Tổng quan về các mô hình phân quyền

*(Đang chờ hoàn thiện)*

### 2.2. Thiết kế phân quyền cho hệ thống

*(Đang chờ hoàn thiện)*

---

## CHƯƠNG 3. THIẾT KẾ CÁC ĐỐI TƯỢNG DỮ LIỆU ỨNG DỤNG

### 3.1. Xây dựng view

*(Đang chờ hoàn thiện)*

### 3.2. Xây dựng Stored Procedure

*(Đang chờ hoàn thiện)*

### 3.3. Xây dựng function

*(Đang chờ hoàn thiện)*

### 3.4. Xây dựng trigger

*(Đang chờ hoàn thiện)*

### 3.5. Xây dựng giao tác

*(Đang chờ hoàn thiện)*

### 3.6. Ứng dụng đối tượng dữ liệu

*(Đang chờ hoàn thiện)*
