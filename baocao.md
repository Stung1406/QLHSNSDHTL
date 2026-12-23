# BÁO CÁO BÀI TẬP LỚN

**HỌC PHẦN:** HỆ QUẢN TRỊ CƠ SỞ DỮ LIỆU  
**TRƯỜNG:** ĐẠI HỌC THỦY LỢI  

---

**THÔNG TIN CHUNG**

- **Tên đề tài:** Xây dựng hệ thống quản lý hồ sơ nhân sự, phân công phòng ban và hợp đồng lao động tại Trường Đại học Thủy lợi
- **Mã nhóm:** `<Điền mã nhóm>`
- **Mã lớp:** `<Điền mã lớp>`
- **Ca thực hành:** `<Điền ca thực hành>`
- **Giảng viên hướng dẫn:** `<Điền họ tên giảng viên>`
- **Tên tệp nộp theo quy chuẩn:** `<Mã nhóm_Mã lớp_Tên tệp>`

**Danh sách thành viên và phân công**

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

Trường Đại học Thủy lợi là một cơ sở giáo dục đại học công lập đa ngành với bộ máy tổ chức gồm nhiều đơn vị trực thuộc: các Khoa chuyên môn (như Khoa Công nghệ thông tin, Khoa Công trình, Khoa Kinh tế và Quản lý…), các Phòng chức năng (như Phòng Tổ chức cán bộ, Phòng Đào tạo, Phòng Tài chính – Kế toán…) cùng các Trung tâm và Viện nghiên cứu. Đội ngũ nhân sự của Nhà trường bao gồm giảng viên, cán bộ quản lý và chuyên viên với số lượng lớn, có quá trình công tác kéo dài nhiều năm và thường xuyên có biến động như tiếp nhận mới, điều chuyển, bổ nhiệm, kiêm nhiệm, gia hạn hợp đồng hoặc nghỉ việc. Hiện nay, nhiều nghiệp vụ liên quan đến hồ sơ nhân sự vẫn được theo dõi bằng giấy tờ và các bảng tính rời rạc do từng đơn vị tự lưu giữ. Cách làm này khiến thông tin bị phân tán, trùng lặp, dễ sai lệch giữa các đơn vị; việc tra cứu lịch sử công tác và lịch sử ký kết hợp đồng của một cán bộ mất nhiều thời gian; khó kiểm soát việc một người đang kiêm nhiệm ở những đơn vị nào; và đặc biệt tiềm ẩn nguy cơ lộ lọt các thông tin nhạy cảm như số căn cước công dân, mức lương và thu nhập của cán bộ. Vì vậy, Nhà trường cần một hệ thống tập trung để quản lý hồ sơ nhân sự, quản lý việc phân công công tác tại các phòng ban và quản lý hợp đồng lao động một cách thống nhất, chính xác và an toàn.

Đối tượng quản lý trung tâm của hệ thống là hồ sơ nhân sự. Mỗi cán bộ, giảng viên khi được tiếp nhận vào trường sẽ được lập một hồ sơ gốc gồm các thông tin: mã cán bộ, họ và tên, giới tính, ngày sinh, số căn cước công dân, địa chỉ email liên hệ, số điện thoại, địa chỉ liên hệ, ngày vào làm và trạng thái làm việc hiện tại (đang làm việc, đang tạm nghỉ hoặc đã nghỉ việc). Mã cán bộ, số căn cước công dân và email là những thông tin định danh nên không được phép trùng nhau giữa hai người. Người được tiếp nhận phải đủ 18 tuổi tính đến ngày vào làm. Hồ sơ nhân sự là tài liệu có giá trị lưu trữ lâu dài, vì vậy hệ thống không cho phép xóa hẳn một hồ sơ khỏi cơ sở dữ liệu; khi cán bộ nghỉ việc, hồ sơ chỉ được chuyển sang trạng thái đã nghỉ việc để vẫn giữ nguyên toàn bộ lịch sử công tác và lịch sử hợp đồng phục vụ công tác tra cứu, xác minh về sau. Hồ sơ gốc chỉ lưu thông tin cá nhân của cán bộ; việc cán bộ đang làm ở đơn vị nào, giữ chức vụ gì được quản lý riêng thông qua nghiệp vụ phân công công tác.

Bên cạnh hồ sơ nhân sự, hệ thống quản lý hai danh mục dùng chung là danh mục đơn vị và danh mục chức vụ. Danh mục đơn vị lưu thông tin của từng khoa, phòng, trung tâm gồm mã đơn vị, tên đơn vị, mô tả chức năng – nhiệm vụ, số điện thoại và email liên hệ của đơn vị; mã và tên đơn vị là duy nhất. Khi một đơn vị bị giải thể hoặc sáp nhập, đơn vị đó được chuyển sang trạng thái ngừng hoạt động thay vì bị xóa, nhằm bảo toàn lịch sử những cán bộ đã từng công tác tại đây. Danh mục chức vụ lưu các chức vụ được sử dụng trong Nhà trường như Trưởng khoa/phòng, Phó trưởng khoa/phòng, Giảng viên chính, Giảng viên, Chuyên viên…; mỗi chức vụ có mã, tên và một hệ số phụ cấp chức vụ nằm trong khoảng từ 0 đến 5. Hệ số phụ cấp này là căn cứ để xác định thu nhập định mức của cán bộ. Chức vụ không còn sử dụng cũng được chuyển sang trạng thái ngừng sử dụng chứ không bị xóa.

Đặc thù quan trọng nhất của bài toán là quan hệ công tác giữa cán bộ và các đơn vị không phải là quan hệ một – một. Trong thực tế, một cán bộ có một đơn vị công tác chính nhưng đồng thời có thể kiêm nhiệm tại một hoặc nhiều đơn vị khác, và ở mỗi đơn vị lại đảm nhận một chức vụ riêng. Ví dụ, một giảng viên có đơn vị công tác chính là Khoa Công nghệ thông tin với chức vụ Giảng viên, đồng thời kiêm nhiệm tại Phòng Đào tạo với chức vụ Phó trưởng phòng. Ngược lại, mỗi đơn vị cũng có nhiều cán bộ công tác chính và nhiều cán bộ kiêm nhiệm. Do đó, mỗi lần phân công công tác được ghi nhận thành một bản ghi riêng gồm: cán bộ được phân công, đơn vị công tác, chức vụ tại đơn vị đó, cho biết đây là đơn vị chính hay đơn vị kiêm nhiệm, ngày bắt đầu, ngày kết thúc (có thể để trống nếu chưa xác định) và trạng thái của phân công (đang hiệu lực hoặc đã kết thúc). Nghiệp vụ phân công phải tuân thủ các quy tắc: tại một thời điểm, mỗi cán bộ chỉ có tối đa một đơn vị công tác chính đang hiệu lực; một cán bộ không được có hai phân công cùng đang hiệu lực tại cùng một đơn vị; ngày kết thúc (nếu có) không được trước ngày bắt đầu. Khi cán bộ thôi kiêm nhiệm hoặc được điều chuyển, phân công cũ được chuyển sang trạng thái đã kết thúc và phân công mới được lập, nhờ đó Nhà trường có thể truy vết đầy đủ quá trình công tác của từng cán bộ qua các đơn vị.

Nghiệp vụ thứ ba là quản lý hợp đồng lao động. Trong suốt quá trình công tác, mỗi cán bộ có thể ký nhiều hợp đồng nối tiếp nhau, thường bắt đầu bằng hợp đồng thử việc, sau đó là hợp đồng xác định thời hạn và cuối cùng có thể là hợp đồng không xác định thời hạn. Mỗi hợp đồng gồm số hiệu hợp đồng (duy nhất), cán bộ ký hợp đồng, loại hợp đồng, ngày ký, ngày bắt đầu có hiệu lực, ngày hết hạn (để trống với hợp đồng không xác định thời hạn), mức lương cơ bản thỏa thuận, trạng thái hợp đồng (đang hiệu lực, đã hết hạn hoặc đã chấm dứt) và ghi chú (ví dụ lý do thanh lý). Mức lương cơ bản phải lớn hơn 0 và ngày hết hạn không được trước ngày bắt đầu. Hệ thống phải bảo đảm hai quy tắc nghiệp vụ cốt lõi: không được ký hợp đồng mới cho người đã nghỉ việc, và một cán bộ không được có hai hợp đồng cùng đang hiệu lực mà thời gian hiệu lực chồng lấn lên nhau. Các quy tắc này phải được kiểm tra tự động mỗi khi thêm mới hoặc cập nhật hợp đồng, bất kể thao tác được thực hiện từ ứng dụng hay trực tiếp trên cơ sở dữ liệu. Vì hợp đồng gắn liền với quyền lợi tài chính của cán bộ, mọi lần thêm mới hoặc thay đổi hợp đồng đều phải được tự động ghi lại vào nhật ký kiểm toán, cho biết bản ghi nào bị tác động, loại thao tác, dữ liệu trước và sau khi thay đổi, tài khoản đã thực hiện và thời điểm thực hiện. Nhật ký này là bằng chứng phục vụ thanh tra, kiểm tra nên không một người dùng nào, kể cả người quản trị hệ thống, được phép tự ý thêm, sửa hay xóa nội dung nhật ký; người quản trị chỉ có quyền xem.

Từ thông tin hợp đồng và phân công, hệ thống cung cấp thông tin thu nhập định mức hằng tháng của từng cán bộ. Thu nhập định mức được xác định bằng mức lương cơ bản của hợp đồng đang hiệu lực nhân với tổng của 1 và hệ số phụ cấp chức vụ cao nhất trong số các chức vụ mà cán bộ đang đảm nhiệm ở tất cả các đơn vị. Nhà trường áp dụng nguyên tắc chỉ hưởng phụ cấp của chức vụ cao nhất, nghĩa là việc kiêm nhiệm nhiều đơn vị không làm phụ cấp bị cộng dồn. Trường hợp cán bộ không có hợp đồng đang hiệu lực thì không phát sinh thu nhập định mức. Đây là con số mang tính tham chiếu phục vụ tra cứu, không thay thế cho nghiệp vụ tính lương chi tiết hằng tháng.

Một quy trình đặc biệt quan trọng là quy trình chấm dứt làm việc khi cán bộ nghỉ việc, nghỉ hưu hoặc chấm dứt hợp đồng. Khi đó, cán bộ quản lý nhân sự chọn cán bộ cần xử lý, nhập ngày nghỉ và lý do. Hệ thống phải thực hiện đồng thời một chuỗi công việc: thanh lý hợp đồng đang hiệu lực, kết thúc toàn bộ các phân công công tác đang hiệu lực ở mọi đơn vị (cả đơn vị chính lẫn các đơn vị kiêm nhiệm), chuyển trạng thái hồ sơ sang đã nghỉ việc, khóa tài khoản đăng nhập của cán bộ (nếu có) và thu hồi quyền kết nối vào hệ thống. Chuỗi công việc này phải được thực hiện theo nguyên tắc "tất cả hoặc không có gì": nếu bất kỳ bước nào gặp lỗi thì toàn bộ các bước đã làm phải được hủy bỏ, đưa dữ liệu về đúng trạng thái ban đầu. Nguyên tắc này giúp tránh các tình huống sai lệch như hợp đồng đã thanh lý nhưng cán bộ vẫn còn đăng nhập được, hoặc cán bộ đã nghỉ việc nhưng vẫn còn giữ quyền quản lý tại một đơn vị kiêm nhiệm. Trong lúc xử lý, hồ sơ của cán bộ đó cũng phải được khóa lại để tránh việc hai người cùng thao tác trên một hồ sơ gây xung đột dữ liệu.

Do hồ sơ nhân sự chứa nhiều thông tin nhạy cảm, yêu cầu về bảo mật và phân quyền được đặt lên hàng đầu. Mỗi người dùng được cấp một tài khoản đăng nhập riêng gắn với đúng một vai trò, và tài khoản của cán bộ được liên kết với hồ sơ nhân sự của chính người đó (riêng tài khoản quản trị kỹ thuật có thể không gắn với hồ sơ nào). Hệ thống phục vụ bốn nhóm người dùng với phạm vi dữ liệu khác nhau. Nhóm thứ nhất là người quản trị hệ thống (Administrator), chịu trách nhiệm tạo tài khoản đăng nhập, gán hoặc thay đổi vai trò cho người dùng, xem bảng tổng hợp quyền hạn thực tế của từng vai trò và xem nhật ký kiểm toán; người quản trị được xem thông tin tổng quan về nhân sự toàn trường nhưng không được xem mức lương và thu nhập, đồng thời không được can thiệp vào nghiệp vụ nhân sự. Nhóm thứ hai là cán bộ quản lý nhân sự thuộc Phòng Tổ chức cán bộ (HR Manager), có quyền quản lý danh mục đơn vị, danh mục chức vụ, hồ sơ nhân sự, phân công công tác, kiêm nhiệm và hợp đồng lao động trên phạm vi toàn trường, đồng thời là người duy nhất được thực hiện quy trình chấm dứt làm việc; tuy vậy, cán bộ quản lý nhân sự cũng không được xóa hẳn dữ liệu và không được truy cập trực tiếp vào nhật ký kiểm toán. Nhóm thứ ba là trưởng đơn vị (Department Manager), chỉ được tra cứu và theo dõi những cán bộ đang công tác hoặc kiêm nhiệm tại các đơn vị mà bản thân trưởng đơn vị đang công tác; khi xem danh sách, các thông tin nhạy cảm như số căn cước công dân, mức lương cơ bản và thu nhập định mức của cán bộ khác phải bị che đi, và một cán bộ thuộc nhiều đơn vị do mình quản lý chỉ được hiển thị một lần. Nhóm thứ tư là nhân viên (Employee), chỉ được xem thông tin của chính mình bao gồm hồ sơ cá nhân, các đơn vị đang công tác hoặc kiêm nhiệm, trạng thái hợp đồng hiện hành và thu nhập định mức của bản thân. Các quy tắc phân quyền này không chỉ được thể hiện ở giao diện mà phải được thực thi ngay tại hệ quản trị cơ sở dữ liệu SQL Server: mỗi phiên làm việc kết nối tới cơ sở dữ liệu bằng chính tài khoản của người dùng, nhờ đó dù người dùng thao tác qua ứng dụng web hay đăng nhập trực tiếp bằng công cụ quản trị cơ sở dữ liệu thì đều chỉ thấy và chỉ làm được đúng những gì vai trò của mình cho phép. Khi người dùng cố tình truy cập vào chức năng hoặc dữ liệu vượt quá quyền hạn, hệ thống từ chối và hiển thị thông báo lỗi tương ứng; tài khoản đã bị khóa do nghỉ việc sẽ không thể đăng nhập lại.

Trên cơ sở các nghiệp vụ nêu trên, phạm vi chức năng của hệ thống bao gồm: đăng nhập và đăng xuất bằng tài khoản riêng của từng người dùng; trang chủ hiển thị số liệu tổng quan về nhân sự phù hợp với phạm vi quyền của người đang đăng nhập; quản lý danh mục đơn vị (xem, thêm mới, chỉnh sửa, chuyển trạng thái ngừng hoạt động); quản lý hồ sơ nhân sự (tra cứu, lọc theo đơn vị và chức vụ kể cả kiêm nhiệm, thêm mới, cập nhật); quản lý phân công công tác và kiêm nhiệm (gán đơn vị chính, thêm hoặc điều chỉnh phân công kiêm nhiệm, kết thúc phân công); quản lý hợp đồng lao động (xem, thêm mới, cập nhật hợp đồng có kiểm tra quy tắc và ghi nhật ký tự động); thực hiện quy trình chấm dứt làm việc kèm thu hồi quyền truy cập; xem hồ sơ cá nhân, các đơn vị đang công tác và thu nhập định mức của bản thân; quản trị tài khoản người dùng và vai trò, xem bảng tổng hợp quyền hạn và xem nhật ký kiểm toán. Để hệ thống tập trung vào đúng trọng tâm là quản lý hồ sơ, phân công và hợp đồng gắn với cơ chế bảo mật của hệ quản trị cơ sở dữ liệu, các nghiệp vụ sau được xác định nằm ngoài phạm vi: quản lý tuyển dụng; chấm công; tính lương chi tiết hằng tháng, thuế thu nhập cá nhân và bảo hiểm xã hội; cho phép người dùng tự đăng ký tài khoản; và việc một người dùng đồng thời mang nhiều vai trò. Với phạm vi như vậy, hệ thống hướng tới mục tiêu giúp Nhà trường lưu trữ tập trung và nhất quán toàn bộ hồ sơ nhân sự, phản ánh đúng thực tế kiêm nhiệm nhiều đơn vị, bảo đảm tính toàn vẹn của lịch sử hợp đồng, có khả năng truy vết mọi thay đổi quan trọng và bảo vệ chặt chẽ thông tin nhạy cảm của cán bộ, giảng viên.

---

### 1.2. Phân tích và thiết kế hệ thống

#### 1.2.1.1. Biểu đồ swimlane/ biểu đồ hoạt động mô tả các luồng nghiệp vụ chính

**Biểu đồ 1.1. Luồng tiếp nhận hồ sơ nhân sự, phân công phòng ban (N–N) và ký hợp đồng lao động**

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

**Biểu đồ 1.2. Luồng chấm dứt hợp đồng lao động và thu hồi quyền truy cập nguyên tử**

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

**Biểu đồ 1.3. Luồng đăng nhập bằng SQL Login và tra cứu dữ liệu theo phân quyền SQL Server**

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

**Biểu đồ 1.4. Biểu đồ ca sử dụng tổng quát của hệ thống**

```plantuml
@startuml
title Biểu đồ 1.4: Biểu đồ ca sử dụng tổng quát của hệ thống
left to right direction
skinparam shadowing false
skinparam linetype polyline
skinparam nodesep 45
skinparam ranksep 110
skinparam defaultFontName Arial
skinparam defaultFontSize 12
skinparam usecase {
  BackgroundColor #FFFFFF
  BorderColor #000000
  ArrowColor #000000
}
skinparam actor {
  BackgroundColor #FFFFFF
  BorderColor #000000
}
skinparam rectangle {
  BorderColor #000000
  BackgroundColor #FFFFFF
}

' ================= TÁC NHÂN BÊN TRÁI =================
actor "Employee" as Emp
actor "Department Manager" as Mgr
actor "Administrator" as Admin

rectangle " " {
  ' ----- Ca sử dụng phía trái -----
  usecase "Xem trang chủ" as Home
  usecase "Xem hồ sơ\ncá nhân" as Profile
  usecase "Xem đơn vị\ncông tác/kiêm nhiệm" as ProfDept
  usecase "Xem trạng thái\nhợp đồng" as ProfContract
  usecase "Xem thu nhập\nđịnh mức" as ProfIncome
  usecase "Tra cứu/lọc\nnhân sự" as Search
  usecase "Theo đơn vị" as ByDept
  usecase "Theo chức vụ" as ByPos
  usecase "Theo từ khóa" as ByKey
  usecase "Quản lý tài khoản\nvà vai trò" as Account
  usecase "Tạo tài khoản" as AccAdd
  usecase "Gán/đổi vai trò" as AccRole
  usecase "Xem ma trận\nphân quyền" as Matrix
  usecase "Xem nhật ký\nkiểm toán" as Audit

  ' ----- Trung tâm -----
  usecase "Đăng nhập" as Login
  usecase "Đăng xuất" as Logout

  ' ----- Ca sử dụng phía phải -----
  usecase "Quản lý\nphòng ban" as Dept
  usecase "Thêm" as DeptAdd
  usecase "Sửa" as DeptEdit
  usecase "Ngừng\nhoạt động" as DeptOff
  usecase "Quản lý\nhồ sơ nhân sự" as EmpMgmt
  usecase "Thêm" as EmpAdd
  usecase "Sửa" as EmpEdit
  usecase "Xem chi tiết" as EmpView
  usecase "Quản lý phân công\nkiêm nhiệm" as Assign
  usecase "Gán đơn vị chính" as AsgPrimary
  usecase "Thêm kiêm nhiệm" as AsgAdd
  usecase "Kết thúc\nphân công" as AsgEnd
  usecase "Quản lý\nhợp đồng lao động" as Contract
  usecase "Thêm hợp đồng" as CtAdd
  usecase "Sửa hợp đồng" as CtEdit
  usecase "Chấm dứt làm việc\nvà khóa tài khoản" as CtTerminate
}

' ================= TÁC NHÂN BÊN PHẢI =================
actor "HR Manager" as HR

' ----- Kế thừa tác nhân -----
Emp <|- Mgr
Mgr <|-- HR

' ----- Liên kết tác nhân bên trái -----
Emp --> Home
Emp --> Profile
Mgr --> Search
Admin --> Home
Admin --> Search
Admin --> Account
Admin --> Matrix
Admin --> Audit

' ----- <<extend>> phía trái -----
Profile <.. ProfDept : <<extend>>
Profile <.. ProfContract : <<extend>>
Profile <.. ProfIncome : <<extend>>
Search <.. ByDept : <<extend>>
Search <.. ByPos : <<extend>>
Search <.. ByKey : <<extend>>
Account <.. AccAdd : <<extend>>
Account <.. AccRole : <<extend>>

' ----- <<include>> Đăng nhập (phía trái) -----
Home ...> Login : <<include>>
Profile ...> Login : <<include>>
Search ...> Login : <<include>>
Account ...> Login : <<include>>
Matrix ...> Login : <<include>>
Audit ...> Login : <<include>>
Logout .> Login : <<extend>>

' ----- <<include>> Đăng nhập (phía phải) -----
Login <... Dept : <<include>>
Login <... EmpMgmt : <<include>>
Login <... Assign : <<include>>
Login <... Contract : <<include>>

' ----- <<extend>> phía phải -----
DeptAdd ..> Dept : <<extend>>
DeptEdit ..> Dept : <<extend>>
DeptOff ..> Dept : <<extend>>
EmpAdd ..> EmpMgmt : <<extend>>
EmpEdit ..> EmpMgmt : <<extend>>
EmpView ..> EmpMgmt : <<extend>>
AsgPrimary ..> Assign : <<extend>>
AsgAdd ..> Assign : <<extend>>
AsgEnd ..> Assign : <<extend>>
CtAdd ..> Contract : <<extend>>
CtEdit ..> Contract : <<extend>>
CtTerminate ..> Contract : <<extend>>

' ----- Liên kết tác nhân bên phải -----
Dept <-- HR
EmpMgmt <-- HR
Assign <-- HR
Contract <-- HR
@enduml
```

**Bảng 1.1. Đặc tả danh mục ca sử dụng**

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

**Biểu đồ 1.5. Biểu đồ luồng giao diện MVC Server-Rendered EJS**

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

**Bảng 1.2. Danh mục màn hình và tuyến đường (GET/POST thuần MVC)**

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

**a) Biểu đồ CSDL quan hệ**

**Cơ sở thiết kế và chuẩn hóa:**
- **Loại bỏ bảng `Roles` và `Permissions` giả lập** vì hệ thống quản lý vai trò và quyền hạn trực tiếp bằng cơ chế bảo mật nội tại của SQL Server (`CREATE ROLE`, `GRANT`, `DENY`, `sys.database_*`).
- **Tách `DepartmentID` và `PositionID` khỏi `Employees` để tạo bảng trung gian `EmployeeDepartments`**, giải quyết triệt để quan hệ nhiều–nhiều (1 nhân sự có thể công tác chính tại 1 đơn vị và kiêm nhiệm tại nhiều đơn vị khác với chức vụ độc lập).
- **Tránh khóa ngoại vòng tròn:** Bảng `Departments` không chứa `ManagerEmployeeID` trỏ ngược về `Employees`; phạm vi của `role_dept_manager` được xác định một chiều qua `UserAccounts` → `EmployeeDepartments (Status = 'Active')`.
- **Bổ sung `AuditLogs`** để Trigger `trg_Contracts_ValidateAndAudit` tự động ghi vết kiểm toán. CSDL đạt đúng **7 bảng chuẩn 3NF** (phù hợp khung **5–7 bảng** theo yêu cầu học phần).

**Biểu đồ 1.6. Biểu đồ thực thể – liên kết (ERD 7 bảng)**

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

**b) Mô tả thuộc tính CSDL**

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

Trong các hệ thống thông tin quản lý nói chung và hệ thống quản lý hồ sơ nhân sự nói riêng, dữ liệu thường chứa nhiều thông tin nhạy cảm mang tính cá nhân và tài chính (số căn cước công dân, mức lương cơ bản, thu nhập định mức, lịch sử hợp đồng lao động, nhật ký thay đổi dữ liệu). Do đó, bảo mật dữ liệu là yêu cầu bắt buộc và được triển khai thông qua hai cơ chế nối tiếp nhau:

- **Xác thực (Authentication):** Quá trình xác minh danh tính thực sự của người dùng trước khi cho phép truy cập hệ thống (ví dụ kiểm tra cặp tên đăng nhập và mật khẩu).
- **Ủy quyền / Phân quyền (Authorization):** Quá trình xác định chủ thể đã được xác thực được phép thực hiện thao tác nào (`SELECT`, `INSERT`, `UPDATE`, `DELETE`, `EXECUTE`) trên những đối tượng dữ liệu nào và trong phạm vi dòng/cột nào.

Một thiết kế phân quyền tốt phải tuân thủ hai nguyên tắc bảo mật nền tảng: **Nguyên tắc đặc quyền tối thiểu (Principle of Least Privilege)** — mỗi tài khoản chỉ được cấp đúng tập quyền nhỏ nhất đủ để hoàn thành nhiệm vụ, và **Nguyên tắc phân tách trách nhiệm (Separation of Duties)** — tách bạch quyền quản trị kỹ thuật hệ thống với quyền nghiệp vụ và quyền kiểm toán để ngăn ngừa gian lận hoặc sửa đổi dấu vết.

Nếu việc kiểm tra phân quyền chỉ đặt ở giao diện hoặc mã nguồn ứng dụng Web (ví dụ ứng dụng luôn kết nối CSDL bằng một tài khoản duy nhất có quyền cao như `sa` hoặc `db_owner`, còn việc ẩn/hiện nút bấm hay lọc dữ liệu do code tầng ứng dụng tự quyết định), hệ thống sẽ tồn tại rủi ro lớn: chỉ cần một lỗ hổng ở tầng ứng dụng hoặc một người dùng kết nối trực tiếp vào CSDL qua công cụ quản trị (như SSMS), toàn bộ rào cản phân quyền sẽ bị vô hiệu hóa. Vì vậy, phân quyền cần được thực thi trực tiếp tại **Hệ quản trị CSDL (DBMS)** để đảm bảo tính nhất quán trên mọi kênh truy cập.

**Các mô hình điều khiển truy cập phổ biến:**

- **DAC (Discretionary Access Control – Điều khiển truy cập tùy ý):** Quyền truy cập được cấp hoặc thu hồi trực tiếp từ chủ sở hữu đối tượng cho từng người dùng hoặc nhóm người dùng thông qua các câu lệnh ngôn ngữ điều khiển dữ liệu DCL (`GRANT`, `REVOKE`, `DENY`). Mô hình này đơn giản, linh hoạt ở quy mô nhỏ nhưng khó bảo trì và dễ phát sinh cấp quyền dư thừa khi số lượng người dùng và bảng dữ liệu tăng lên.
- **MAC (Mandatory Access Control – Điều khiển truy cập bắt buộc):** Hệ thống áp đặt chính sách bảo mật cố định dựa trên nhãn phân loại độ mật của dữ liệu và mức độ tin cậy của chủ thể. Người dùng không thể tự ý chia sẻ hoặc chuyển tiếp quyền. MAC có mức độ an toàn rất cao nhưng cứng nhắc và ít linh hoạt với các hệ thống quản lý hành chính – doanh nghiệp thông thường.
- **RBAC (Role-Based Access Control – Điều khiển truy cập dựa trên vai trò):** Quyền hạn không gán rời rạc cho từng cá nhân mà được gom vào các **Vai trò (Role)** tương ứng với chức trách trong tổ chức (Quản trị hệ thống, Cán bộ nhân sự, Trưởng đơn vị, Nhân viên). Người dùng được gán vào vai trò phù hợp và thừa hưởng toàn bộ tập quyền của vai trò đó. Khi thay đổi công việc, quản trị viên chỉ cần đổi vai trò của người dùng mà không phải cấp lại từng quyền lẻ.
- **Kiểm soát mức dòng và mức cột (Row-Level & Column-Level Security – Data Scope):** Là lớp bảo vệ chi tiết bổ sung cho RBAC/DAC, cho phép giới hạn **dòng dữ liệu** mà người dùng được thấy theo ngữ cảnh danh tính (ví dụ chỉ xem nhân sự thuộc đơn vị mình hoặc chỉ xem bản ghi của chính mình) và **che giấu các cột nhạy cảm** (như `CitizenID`, `BaseSalary`, thu nhập) ngay cả khi nhiều vai trò cùng đọc chung một đối tượng.

**Bảng 2.1. So sánh các mô hình điều khiển truy cập**

| Mô hình | Cơ chế gán quyền | Ưu điểm nổi bật | Hạn chế | Mức độ áp dụng trong hệ thống |
|---|---|---|---|---|
| **DAC** | Cấp/thu hồi trực tiếp bằng `GRANT` / `REVOKE` / `DENY` trên từng đối tượng | Triển khai trực tiếp bằng DCL chuẩn SQL, kiểm soát chi tiết từng thao tác | Khó quản trị nếu gán trực tiếp cho từng người dùng lẻ | Áp dụng kết hợp để gán tập lệnh `GRANT`/`DENY` cho các Role |
| **MAC** | Đối chiếu nhãn bảo mật cố định giữa chủ thể và dữ liệu | Mức an toàn cao nhất, chống rò rỉ quyền tùy tiện | Cứng nhắc, phức tạp khi áp dụng cho nghiệp vụ quản lý thông thường | Không áp dụng nguyên bản; tham khảo tinh thần áp đặt chính sách bắt buộc tại CSDL |
| **RBAC** | Gom quyền vào `Role`, gán người dùng vào `Role` | Quản trị tập trung, dễ mở rộng, khớp cơ cấu tổ chức, dễ kiểm toán | Chưa tự động tách biệt phạm vi dữ liệu giữa hai người dùng cùng vai trò (ví dụ 2 trưởng khoa khác nhau) | **Mô hình xương sống** với 4 `DATABASE ROLE` thật trong SQL Server |
| **Row / Column-Level Security** | Lọc dòng và che cột động dựa trên danh tính phiên (`USER_NAME()`, `IS_ROLEMEMBER()`) | Giải quyết triệt để phân quyền theo phạm vi đơn vị/cá nhân và bảo vệ cột nhạy cảm | Cần thiết kế truy vấn cẩn thận để tránh sai lệch hoặc trùng dòng | **Áp dụng trực tiếp** trong `vw_EmployeeOverview_Scoped` và `sp_SearchEmployeesByScope` |

**Kiến trúc bảo mật phân cấp của Microsoft SQL Server:**

Microsoft SQL Server tổ chức hệ thống bảo mật theo ba thành phần cốt lõi: **Principals** (chủ thể được cấp quyền gồm `Server Login`, `Database User`, `Database Role`), **Securables** (tài nguyên cần bảo vệ gồm Server, Database, Schema, Table, View, Stored Procedure, Function) và **Permissions** (các quyền thao tác được điều khiển bằng `GRANT`, `REVOKE`, `DENY`). Luồng kiểm tra quyền diễn ra theo thứ tự phân cấp:

> `Server Login` (xác thực ở mức máy chủ) → `Database User` (ánh xạ vào CSDL cụ thể) → `Database Role` (thừa hưởng quyền theo vai trò) → `Object Permission (GRANT / DENY)` (quyền mức đối tượng) → `Row/Column Filtering` (lọc dòng và che cột theo phạm vi dữ liệu).

Trong SQL Server, hai quy tắc kỹ thuật đặc biệt quan trọng cần nắm vững khi thiết kế bảo mật:
1. **Quy tắc ưu tiên của `DENY`:** Nếu một chủ thể vừa được `GRANT` vừa bị `DENY` cùng một quyền (trực tiếp hoặc gián tiếp qua Role), lệnh **`DENY` luôn có độ ưu tiên cao hơn** và sẽ chặn hoàn toàn thao tác đó (trả về mã lỗi `229 – permission denied`).
2. **Cơ chế Chuỗi sở hữu (Ownership Chaining):** Khi một đối tượng như View, Stored Procedure hoặc Trigger cùng thuộc một chủ sở hữu (ví dụ schema `dbo`) với bảng nền mà nó truy cập, SQL Server cho phép người dùng thực thi đối tượng đó mà không cần cấp quyền trực tiếp trên bảng nền. Nhờ cơ chế này, hệ thống có thể **`DENY` hoàn toàn bảng gốc** đối với nhân viên hoặc trưởng đơn vị, buộc họ đi qua View/Stored Procedure đã lọc phạm vi, đồng thời cho phép Trigger tự động ghi nhật ký vào `AuditLogs` dù người gọi bị cấm truy cập trực tiếp bảng `AuditLogs`.

**Định hướng lựa chọn mô hình cho hệ thống:** Hệ thống quản lý hồ sơ nhân sự, phân công phòng ban và hợp đồng lao động tại Trường Đại học Thủy lợi áp dụng mô hình kết hợp **RBAC + DAC + Kiểm soát phạm vi mức dòng/cột (Data Scope)** thực thi 100% tại Microsoft SQL Server, không xây dựng bảng quyền giả lập ở tầng ứng dụng.

---

### 2.2. Thiết kế phân quyền cho hệ thống

**Kiến trúc thực thi phân quyền đồng nhất giữa Ứng dụng Web và SSMS:**

Hệ thống áp dụng nguyên tắc **"mỗi người dùng là một `SQL Server Login` và `Database User` thật"**. Ứng dụng ExpressJS tuyệt đối không sử dụng tài khoản quyền cao dùng chung như `sa` hay `db_owner` để kết nối CSDL. Khi người dùng đăng nhập qua biểu mẫu `/login`, máy chủ ứng dụng sử dụng chính tên đăng nhập và mật khẩu đó để mở một `ConnectionPool` riêng biệt (lưu ánh xạ `Map<sessionId, sql.ConnectionPool>` trên RAM và đóng ngay khi đăng xuất). Nhờ vậy, dù người dùng thao tác qua giao diện Web hay mở trực tiếp SQL Server Management Studio (SSMS) bằng cùng tài khoản đó, mọi truy vấn đều đi qua chung một bộ máy kiểm soát bảo mật của SQL Server.

**Biểu đồ 2.1. Kiến trúc thực thi phân quyền đồng nhất tại SQL Server**

```mermaid
flowchart TD
    UI["Giao diện Web (ExpressJS + EJS MVC)"] --> Auth["Kết nối mssql bằng chính SQL Login của phiên người dùng"]
    SSMS["Truy cập trực tiếp trên SSMS bằng SQL Login"] --> Engine["SQL Server Security Engine"]
    Auth --> Engine
    Engine --> CheckRole["Kiểm tra Database Role (role_admin / role_hr / role_dept_manager / role_employee)"]
    CheckRole --> DCL["Kiểm tra DCL: GRANT / DENY trên 7 Bảng gốc & 5 Đối tượng SQL Server"]
    DCL --> Scope["Lọc dòng EXISTS N-N & Che cột nhạy cảm theo USER_NAME() / IS_ROLEMEMBER()"]
    Scope --> Base["7 Bảng chuẩn 3NF + Trigger Validate & ghi AuditLogs (Ownership Chaining)"]
```

**Thiết kế 4 vai trò CSDL (`DATABASE ROLE`) theo nguyên tắc phân tách trách nhiệm:**

Bốn nhóm người dùng của bài toán được ánh xạ 1–1 thành bốn `DATABASE ROLE` thật trong SQL Server (tạo bằng lệnh `CREATE ROLE`):

1. **`role_admin` (Quản trị hệ thống):** Chịu trách nhiệm tạo `SQL Login` / `Database User`, ánh xạ tài khoản trong `UserAccounts`, gán hoặc thay đổi vai trò giữa 4 Role, xem ma trận quyền thực tế từ System Catalog (`sys.database_principals`, `sys.database_role_members`, `sys.database_permissions`), xem nhật ký kiểm toán `AuditLogs` (chỉ đọc) và xem tổng quan nhân sự toàn trường qua View (ẩn lương cơ bản và thu nhập định mức). Để bảo đảm đặc quyền tối thiểu, tài khoản quản trị chỉ được cấp quyền quản lý tài khoản cần thiết (`ALTER ANY LOGIN` ở mức Server, `ALTER ANY USER` và `ALTER ANY ROLE` ở mức Database), **không** cấp `sa` hay `sysadmin`, đồng thời bị **`DENY`** thao tác chỉnh sửa dữ liệu nghiệp vụ và bị **`DENY INSERT, UPDATE, DELETE`** trên `AuditLogs`.
2. **`role_hr` (Cán bộ quản lý nhân sự – Phòng Tổ chức cán bộ):** Vận hành toàn bộ nghiệp vụ nhân sự trên phạm vi toàn trường (`ALL`), bao gồm xem, thêm mới và cập nhật trên 5 bảng nghiệp vụ (`Departments`, `Positions`, `Employees`, `EmployeeDepartments`, `Contracts`), tra cứu qua View/Stored Procedure, tính thu nhập định mức qua Function và thực thi giao tác chấm dứt làm việc `sp_Tx_TerminateEmployment`. Để chống mất dữ liệu lịch sử và bảo toàn bằng chứng kiểm toán, `role_hr` bị **`DENY DELETE`** trên cả 5 bảng nghiệp vụ và bị **`DENY`** truy cập trực tiếp hai bảng `UserAccounts` và `AuditLogs`.
3. **`role_dept_manager` (Trưởng đơn vị – Khoa/Phòng):** Chỉ được đọc danh mục `Departments`, `Positions` và tra cứu nhân sự thuộc các đơn vị mà mình đang công tác `Active` thông qua `vw_EmployeeOverview_Scoped` và `sp_SearchEmployeesByScope`. Vai trò này bị **`DENY`** trực tiếp trên các bảng `Employees`, `EmployeeDepartments`, `Contracts`, `UserAccounts`, `AuditLogs`, bị **`DENY EXECUTE`** trên `fn_CalcMonthlyTotalIncome` và `sp_Tx_TerminateEmployment`, đồng thời bị **che trắng các cột `CitizenID`, `BaseSalary` và thu nhập định mức** trong kết quả trả về.
4. **`role_employee` (Nhân viên / Giảng viên):** Bị **`DENY` hoàn toàn cả 7 bảng gốc** và các Stored Procedure quản trị/tra cứu tập thể; chỉ được `GRANT SELECT` trên `vw_EmployeeOverview_Scoped` (tự động lọc đúng 1 dòng hồ sơ của chính `USER_NAME()`) và `GRANT EXECUTE` trên `fn_CalcMonthlyTotalIncome` để xem thu nhập định mức của bản thân.

**Bảng 2.2. Ma trận phân quyền chức năng và phạm vi dữ liệu**

| Chức năng | `role_admin` | `role_hr` | `role_dept_manager` | `role_employee` |
|---|---|---|---|---|
| Quản trị SQL Login / User & Gán Role | Toàn quyền (quyền tối thiểu) | Không | Không | Không |
| Xem ma trận quyền SQL (`sys.database_*`) | Có | Không | Không | Không |
| Xem nhật ký `AuditLogs` | Toàn hệ thống (Chỉ đọc) | Không | Không | Không |
| Thêm / Sửa / Xóa trực tiếp `AuditLogs` | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** |
| Quản lý danh mục phòng ban (`Departments`) | Xem | Toàn quyền (không xóa vật lý) | Xem | Không (chỉ xem qua View) |
| Xem hồ sơ nhân sự tổng quan | Toàn trường | Toàn trường (`ALL`) | Đơn vị mình (`EXISTS`, che `CitizenID`) | Cá nhân (`SELF`) |
| Thêm mới / Cập nhật hồ sơ nhân sự | Không | Có | Không | Không |
| Xóa vật lý hồ sơ nhân sự & hợp đồng | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** |
| Quản lý phân công / kiêm nhiệm N–N | Không | Toàn quyền (thêm/sửa/kết thúc) | Không | Không |
| Xem lương cơ bản & thu nhập định mức | Không (ẩn trong View) | Toàn trường | **Cấm / Ẩn trong View** | Cá nhân (`SELF`) |
| Thêm / Cập nhật hợp đồng lao động | Không | Có (Trigger kiểm tra & ghi Audit) | Không | Không |
| Chấm dứt hợp đồng & khóa tài khoản | Không | Có (qua Transaction) | Không | Không |

**Bảng 2.3. Ma trận phân quyền mức Bảng và 5 Đối tượng SQL Server (`GRANT` / `DENY`)**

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

*Ghi chú về cơ chế bảo mật nâng cao trên 2 đối tượng đặc thù:*
- **Trigger `trg_Contracts_ValidateAndAudit`:** Không cần cấp quyền `EXECUTE` riêng mà tự động kích hoạt khi `role_hr` thực hiện `INSERT`/`UPDATE` trên `Contracts` (kể cả khi được gọi gián tiếp từ `sp_Tx_TerminateEmployment`). Do Trigger và bảng `AuditLogs` cùng thuộc schema `dbo`, cơ chế **Ownership Chaining** cho phép Trigger ghi nhật ký vào `AuditLogs` bình thường trong khi `role_hr` vẫn bị `DENY` hoàn toàn mọi truy vấn trực tiếp vào `AuditLogs`.
- **Transaction `sp_Tx_TerminateEmployment`:** Giao tác cần cập nhật `UserAccounts.IsLocked = 1` và thực thi lệnh `DENY CONNECT TO [sql_user]` để khóa tức thì quyền đăng nhập của nhân sự nghỉ việc, trong khi `role_hr` không có quyền quản trị tài khoản SQL. Hệ thống xử lý bằng cơ chế ngữ cảnh thực thi tối thiểu (sử dụng mệnh đề `WITH EXECUTE AS` gắn với một tài khoản nội bộ không có quyền đăng nhập hoặc ký chứng chỉ *Certificate Signing* cho Stored Procedure) và bọc tên tài khoản bằng `QUOTENAME()` chống SQL Injection. Nhờ đó, `role_hr` chỉ có thể thu hồi quyền `CONNECT` thông qua đúng quy trình chấm dứt làm việc hợp lệ mà không thể tự ý khóa tài khoản bất kỳ.

**Thiết kế kiểm soát phạm vi dữ liệu mức dòng (Row-Level) và che cột nhạy cảm (Column-Level):**

Trong `vw_EmployeeOverview_Scoped` (đối tượng trung tâm mà `sp_SearchEmployeesByScope` cũng truy vấn trên đó), SQL Server xác định danh tính người đang thực thi bằng `USER_NAME()` và kiểm tra tư cách vai trò bằng `IS_ROLEMEMBER()`:

- **Phạm vi mức dòng (Row-Level Data Scope):**
  - `role_admin` và `role_hr`: phạm vi `ALL` (trả về toàn bộ hồ sơ nhân sự trong trường).
  - `role_employee`: phạm vi `SELF` (chỉ trả về đúng bản ghi có `ua.SqlUserName = USER_NAME()` và `ua.IsLocked = 0`).
  - `role_dept_manager`: phạm vi `DEPARTMENT` theo quan hệ nhiều–nhiều (N–N). Để tìm đủ cả nhân sự công tác chính lẫn nhân sự kiêm nhiệm tại bất kỳ đơn vị nào mà trưởng đơn vị đang công tác `Active` mà **không gây nhân bản dòng** khi một nhân sự cùng kiêm nhiệm nhiều đơn vị với trưởng đơn vị, truy vấn sử dụng mệnh đề `EXISTS` lồng trực tiếp:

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

- **Che cột nhạy cảm (Column-Level Masking):** Các cột nhạy cảm được xử lý bằng biểu thức `CASE` ngay trong định nghĩa View:
  - Cột `CitizenID`: chỉ hiển thị với `role_hr`, `role_admin` và chính chủ `role_employee`; trả về `NULL` (hoặc chuỗi che) đối với `role_dept_manager`.
  - Cột `BaseSalary` và `EstimatedTotalIncome` (tính từ `dbo.fn_CalcMonthlyTotalIncome(e.EmployeeID)`): chỉ hiển thị với `role_hr` và chính chủ `role_employee`; trả về `NULL` đối với `role_dept_manager` và `role_admin`.

**Kịch bản cài đặt phân quyền bằng T-SQL (`database/security/01_roles_logins_permissions.sql`):**

Toàn bộ cấu trúc phân quyền được mã hóa thành tệp script `.sql` có thể chạy lặp lại an toàn:

```sql
-- 1. Tạo 4 Database Roles thật trong SQL Server
CREATE ROLE role_admin;
CREATE ROLE role_hr;
CREATE ROLE role_dept_manager;
CREATE ROLE role_employee;
GO

-- 2. Phân quyền mức Bảng (DCL: GRANT / DENY)
-- role_admin: xem danh mục, quản trị UserAccounts, chỉ đọc AuditLogs, cấm bảng nghiệp vụ
GRANT SELECT ON dbo.Departments TO role_admin;
GRANT SELECT ON dbo.Positions TO role_admin;
GRANT SELECT, INSERT, UPDATE ON dbo.UserAccounts TO role_admin;
GRANT SELECT ON dbo.AuditLogs TO role_admin;
DENY INSERT, UPDATE, DELETE ON dbo.AuditLogs TO role_admin;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Employees TO role_admin;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.EmployeeDepartments TO role_admin;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Contracts TO role_admin;

-- role_hr: CRUD 5 bảng nghiệp vụ (cấm xóa vật lý), cấm trực tiếp UserAccounts & AuditLogs
GRANT SELECT, INSERT, UPDATE ON dbo.Departments TO role_hr;
GRANT SELECT, INSERT, UPDATE ON dbo.Positions TO role_hr;
GRANT SELECT, INSERT, UPDATE ON dbo.Employees TO role_hr;
GRANT SELECT, INSERT, UPDATE ON dbo.EmployeeDepartments TO role_hr;
GRANT SELECT, INSERT, UPDATE ON dbo.Contracts TO role_hr;
DENY DELETE ON dbo.Departments TO role_hr;
DENY DELETE ON dbo.Positions TO role_hr;
DENY DELETE ON dbo.Employees TO role_hr;
DENY DELETE ON dbo.EmployeeDepartments TO role_hr;
DENY DELETE ON dbo.Contracts TO role_hr;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.UserAccounts TO role_hr;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.AuditLogs TO role_hr;

-- role_dept_manager: chỉ đọc danh mục, cấm trực tiếp các bảng hồ sơ/hợp đồng/tài khoản/audit
GRANT SELECT ON dbo.Departments TO role_dept_manager;
GRANT SELECT ON dbo.Positions TO role_dept_manager;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Employees TO role_dept_manager;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.EmployeeDepartments TO role_dept_manager;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Contracts TO role_dept_manager;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.UserAccounts TO role_dept_manager;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.AuditLogs TO role_dept_manager;

-- role_employee: cấm hoàn toàn cả 7 bảng gốc
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Departments TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Positions TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Employees TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.EmployeeDepartments TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Contracts TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.UserAccounts TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.AuditLogs TO role_employee;
GO

-- 3. Phân quyền trên 5 Đối tượng SQL Server cốt lõi
GRANT SELECT ON dbo.vw_EmployeeOverview_Scoped TO role_admin, role_hr, role_dept_manager, role_employee;

GRANT EXECUTE ON dbo.sp_SearchEmployeesByScope TO role_hr, role_dept_manager;
DENY EXECUTE ON dbo.sp_SearchEmployeesByScope TO role_admin, role_employee;

GRANT EXECUTE ON dbo.fn_CalcMonthlyTotalIncome TO role_hr, role_employee;
DENY EXECUTE ON dbo.fn_CalcMonthlyTotalIncome TO role_admin, role_dept_manager;

GRANT EXECUTE ON dbo.sp_Tx_TerminateEmployment TO role_hr;
DENY EXECUTE ON dbo.sp_Tx_TerminateEmployment TO role_admin, role_dept_manager, role_employee;
GO

-- 4. Khởi tạo SQL Login, Database User và gán vào Database Role (minh họa)
CREATE LOGIN login_hr_01 WITH PASSWORD = N'Hr@2026!Strong', CHECK_POLICY = ON;
CREATE USER login_hr_01 FOR LOGIN login_hr_01;
ALTER ROLE role_hr ADD MEMBER login_hr_01;
GO
```

**Danh mục tài khoản kiểm thử và kịch bản xác minh phân quyền:**

Để kiểm chứng cơ chế phân quyền hoạt động nhất quán trên cả giao diện Web lẫn SSMS, hệ thống xây dựng sẵn 5 tài khoản `SQL Login` / `Database User` đại diện cho đầy đủ 4 vai trò cùng các tình huống kiêm nhiệm N–N:

**Bảng 2.4. Danh mục tài khoản SQL Login mẫu và kịch bản kiểm thử phân quyền**

| SQL Login / User | Database Role | Phân công mẫu (`EmployeeDepartments`) | Kịch bản kiểm thử bảo mật trọng tâm |
|---|---|---|---|
| `login_admin_01` | `role_admin` | Không gắn hồ sơ (hoặc Phòng Tổ chức – Cán bộ) | Tạo SQL Login/User mới, đổi Role, xem ma trận quyền từ `sys.database_*`, đọc `AuditLogs`; kiểm chứng bị lỗi `229` khi thử `DELETE FROM AuditLogs` hoặc `SELECT * FROM Contracts` |
| `login_hr_01` | `role_hr` | Chính: Phòng Tổ chức – Cán bộ | Thêm/sửa phòng ban, nhân sự, kiêm nhiệm, hợp đồng; kiểm chứng Trigger tự ghi `AuditLogs` dù `SELECT * FROM AuditLogs` báo lỗi `229`; kiểm chứng bị chặn `DELETE FROM Employees`; chạy `sp_Tx_TerminateEmployment` |
| `login_mgr_cntt` | `role_dept_manager` | Chính: Khoa Công nghệ thông tin | Truy vấn `vw_EmployeeOverview_Scoped` và `sp_SearchEmployeesByScope`: thấy đủ nhân sự Khoa CNTT (gồm cả người kiêm nhiệm), không trùng dòng, `CitizenID`/`BaseSalary`/thu nhập trả về `NULL`; bị lỗi `229` khi truy cập `Employees` hoặc `Contracts` |
| `login_emp_01` | `role_employee` | Chính: Khoa CNTT • **Kiêm nhiệm: Phòng Đào tạo** | Chỉ thấy đúng 1 dòng hồ sơ của mình trên `vw_EmployeeOverview_Scoped`, xem thu nhập định mức từ `fn_CalcMonthlyTotalIncome`; bị lỗi `229` khi truy vấn trực tiếp bất kỳ bảng nào trong 7 bảng gốc |
| `login_emp_02` | `role_employee` | Chính: Khoa Công trình | Kiểm thử chéo Data Scope (không thấy dữ liệu của `login_emp_01`) và kiểm thử luồng bị `DENY CONNECT` sau khi `login_hr_01` chấm dứt hợp đồng của `login_emp_02` |

Ngoài ra, màn hình quản trị bảo mật của `role_admin` (`/admin/security`) không đọc từ bảng cấu hình tĩnh mà truy vấn trực tiếp các bảng danh mục hệ thống (**System Catalog Views**) của SQL Server gồm `sys.database_principals`, `sys.database_role_members` và `sys.database_permissions` để hiển thị trung thực danh sách tài khoản, vai trò và ma trận `GRANT`/`DENY` đang có hiệu lực thực tế trong CSDL.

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
