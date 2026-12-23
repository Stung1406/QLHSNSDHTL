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

**Bối cảnh và mục tiêu xây dựng phần mềm**

Trường Đại học Thủy lợi có cơ cấu tổ chức gồm nhiều Khoa chuyên môn, Phòng chức năng, Trung tâm và Viện nghiên cứu với đội ngũ giảng viên, cán bộ quản lý và chuyên viên lớn, thường xuyên biến động về tiếp nhận, điều chuyển, kiêm nhiệm, ký kết hợp đồng và nghỉ việc. Việc theo dõi hồ sơ nhân sự rời rạc trên giấy tờ hoặc bảng tính tại từng đơn vị dễ gây trùng lặp, sai lệch dữ liệu, khó kiểm soát tình trạng một cán bộ kiêm nhiệm nhiều đơn vị và tiềm ẩn nguy cơ lộ lọt thông tin nhạy cảm (số căn cước công dân, mức lương, thu nhập).

Từ nhu cầu đó, đề tài hướng tới xây dựng **Phần mềm quản lý hồ sơ nhân sự, phân công phòng ban và hợp đồng lao động tại Trường Đại học Thủy lợi** trên nền tảng ứng dụng web kết nối trực tiếp Hệ quản trị CSDL SQL Server. Phần mềm tập trung giải quyết ba mục tiêu cốt lõi: (1) quản lý tập trung, nhất quán hồ sơ nhân sự gắn với đặc thù kiêm nhiệm nhiều đơn vị; (2) bảo đảm tính toàn vẹn, khả năng truy vết lịch sử công tác và lịch sử hợp đồng lao động; và (3) thực thi phân quyền, cô lập phạm vi dữ liệu và bảo vệ thông tin nhạy cảm ngay tại tầng cơ sở dữ liệu.

**Các nghiệp vụ cốt lõi và quy tắc dữ liệu của phần mềm**

Phần mềm được tổ chức xoay quanh năm nhóm nghiệp vụ liên kết chặt chẽ, làm cơ sở cho việc thiết kế luồng xử lý, cấu trúc dữ liệu, cơ chế phân quyền và các đối tượng dữ liệu ở các phần tiếp theo:

- **Quản lý hồ sơ nhân sự và danh mục dùng chung:** Phần mềm quản lý tập trung danh mục đơn vị (Khoa, Phòng, Trung tâm), danh mục chức vụ (kèm hệ số phụ cấp chức vụ) và hồ sơ gốc của từng cán bộ. Để bảo toàn lịch sử công tác và lịch sử hợp đồng phục vụ tra cứu, xác minh lâu dài, phần mềm áp dụng nguyên tắc **không xóa vật lý dữ liệu nghiệp vụ**; đơn vị ngừng hoạt động, chức vụ không còn sử dụng hoặc cán bộ nghỉ việc chỉ được chuyển trạng thái quản lý.
- **Quản lý phân công công tác và kiêm nhiệm nhiều đơn vị:** Khác với mô hình nhân sự đơn giản, một cán bộ tại Trường có thể công tác chính tại một đơn vị đồng thời kiêm nhiệm tại một hoặc nhiều đơn vị khác với chức vụ độc lập ở từng nơi. Do đó, thông tin phân công được tách khỏi hồ sơ gốc thành bản ghi quá trình công tác riêng, bảo đảm tại một thời điểm mỗi cán bộ có tối đa một đơn vị công tác chính đang hiệu lực và không bị trùng hai phân công hiệu lực trong cùng một đơn vị.
- **Quản lý hợp đồng lao động và kiểm toán tự động:** Mỗi cán bộ có thể ký nhiều hợp đồng nối tiếp nhau (thử việc, xác định thời hạn, không xác định thời hạn). Phần mềm bắt buộc kiểm soát tự động hai quy tắc trọng yếu: không ký hợp đồng mới cho cán bộ đã nghỉ việc và không tồn tại hai hợp đồng đang hiệu lực có thời gian chồng lấn của cùng một người. Đồng thời, mọi lần thêm mới hoặc cập nhật hợp đồng (dù thao tác từ giao diện phần mềm hay trực tiếp trên CSDL) đều phải được tự động ghi nhận vào nhật ký kiểm toán và không một người dùng nào được phép tự ý thêm, sửa hay xóa nội dung nhật ký này.
- **Xác định thu nhập định mức tham chiếu:** Từ hợp đồng đang hiệu lực và các phân công hiện hành, phần mềm tính toán và cung cấp mức thu nhập định mức hằng tháng bằng lương cơ bản nhân với tổng của 1 và **hệ số phụ cấp chức vụ cao nhất** trong tất cả các đơn vị mà cán bộ đang đảm nhiệm (không cộng dồn phụ cấp khi kiêm nhiệm).
- **Quy trình chấm dứt làm việc đồng bộ:** Khi cán bộ nghỉ việc hoặc chấm dứt hợp đồng, phần mềm cung cấp quy trình xử lý đồng thời: thanh lý hợp đồng đang hiệu lực, kết thúc toàn bộ phân công ở cả đơn vị chính lẫn các đơn vị kiêm nhiệm, chuyển trạng thái hồ sơ sang đã nghỉ việc, khóa tài khoản và thu hồi ngay quyền đăng nhập. Chuỗi thao tác này phải tuân thủ nguyên tắc **"tất cả hoặc không có gì"** (lỗi ở bất kỳ bước nào sẽ hoàn tác toàn bộ) nhằm tránh tình trạng dữ liệu và quyền truy cập bị lệch nhau.

**Đối tượng sử dụng và yêu cầu phân quyền của phần mềm**

Mỗi người dùng được cấp một tài khoản đăng nhập riêng gắn với đúng một vai trò và liên kết với hồ sơ nhân sự của chính mình (riêng tài khoản quản trị kỹ thuật có thể không gắn hồ sơ). Phần mềm phục vụ bốn nhóm người dùng với ranh giới quyền hạn tách bạch:

- **Quản trị hệ thống (`Administrator`):** Quản lý tài khoản đăng nhập và gán/đổi vai trò, xem ma trận quyền thực tế của hệ thống, xem nhật ký kiểm toán (chỉ đọc) và xem thông tin tổng quan nhân sự toàn trường (nhưng bị ẩn mức lương và thu nhập, không can thiệp dữ liệu nghiệp vụ).
- **Cán bộ quản lý nhân sự (`HR Manager`):** Quản lý toàn bộ danh mục đơn vị, chức vụ, hồ sơ nhân sự, phân công kiêm nhiệm, hợp đồng lao động trên phạm vi toàn trường và là nhóm duy nhất được thực hiện quy trình chấm dứt làm việc; tuy nhiên không được xóa vật lý dữ liệu và không được truy cập trực tiếp dữ liệu tài khoản hệ thống hay nhật ký kiểm toán.
- **Trưởng đơn vị (`Department Manager`):** Chỉ được tra cứu và lọc danh sách cán bộ đang công tác chính hoặc kiêm nhiệm tại các đơn vị mình đang công tác (mỗi cán bộ chỉ hiển thị một lần, không trùng lặp); các thông tin nhạy cảm gồm số căn cước công dân, mức lương cơ bản và thu nhập định mức của cán bộ khác đều bị che giấu.
- **Nhân viên (`Employee`):** Chỉ được xem thông tin của chính mình gồm hồ sơ cá nhân, các đơn vị đang công tác/kiêm nhiệm, trạng thái hợp đồng hiện hành và thu nhập định mức cá nhân.

Toàn bộ quy tắc phân quyền và phạm vi dữ liệu trên không chỉ thể hiện trên giao diện web mà phải được thực thi trực tiếp tại Hệ quản trị CSDL SQL Server bằng chính tài khoản kết nối của từng phiên làm việc, bảo đảm tính nhất quán cả khi người dùng thao tác qua phần mềm lẫn truy cập trực tiếp CSDL.

**Phạm vi chức năng của phần mềm**

- **Trong phạm vi triển khai:**
  - Đăng nhập, đăng xuất bằng tài khoản riêng và hiển thị trang chủ tổng quan phù hợp phạm vi quyền.
  - Quản lý danh mục đơn vị và danh mục chức vụ (xem, thêm mới, cập nhật, ngừng hoạt động).
  - Quản lý hồ sơ nhân sự (xem, tra cứu và lọc theo từ khóa, đơn vị chính/kiêm nhiệm, chức vụ; thêm mới, cập nhật).
  - Quản lý phân công công tác và kiêm nhiệm nhiều đơn vị (gán đơn vị chính, thêm/điều chỉnh kiêm nhiệm, kết thúc phân công).
  - Quản lý hợp đồng lao động (xem, thêm mới, cập nhật có kiểm tra quy tắc và ghi nhật ký tự động; thực hiện quy trình chấm dứt làm việc kèm khóa tài khoản).
  - Tra cứu hồ sơ cá nhân, các đơn vị đang công tác và thu nhập định mức của bản thân.
  - Quản trị tài khoản, vai trò, theo dõi ma trận phân quyền thực tế và tra cứu nhật ký kiểm toán.
- **Ngoài phạm vi triển khai:** Để tập trung đúng trọng tâm vào bài toán quản lý dữ liệu nhân sự gắn với bảo mật và các đối tượng trong SQL Server, phần mềm không triển khai các phân hệ tuyển dụng, chấm công, tính bảng lương chi tiết hằng tháng (thuế thu nhập cá nhân, bảo hiểm xã hội), không cho phép người dùng tự đăng ký tài khoản và không áp dụng cơ chế một tài khoản đồng thời mang nhiều vai trò.

---

### 1.2. Phân tích và thiết kế hệ thống

#### 1.2.1.1. Biểu đồ swimlane/ biểu đồ hoạt động mô tả các luồng nghiệp vụ chính

**Biểu đồ 1.1. Luồng tiếp nhận hồ sơ nhân sự, phân công công tác kiêm nhiệm nhiều đơn vị và ký hợp đồng lao động**

```plantuml
@startuml
title Biểu đồ 1.1: Tiếp nhận hồ sơ nhân sự, phân công công tác kiêm nhiệm nhiều đơn vị và ký hợp đồng lao động
skinparam shadowing false
skinparam roundCorner 25
skinparam defaultFontName Arial
skinparam defaultFontSize 12
skinparam defaultTextAlignment center
skinparam BackgroundColor #FFFFFF
skinparam ArrowColor #000000
skinparam ArrowFontColor #000000
skinparam titleFontColor #000000
skinparam titleFontStyle bold
skinparam swimlaneWidth same
skinparam swimlaneBorderColor #000000
skinparam swimlaneBorderThickness 1
skinparam swimlaneTitleBackgroundColor #FFFFFF
skinparam swimlaneTitleFontColor #000000
skinparam swimlaneTitleFontStyle bold
skinparam activity {
  BackgroundColor #FFFFFF
  BorderColor #000000
  BorderThickness 1
  FontColor #000000
  DiamondBackgroundColor #FFFFFF
  DiamondBorderColor #000000
  DiamondFontColor #000000
  StartColor #000000
  EndColor #000000
}
skinparam note {
  BackgroundColor #FFFFFF
  BorderColor #000000
  FontColor #000000
}

|Cán bộ quản lý nhân sự (HR Manager)|
start
:Khởi tạo quy trình tiếp nhận\nnhân sự mới;

repeat
  |Cán bộ quản lý nhân sự (HR Manager)|
  :Nhập hoặc chỉnh sửa thông tin\nhồ sơ nhân sự gốc;
  |Ứng dụng web|
  :Tiếp nhận biểu mẫu và chuyển\nyêu cầu lưu hồ sơ nhân sự;
  |Hệ quản trị CSDL SQL Server|
  :Kiểm tra tính duy nhất thông tin định danh\nvà điều kiện độ tuổi vào làm;
  note right
    Mã cán bộ, số căn cước công dân
    và email phải duy nhất;
    cán bộ phải đủ 18 tuổi
    tính đến ngày vào làm
  end note
repeat while (Hồ sơ hợp lệ?) is (Không) not (Có)
:Lưu hồ sơ nhân sự mới\nvới trạng thái đang làm việc;

|Cán bộ quản lý nhân sự (HR Manager)|
repeat
  |Cán bộ quản lý nhân sự (HR Manager)|
  :Chọn đơn vị công tác chính,\nđơn vị kiêm nhiệm và chức vụ;
  |Ứng dụng web|
  :Tiếp nhận thông tin và chuyển\nyêu cầu lưu phân công công tác;
  |Hệ quản trị CSDL SQL Server|
  :Kiểm tra quy tắc phân công\nvà kiêm nhiệm nhiều đơn vị;
  note right
    Mỗi cán bộ có tối đa một đơn vị
    công tác chính đang hiệu lực và
    không trùng hai phân công hiệu lực
    trong cùng một đơn vị
  end note
repeat while (Phân công hợp lệ?) is (Không) not (Có)
:Lưu thông tin phân công chính\nvà các phân công kiêm nhiệm;

|Cán bộ quản lý nhân sự (HR Manager)|
:Nhập thông tin hợp đồng lao động\n(loại hợp đồng, thời hạn, lương cơ bản);
|Ứng dụng web|
:Tiếp nhận thông tin và chuyển\nyêu cầu tạo mới hợp đồng;
|Hệ quản trị CSDL SQL Server|
:Kiểm tra trạng thái làm việc và thời hạn\nhợp đồng hiện hành của cán bộ;
note right
  Tự động chặn ký hợp đồng mới
  cho cán bộ đã nghỉ việc hoặc có
  hợp đồng đang hiệu lực chồng lấn
end note
if (Hợp đồng hợp lệ?) then (Có)
  :Lưu hợp đồng lao động mới;
  :Tự động ghi nhận biến động hợp đồng\nvà người thực hiện vào nhật ký kiểm toán;
  |Ứng dụng web|
  :Hiển thị thông báo tiếp nhận thành công\nvà mở danh sách hợp đồng;
else (Không)
  |Hệ quản trị CSDL SQL Server|
  :Hủy thao tác lưu hợp đồng và trả về\nthông báo vi phạm quy tắc nghiệp vụ;
  |Ứng dụng web|
  :Hiển thị thông báo cảnh báo\nvi phạm quy tắc hợp đồng;
endif

|Cán bộ quản lý nhân sự (HR Manager)|
:Xem kết quả tiếp nhận nhân sự;
:Kết thúc quy trình;
stop
@enduml
```

**Thuyết minh Biểu đồ 1.1:**
- Quy trình tách bạch việc lập hồ sơ nhân sự gốc khỏi thông tin phân công công tác nhằm phản ánh đặc thù một cán bộ có một đơn vị công tác chính và có thể kiêm nhiệm tại nhiều đơn vị khác với chức vụ độc lập. Các quy tắc toàn vẹn về định danh duy nhất, điều kiện đủ 18 tuổi, tối đa một đơn vị công tác chính đang hiệu lực và không trùng hai phân công hiệu lực trong cùng một đơn vị là đầu vào trực tiếp để thiết kế mô hình dữ liệu quan hệ và các ràng buộc tại mục `1.2.1.4`.
- Ở bước ký kết hợp đồng lao động, Hệ quản trị CSDL phải tự động ngăn chặn việc lập hợp đồng cho cán bộ đã nghỉ việc hoặc tạo hai hợp đồng đang hiệu lực chồng lấn thời gian, đồng thời tự động ghi nhận dữ liệu biến động kèm danh tính người thực hiện vào nhật ký kiểm toán bất khả xâm phạm dù cán bộ nhân sự không có quyền truy cập trực tiếp nhật ký này. Yêu cầu này là cơ sở để thiết kế phân tách trách nhiệm ở Chương 2 và cơ chế kiểm tra – ghi vết tự động ở Chương 3.

**Biểu đồ 1.2. Luồng chấm dứt làm việc, thanh lý hợp đồng và thu hồi quyền truy cập đồng bộ**

```plantuml
@startuml
title Biểu đồ 1.2: Chấm dứt làm việc, thanh lý hợp đồng và thu hồi quyền truy cập đồng bộ
skinparam shadowing false
skinparam roundCorner 25
skinparam defaultFontName Arial
skinparam defaultFontSize 12
skinparam defaultTextAlignment center
skinparam BackgroundColor #FFFFFF
skinparam ArrowColor #000000
skinparam ArrowFontColor #000000
skinparam titleFontColor #000000
skinparam titleFontStyle bold
skinparam swimlaneWidth same
skinparam swimlaneBorderColor #000000
skinparam swimlaneBorderThickness 1
skinparam swimlaneTitleBackgroundColor #FFFFFF
skinparam swimlaneTitleFontColor #000000
skinparam swimlaneTitleFontStyle bold
skinparam activity {
  BackgroundColor #FFFFFF
  BorderColor #000000
  BorderThickness 1
  FontColor #000000
  DiamondBackgroundColor #FFFFFF
  DiamondBorderColor #000000
  DiamondFontColor #000000
  StartColor #000000
  EndColor #000000
}
skinparam note {
  BackgroundColor #FFFFFF
  BorderColor #000000
  FontColor #000000
}

|Cán bộ quản lý nhân sự (HR Manager)|
start
:Khởi tạo yêu cầu xử lý nghỉ việc;
:Chọn cán bộ cần chấm dứt làm việc,\nnhập ngày hiệu lực và lý do;

|Ứng dụng web|
:Tiếp nhận yêu cầu và gửi lệnh\nxử lý chấm dứt làm việc đồng bộ;

|Hệ quản trị CSDL SQL Server|
:Mở phiên xử lý nguyên tử và khóa bản ghi\nhồ sơ để tránh xung đột đồng thời;
note right
  Tuân thủ nguyên tắc
  "tất cả hoặc không có gì":
  nếu phát sinh lỗi ở bất kỳ bước nào,
  toàn bộ thay đổi phải được hoàn tác
end note
:Kiểm tra tồn tại và trạng thái làm việc\nhiện tại của cán bộ;

if (Cán bộ hợp lệ để chấm dứt?) then (Có)
  :Thanh lý hợp đồng đang hiệu lực\nvà ghi nhận lý do chấm dứt;
  :Tự động ghi nhận biến động hợp đồng\nvào nhật ký kiểm toán hệ thống;
  :Kết thúc toàn bộ phân công công tác\nở đơn vị chính và các đơn vị kiêm nhiệm;
  :Chuyển trạng thái hồ sơ nhân sự\nsang đã nghỉ việc;
  if (Cán bộ có tài khoản đăng nhập?) then (Có)
    :Đánh dấu khóa tài khoản và thu hồi ngay\nquyền đăng nhập vào hệ thống;
  else (Không)
  endif
  :Xác nhận hoàn tất toàn bộ phiên xử lý;
  |Ứng dụng web|
  :Hiển thị thông báo xử lý nghỉ việc\nvà thu hồi quyền thành công;
else (Không)
  |Hệ quản trị CSDL SQL Server|
  :Hoàn tác toàn bộ thay đổi và trả về\nthông báo lỗi nghiệp vụ;
  |Ứng dụng web|
  :Hiển thị thông báo lỗi xử lý\ncho người dùng;
endif

|Cán bộ quản lý nhân sự (HR Manager)|
:Xem kết quả xử lý;
:Kết thúc quy trình;
stop
@enduml
```

**Thuyết minh Biểu đồ 1.2:**
- Toàn bộ chuỗi thao tác khi một cán bộ nghỉ việc — gồm thanh lý hợp đồng đang hiệu lực (kèm tự động ghi vết kiểm toán), kết thúc mọi phân công ở cả đơn vị chính lẫn các đơn vị kiêm nhiệm, chuyển trạng thái hồ sơ sang đã nghỉ việc, đánh dấu khóa tài khoản và thu hồi ngay quyền đăng nhập — phải được thực hiện trong một khối xử lý nguyên tử duy nhất theo nguyên tắc "tất cả hoặc không có gì". Việc kết thúc đồng loạt mọi phân công giúp tránh tình trạng cán bộ kiêm nhiệm nhiều đơn vị vẫn còn tồn dư phạm vi quản lý ở đơn vị phụ.
- Đặc biệt, nghiệp vụ này do cán bộ quản lý nhân sự khởi phát nhưng lại bao hàm bước khóa tài khoản và thu hồi quyền đăng nhập (thuộc mảng quản trị bảo mật hệ thống). Ranh giới quyền hạn này đặt ra yêu cầu thiết kế phân quyền đặc quyền tối thiểu tại Chương 2 và cơ chế xử lý đồng bộ nguyên tử có kiểm soát ngữ cảnh thực thi tại Chương 3.

**Biểu đồ 1.3. Luồng đăng nhập và tra cứu dữ liệu theo phân quyền tại Hệ quản trị CSDL**

```plantuml
@startuml
title Biểu đồ 1.3: Đăng nhập và tra cứu dữ liệu theo phân quyền tại Hệ quản trị CSDL
skinparam shadowing false
skinparam roundCorner 25
skinparam defaultFontName Arial
skinparam defaultFontSize 12
skinparam defaultTextAlignment center
skinparam BackgroundColor #FFFFFF
skinparam ArrowColor #000000
skinparam ArrowFontColor #000000
skinparam titleFontColor #000000
skinparam titleFontStyle bold
skinparam swimlaneWidth same
skinparam swimlaneBorderColor #000000
skinparam swimlaneBorderThickness 1
skinparam swimlaneTitleBackgroundColor #FFFFFF
skinparam swimlaneTitleFontColor #000000
skinparam swimlaneTitleFontStyle bold
skinparam activity {
  BackgroundColor #FFFFFF
  BorderColor #000000
  BorderThickness 1
  FontColor #000000
  DiamondBackgroundColor #FFFFFF
  DiamondBorderColor #000000
  DiamondFontColor #000000
  StartColor #000000
  EndColor #000000
}
skinparam note {
  BackgroundColor #FFFFFF
  BorderColor #000000
  FontColor #000000
}

|Người dùng (4 nhóm vai trò)|
start
:Truy cập hệ thống;

repeat
  |Người dùng (4 nhóm vai trò)|
  :Nhập tên tài khoản và mật khẩu\nđăng nhập hệ thống;
  |Ứng dụng web|
  :Tiếp nhận thông tin và mở kết nối CSDL\nbằng chính tài khoản người dùng;
  |Hệ quản trị CSDL SQL Server|
  :Xác thực danh tính tài khoản\nvà kiểm tra trạng thái được phép đăng nhập;
  note right
    Tài khoản đã bị khóa hoặc bị thu hồi
    quyền đăng nhập sẽ không thể
    truy cập vào hệ thống
  end note
repeat while (Đăng nhập hợp lệ?) is (Không) not (Có)

|Ứng dụng web|
:Khởi tạo phiên làm việc gắn kết nối riêng\nvà hiển thị trang chủ theo vai trò;

|Người dùng (4 nhóm vai trò)|
repeat
  |Người dùng (4 nhóm vai trò)|
  :Gửi yêu cầu tra cứu dữ liệu\nhoặc truy cập chức năng nghiệp vụ;
  |Ứng dụng web|
  :Thực thi yêu cầu bằng kết nối riêng\ncủa phiên làm việc hiện tại;
  |Hệ quản trị CSDL SQL Server|
  if (Chính sách phân quyền cho phép?) then (Có)
    :Truy xuất dữ liệu và tính toán thông tin\ntheo đúng thẩm quyền vai trò;
    :Lọc phạm vi chống trùng lặp kiêm nhiệm\nvà che giấu trường thông tin nhạy cảm;
    |Ứng dụng web|
    :Hiển thị dữ liệu kết quả\nđã được kiểm soát phạm vi;
  else (Không)
    |Hệ quản trị CSDL SQL Server|
    :Từ chối truy cập và trả về\nthông báo vượt quá thẩm quyền;
    |Ứng dụng web|
    :Hiển thị thông báo cảnh báo\ntừ chối truy cập;
  endif
  |Người dùng (4 nhóm vai trò)|
repeat while (Tiếp tục làm việc?) is (Có) not (Không)

:Thực hiện đăng xuất khỏi hệ thống;
|Ứng dụng web|
:Đóng kết nối CSDL riêng\nvà hủy phiên làm việc;
|Người dùng (4 nhóm vai trò)|
:Kết thúc phiên làm việc;
stop
@enduml
```

**Thuyết minh Biểu đồ 1.3:**
- Ứng dụng web không sử dụng một tài khoản đặc quyền dùng chung để kết nối cơ sở dữ liệu mà mở kết nối riêng bằng chính tài khoản của người dùng trong suốt phiên làm việc; khi người dùng đăng xuất hoặc hết phiên, kết nối riêng được đóng ngay lập tức và không lưu mật khẩu ở phía trình duyệt hay ổ đĩa.
- Toàn bộ việc kiểm tra quyền thao tác, giới hạn phạm vi dữ liệu hiển thị (toàn trường, theo đơn vị phụ trách không lặp bản ghi khi kiêm nhiệm nhiều đơn vị, hoặc chỉ bản thân), che giấu thông tin nhạy cảm (số căn cước công dân, mức lương cơ bản, thu nhập định mức) và tính toán thông tin định mức đều do Hệ quản trị CSDL SQL Server quyết định thống nhất. Luồng hoạt động này là căn cứ trực tiếp để Chương 2 thiết kế mô hình phân quyền, chính sách phạm vi mức dòng/cột và Chương 3 xây dựng các lớp truy xuất, tra cứu và tính toán dữ liệu trong SQL Server.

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

| Mã UC | Tên ca sử dụng | Tác nhân | Mô tả nghiệp vụ và yêu cầu kiểm soát |
|---|---|---|---|
| `UC01` | Đăng nhập / Đăng xuất | Cả 4 nhóm tác nhân | Người dùng đăng nhập bằng tài khoản và mật khẩu riêng; hệ thống mở phiên làm việc gắn với đúng danh tính và vai trò hiện hành, tự động từ chối nếu tài khoản đã bị khóa hoặc bị thu hồi quyền đăng nhập, đồng thời đóng kết nối và hủy phiên ngay khi đăng xuất. |
| `UC02` | Xem trang chủ tổng quan | Cả 4 nhóm tác nhân | Hiển thị thông tin tổng quan nhân sự sau khi đăng nhập theo đúng phạm vi vai trò: toàn trường (nhưng ẩn lương và thu nhập) đối với quản trị hệ thống, toàn trường đối với cán bộ nhân sự, theo các đơn vị phụ trách đối với trưởng đơn vị và phạm vi cá nhân đối với nhân viên. |
| `UC03` | Quản lý tài khoản và vai trò | `Administrator` | Tạo tài khoản đăng nhập mới, liên kết tài khoản với hồ sơ nhân sự tương ứng (riêng tài khoản quản trị kỹ thuật có thể không gắn hồ sơ) và gán hoặc thay đổi giữa bốn nhóm vai trò; hệ thống phải kiểm soát tính hợp lệ của tên tài khoản và giới hạn quyền quản trị ở mức đặc quyền tối thiểu. |
| `UC04` | Xem ma trận phân quyền | `Administrator` | Tra cứu danh sách tài khoản, vai trò đang được gán và ma trận quyền hạn thực tế đang có hiệu lực trực tiếp từ cơ chế bảo mật nội tại của Hệ quản trị CSDL, bảo đảm phản ánh đúng trạng thái phân quyền thực tế thay vì dữ liệu mô phỏng trên giao diện. |
| `UC05` | Xem nhật ký kiểm toán | `Administrator` | Tra cứu toàn bộ lịch sử biến động dữ liệu hợp đồng lao động (thông tin trước và sau khi thay đổi, thời điểm và danh tính người thực hiện) ở chế độ chỉ đọc; tuyệt đối không cho phép bất kỳ nhóm người dùng nào tự ý thêm, sửa hoặc xóa dấu vết kiểm toán. |
| `UC06` | Quản lý danh mục đơn vị và chức vụ | `HR Manager` (quản lý); `Administrator`, `Department Manager` (xem) | Xem danh mục đơn vị (Khoa, Phòng, Trung tâm) và danh mục chức vụ kèm hệ số phụ cấp; riêng cán bộ nhân sự được thêm mới, cập nhật thông tin và chuyển sang trạng thái ngừng hoạt động khi không còn sử dụng, tuyệt đối không xóa vật lý để bảo toàn lịch sử công tác. |
| `UC07` | Quản lý hồ sơ nhân sự | `HR Manager` | Thêm mới, xem chi tiết và cập nhật hồ sơ gốc của cán bộ, giảng viên trên phạm vi toàn trường; hệ thống phải đảm bảo tính duy nhất của mã cán bộ, số căn cước công dân và email, kiểm tra điều kiện đủ 18 tuổi tính đến ngày vào làm và không cho phép xóa vật lý hồ sơ. |
| `UC08` | Quản lý phân công và kiêm nhiệm nhiều đơn vị | `HR Manager` | Gán đơn vị công tác chính, bổ sung hoặc điều chỉnh các phân công kiêm nhiệm kèm chức vụ tương ứng tại từng đơn vị và kết thúc phân công khi thay đổi vị trí; bắt buộc đảm bảo mỗi cán bộ chỉ có tối đa một đơn vị công tác chính đang hiệu lực và không trùng hai phân công hiệu lực trong cùng một đơn vị. |
| `UC09` | Quản lý hợp đồng lao động | `HR Manager` | Xem, thêm mới và cập nhật hợp đồng lao động của cán bộ trên toàn trường; mọi thao tác lưu trữ phải tự động ngăn chặn việc ký hợp đồng cho cán bộ đã nghỉ việc hoặc tạo hai hợp đồng đang hiệu lực có thời gian chồng lấn, đồng thời tự động ghi nhận dấu vết vào nhật ký kiểm toán dù cán bộ nhân sự không được truy cập trực tiếp nhật ký này. |
| `UC10` | Chấm dứt làm việc và khóa tài khoản | `HR Manager` | Thực hiện quy trình nghỉ việc đồng bộ theo nguyên tắc "tất cả hoặc không có gì": thanh lý hợp đồng đang hiệu lực (kèm ghi vết kiểm toán), kết thúc toàn bộ phân công ở đơn vị chính lẫn các đơn vị kiêm nhiệm, chuyển hồ sơ sang trạng thái đã nghỉ việc, khóa tài khoản và thu hồi ngay quyền đăng nhập mà không mở quyền quản trị tài khoản tự do cho cán bộ nhân sự. |
| `UC11` | Tra cứu và lọc nhân sự theo phạm vi | `Administrator`, `HR Manager`, `Department Manager` | Tra cứu danh sách cán bộ và lọc theo từ khóa, đơn vị công tác (bao gồm cả công tác chính lẫn kiêm nhiệm), chức vụ và trạng thái làm việc; phạm vi dữ liệu và mức hiển thị cột nhạy cảm phải được kiểm soát chặt tại CSDL (trưởng đơn vị chỉ thấy cán bộ thuộc đơn vị mình phụ trách, không trùng lặp bản ghi khi kiêm nhiệm nhiều đơn vị và bị che số căn cước công dân, mức lương cơ bản, thu nhập định mức; quản trị hệ thống chỉ xem thông tin tổng quan toàn trường và bị ẩn lương, thu nhập). |
| `UC12` | Xem hồ sơ, kiêm nhiệm và thu nhập cá nhân | `Employee`, `HR Manager`, `Department Manager` | Xem thông tin hồ sơ gốc của chính bản thân, danh sách các đơn vị đang công tác chính hoặc kiêm nhiệm và trạng thái hợp đồng hiện hành; riêng nhân viên (cho bản thân) và cán bộ nhân sự được xem mức thu nhập định mức hằng tháng tính từ lương cơ bản của hợp đồng đang hiệu lực kết hợp hệ số phụ cấp chức vụ cao nhất trong các đơn vị đang đảm nhiệm (không cộng dồn phụ cấp), đồng thời cô lập tuyệt đối dữ liệu giữa các cá nhân. |

---

#### 1.2.1.3. Biểu đồ luồng giao diện

**Biểu đồ 1.5. Biểu đồ luồng chuyển đổi giữa các màn hình giao diện của hệ thống**

Giao diện web của hệ thống được tổ chức theo thanh điều hướng tập trung phân tách theo từng nhóm chức năng nghiệp vụ (danh sách, xem chi tiết, thêm mới và cập nhật), điều chỉnh luồng chuyển đổi màn hình tương ứng với vai trò của người dùng sau khi xác thực thành công.

```mermaid
flowchart TD
    L["Màn hình Đăng nhập"] -- "Xác thực thành công" --> H["Màn hình Trang chủ tổng quan"]
    L -- "Sai thông tin hoặc tài khoản bị khóa" --> L

    H --> D1["Màn hình Danh mục đơn vị và chức vụ"]
    D1 --> D2["Màn hình Thêm mới đơn vị / chức vụ"]
    D1 --> D3["Màn hình Chi tiết đơn vị / chức vụ"]
    D3 --> D4["Màn hình Cập nhật / Ngừng hoạt động"]

    H --> E1["Màn hình Danh sách và tra cứu nhân sự"]
    E1 --> E2["Màn hình Thêm mới hồ sơ nhân sự"]
    E1 --> E3["Màn hình Chi tiết hồ sơ nhân sự"]
    E3 --> E4["Màn hình Cập nhật hồ sơ nhân sự"]
    E3 --> A1["Màn hình Quản lý phân công và kiêm nhiệm"]

    H --> C1["Màn hình Danh sách hợp đồng lao động"]
    C1 --> C2["Màn hình Thêm mới hợp đồng lao động"]
    C1 --> C3["Màn hình Chi tiết hợp đồng lao động"]
    C3 --> C4["Màn hình Cập nhật hợp đồng lao động"]
    C3 --> C5["Màn hình Chấm dứt làm việc và khóa tài khoản"]

    H --> P["Màn hình Hồ sơ và thu nhập cá nhân"]

    H --> AD1["Màn hình Quản trị tài khoản và phân quyền"]
    AD1 --> AD2["Màn hình Tạo tài khoản và gán vai trò"]
    AD1 --> AD3["Màn hình Tra cứu nhật ký kiểm toán"]

    H -- "Đăng xuất và kết thúc phiên" --> L
```

**Thuyết minh Biểu đồ 1.5:**
- **Luồng xác thực và điều hướng chính:** Mọi phiên sử dụng đều bắt đầu từ màn hình đăng nhập; khi thông tin không hợp lệ hoặc tài khoản đã bị khóa/thu hồi quyền đăng nhập, hệ thống giữ người dùng tại màn hình đăng nhập kèm cảnh báo. Sau khi xác thực thành công, hệ thống chuyển tới màn hình trang chủ tổng quan phù hợp phạm vi vai trò và cho phép đăng xuất bất kỳ lúc nào để đóng kết nối, kết thúc phiên làm việc.
- **Nhóm màn hình nghiệp vụ nhân sự:** Từ trang chủ, cán bộ quản lý nhân sự điều hướng tới các màn hình quản lý danh mục đơn vị và chức vụ (xem, thêm mới, cập nhật, ngừng hoạt động), quản lý hồ sơ nhân sự gốc (tra cứu, thêm mới, xem chi tiết, cập nhật), quản lý phân công và kiêm nhiệm nhiều đơn vị (gán đơn vị chính, thêm/điều chỉnh/kết thúc kiêm nhiệm), quản lý hợp đồng lao động (xem, thêm mới, cập nhật) và màn hình xử lý chấm dứt làm việc kèm khóa tài khoản. Trong đó, màn hình danh sách và tra cứu nhân sự đồng thời phục vụ trưởng đơn vị lọc nhân sự trong phạm vi đơn vị mình phụ trách và phục vụ quản trị hệ thống theo dõi thông tin tổng quan toàn trường (ẩn thông tin lương và thu nhập).
- **Nhóm màn hình cá nhân và quản trị hệ thống:** Màn hình hồ sơ và thu nhập cá nhân cho phép cán bộ tự tra cứu thông tin cá nhân, các đơn vị đang công tác/kiêm nhiệm, trạng thái hợp đồng và thu nhập định mức của bản thân (tuân thủ quy tắc che thông tin tài chính theo vai trò). Nhóm màn hình quản trị dành riêng cho quản trị hệ thống để tạo tài khoản, gán hoặc đổi vai trò, theo dõi ma trận phân quyền thực tế và tra cứu nhật ký kiểm toán ở chế độ chỉ đọc.
- **Liên kết với tầng dữ liệu và bảo mật:** Việc ẩn hoặc hiện mục điều hướng trên giao diện web chỉ hỗ trợ thao tác người dùng; mọi rào chắn quyền truy cập, lọc phạm vi dữ liệu, che thông tin nhạy cảm, kiểm tra ràng buộc hợp đồng và thực thi chấm dứt làm việc nguyên tử đều phải được kiểm soát trực tiếp tại Hệ quản trị CSDL, làm nền tảng cho Chương 2 và Chương 3.

---

#### 1.2.1.4. Thiết kế CSDL quan hệ

**a) Biểu đồ CSDL quan hệ**

**Cơ sở thiết kế và chuẩn hóa:**
- **Không xây dựng các bảng quản lý vai trò và quyền giả lập** trong lược đồ dữ liệu nghiệp vụ, nhằm tách bạch cấu trúc lưu trữ dữ liệu nghiệp vụ với cơ chế bảo mật nội tại của Hệ quản trị CSDL SQL Server (sẽ được thiết kế chi tiết tại Chương 2).
- **Tách `DepartmentID` và `PositionID` khỏi `Employees` để tạo bảng trung gian `EmployeeDepartments`**, đáp ứng trực tiếp yêu cầu nghiệp vụ ở mục `1.1` và `1.2.1.1` về quan hệ nhiều–nhiều (một nhân sự có thể công tác chính tại một đơn vị và kiêm nhiệm tại nhiều đơn vị khác với chức vụ độc lập ở từng đơn vị).
- **Tránh khóa ngoại vòng tròn:** Bảng `Departments` không chứa khóa ngoại trỏ ngược về `Employees`; phạm vi phụ trách của trưởng đơn vị có thể được xác định một chiều từ tài khoản người dùng (`UserAccounts`) sang quá trình công tác đang hiệu lực (`EmployeeDepartments` với `Status = 'Active'`), tạo cấu trúc thuận lợi cho thiết kế phân quyền phạm vi ở Chương 2.
- **Bổ sung bảng `AuditLogs`** làm kho lưu trữ tập trung dấu vết biến động dữ liệu quan trọng, phục vụ yêu cầu tự động kiểm toán và truy vết lịch sử hợp đồng lao động ở các chương tiếp theo. Tổng thể CSDL gồm đúng **7 bảng đạt chuẩn 3NF** (phù hợp khung **5–7 bảng** theo yêu cầu học phần).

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
| 4 | `AllowanceCoeff` | `DECIMAL(5,2)` | `NOT NULL`, `DEFAULT 0`, `CHECK (AllowanceCoeff >= 0 AND AllowanceCoeff <= 5.0)` | Hệ số phụ cấp chức vụ (cơ sở tính thu nhập định mức hằng tháng của cán bộ) |
| 5 | `Status` | `VARCHAR(20)` | `NOT NULL`, `DEFAULT 'Active'`, `CHECK IN ('Active', 'Inactive')` | Trạng thái sử dụng của chức vụ |

**3. Bảng `Employees` – Hồ sơ nhân sự gốc**

| STT | Tên thuộc tính | Kiểu dữ liệu | Khóa / Ràng buộc | Diễn giải |
|---|---|---|---|---|
| 1 | `EmployeeID` | `INT IDENTITY(1,1)` | `PRIMARY KEY` | Mã định danh tự tăng của nhân sự |
| 2 | `EmployeeCode` | `VARCHAR(20)` | `NOT NULL`, `UNIQUE` | Mã cán bộ/giảng viên (ví dụ: `NV001`) |
| 3 | `FullName` | `NVARCHAR(100)` | `NOT NULL` | Họ và tên đầy đủ |
| 4 | `Gender` | `NVARCHAR(10)` | `NULL`, `CHECK IN (N'Nam', N'Nữ', N'Khác')` | Giới tính |
| 5 | `DateOfBirth` | `DATE` | `NOT NULL` | Ngày sinh |
| 6 | `CitizenID` | `VARCHAR(20)` | `NOT NULL`, `UNIQUE` | Số căn cước công dân (thông tin cá nhân nhạy cảm, cần kiểm soát che giấu theo vai trò người dùng) |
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
| 8 | `BaseSalary` | `DECIMAL(18,2)` | `NOT NULL`, `CHECK (BaseSalary > 0)` | Mức lương cơ bản theo hợp đồng (thông tin tài chính nhạy cảm, chỉ hiển thị đúng thẩm quyền vai trò) |
| 9 | `Status` | `VARCHAR(20)` | `NOT NULL`, `DEFAULT 'Active'`, `CHECK IN ('Active', 'Expired', 'Terminated')` | Trạng thái hợp đồng |
| 10 | `Note` | `NVARCHAR(255)` | `NULL` | Ghi chú hợp đồng hoặc lý do thanh lý |

**6. Bảng `UserAccounts` – Ánh xạ tài khoản CSDL với hồ sơ nhân sự**

| STT | Tên thuộc tính | Kiểu dữ liệu | Khóa / Ràng buộc | Diễn giải |
|---|---|---|---|---|
| 1 | `AccountID` | `INT IDENTITY(1,1)` | `PRIMARY KEY` | Mã định danh tự tăng của bản ghi ánh xạ |
| 2 | `SqlUserName` | `SYSNAME` | `NOT NULL`, `UNIQUE` | Tên tài khoản người dùng trong SQL Server dùng để liên kết phiên truy cập với hồ sơ nhân sự |
| 3 | `EmployeeID` | `INT` | `NULL`, `FK` → `Employees(EmployeeID)`, Filtered `UNIQUE WHERE EmployeeID IS NOT NULL` | Hồ sơ nhân sự gắn với tài khoản (`NULL` cho phép tài khoản kỹ thuật quản trị) |
| 4 | `IsLocked` | `BIT` | `NOT NULL`, `DEFAULT 0` | Cờ trạng thái khóa tài khoản (`0`: đang hoạt động; `1`: đã khóa khi chấm dứt làm việc) |
| 5 | `CreatedAt` | `DATETIME2` | `NOT NULL`, `DEFAULT SYSDATETIME()` | Thời điểm tạo ánh xạ tài khoản |
| 6 | `LastLoginAt` | `DATETIME2` | `NULL` | Thời điểm đăng nhập gần nhất |

**7. Bảng `AuditLogs` – Nhật ký kiểm toán biến động dữ liệu**

| STT | Tên thuộc tính | Kiểu dữ liệu | Khóa / Ràng buộc | Diễn giải |
|---|---|---|---|---|
| 1 | `LogID` | `BIGINT IDENTITY(1,1)` | `PRIMARY KEY` | Mã định danh tự tăng của bản ghi nhật ký |
| 2 | `TableName` | `VARCHAR(50)` | `NOT NULL` | Tên bảng phát sinh biến động (ví dụ: `'Contracts'`) |
| 3 | `RecordID` | `INT` | `NOT NULL` | Giá trị khóa chính của bản ghi bị thay đổi |
| 4 | `ActionType` | `VARCHAR(10)` | `NOT NULL`, `CHECK IN ('INSERT', 'UPDATE', 'DELETE')` | Loại thao tác thay đổi dữ liệu |
| 5 | `OldData` | `NVARCHAR(MAX)` | `NULL` | Trạng thái dữ liệu trước khi thay đổi (chuỗi JSON gọn) |
| 6 | `NewData` | `NVARCHAR(MAX)` | `NULL` | Trạng thái dữ liệu sau khi thay đổi (chuỗi JSON gọn) |
| 7 | `ExecutedBySqlUser` | `SYSNAME` | `NOT NULL` | Định danh tài khoản CSDL thực hiện thao tác thay đổi dữ liệu |
| 8 | `ExecutedAt` | `DATETIME2` | `NOT NULL`, `DEFAULT SYSDATETIME()` | Thời điểm hệ thống tự động ghi nhận bản ghi nhật ký kiểm toán |

*(Bảng `AuditLogs` cố ý không đặt khóa ngoại cứng tới `UserAccounts` để vẫn bảo đảm ghi nhận đầy đủ vết kiểm toán kể cả khi thao tác được thực hiện trực tiếp trên Hệ quản trị CSDL).*

**Cơ sở chuyển tiếp sang Chương 2 và Chương 3:** Kết quả phân tích bài toán, các luồng nghiệp vụ, danh mục ca sử dụng, luồng màn hình giao diện và lược đồ 7 bảng chuẩn 3NF trong Chương 1 là nền tảng trực tiếp cho các bước thiết kế chuyên sâu tiếp theo. Cụ thể, **Chương 2** sẽ dựa trên bốn nhóm tác nhân, yêu cầu cô lập phạm vi dữ liệu và 7 bảng cơ sở này để thiết kế mô hình phân quyền, xây dựng các vai trò và ma trận quyền hạn tại SQL Server; tiếp đó, **Chương 3** sẽ dựa trên các yêu cầu nghiệp vụ phức tạp đã phân tích ở Chương 1 cùng các giới hạn của phân quyền mức bảng tại Chương 2 để thiết kế và cài đặt các đối tượng dữ liệu chuyên biệt trong Hệ quản trị CSDL SQL Server.

---

## CHƯƠNG 2. THIẾT KẾ PHÂN QUYỀN ỨNG DỤNG

### 2.1. Tổng quan về các mô hình phân quyền

Trong các hệ thống thông tin quản lý nói chung và hệ thống quản lý hồ sơ nhân sự nói riêng, dữ liệu thường chứa nhiều thông tin nhạy cảm mang tính cá nhân và tài chính (số căn cước công dân, mức lương cơ bản, thu nhập định mức, lịch sử hợp đồng lao động, nhật ký thay đổi dữ liệu). Do đó, bảo mật dữ liệu là yêu cầu bắt buộc và được triển khai thông qua hai cơ chế nối tiếp nhau:

- **Xác thực (Authentication):** Quá trình xác minh danh tính thực sự của người dùng trước khi cho phép truy cập hệ thống (ví dụ kiểm tra cặp tên đăng nhập và mật khẩu).
- **Ủy quyền / Phân quyền (Authorization):** Quá trình xác định chủ thể đã được xác thực được phép thực hiện thao tác nào (`SELECT`, `INSERT`, `UPDATE`, `DELETE` hoặc quyền thực thi các xử lý trong CSDL) trên những tài nguyên dữ liệu nào và trong phạm vi dòng/cột nào.

Một thiết kế phân quyền tốt phải tuân thủ hai nguyên tắc bảo mật nền tảng: **Nguyên tắc đặc quyền tối thiểu (Principle of Least Privilege)** — mỗi tài khoản chỉ được cấp đúng tập quyền nhỏ nhất đủ để hoàn thành nhiệm vụ, và **Nguyên tắc phân tách trách nhiệm (Separation of Duties)** — tách bạch quyền quản trị kỹ thuật hệ thống với quyền vận hành nghiệp vụ và quyền kiểm toán để ngăn ngừa gian lận hoặc sửa đổi dấu vết.

Nếu việc kiểm tra phân quyền chỉ đặt ở giao diện hoặc mã nguồn ứng dụng Web (ví dụ ứng dụng luôn kết nối CSDL bằng một tài khoản duy nhất có quyền cao như `sa` hoặc `db_owner`, còn việc ẩn/hiện nút bấm hay lọc dữ liệu do mã nguồn tầng ứng dụng tự quyết định), hệ thống sẽ tồn tại rủi ro lớn: chỉ cần một lỗ hổng ở tầng ứng dụng hoặc một người dùng kết nối trực tiếp vào CSDL qua công cụ quản trị (như SSMS), toàn bộ rào cản phân quyền sẽ bị vô hiệu hóa. Vì vậy, phân quyền cần được thực thi trực tiếp tại **Hệ quản trị CSDL (DBMS)** để đảm bảo tính nhất quán trên mọi kênh truy cập.

**Các mô hình điều khiển truy cập phổ biến:**

- **DAC (Discretionary Access Control – Điều khiển truy cập tùy ý):** Quyền truy cập được cấp hoặc thu hồi trực tiếp từ chủ sở hữu đối tượng cho từng người dùng hoặc nhóm người dùng thông qua các câu lệnh ngôn ngữ điều khiển dữ liệu DCL (`GRANT`, `REVOKE`, `DENY`). Mô hình này đơn giản, linh hoạt ở quy mô nhỏ nhưng khó bảo trì và dễ phát sinh cấp quyền dư thừa khi số lượng người dùng và bảng dữ liệu tăng lên.
- **MAC (Mandatory Access Control – Điều khiển truy cập bắt buộc):** Hệ thống áp đặt chính sách bảo mật cố định dựa trên nhãn phân loại độ mật của dữ liệu và mức độ tin cậy của chủ thể. Người dùng không thể tự ý chia sẻ hoặc chuyển tiếp quyền. MAC có mức độ an toàn rất cao nhưng cứng nhắc và ít linh hoạt với các hệ thống quản lý hành chính – doanh nghiệp thông thường.
- **RBAC (Role-Based Access Control – Điều khiển truy cập dựa trên vai trò):** Quyền hạn không gán rời rạc cho từng cá nhân mà được gom vào các **Vai trò (Role)** tương ứng với chức trách trong tổ chức (Quản trị hệ thống, Cán bộ nhân sự, Trưởng đơn vị, Nhân viên). Người dùng được gán vào vai trò phù hợp và thừa hưởng toàn bộ tập quyền của vai trò đó. Khi thay đổi vị trí công tác, quản trị viên chỉ cần đổi vai trò của người dùng mà không phải cấp lại từng quyền lẻ.
- **Kiểm soát mức dòng và mức cột (Row-Level & Column-Level Security – Data Scope):** Là lớp bảo vệ chi tiết bổ sung cho RBAC/DAC, cho phép giới hạn **dòng dữ liệu** mà người dùng được nhìn thấy theo ngữ cảnh danh tính (ví dụ chỉ xem nhân sự thuộc đơn vị mình phụ trách hoặc chỉ xem bản ghi của chính mình) và **che giấu các cột nhạy cảm** (như `CitizenID`, `BaseSalary`, thu nhập định mức) ngay cả khi nhiều vai trò cùng tiếp cận cùng một tập thông tin nhân sự.

**Bảng 2.1. So sánh các mô hình điều khiển truy cập**

| Mô hình | Cơ chế gán quyền | Ưu điểm nổi bật | Hạn chế | Mức độ áp dụng trong hệ thống |
|---|---|---|---|---|
| **DAC** | Cấp/thu hồi trực tiếp bằng `GRANT` / `REVOKE` / `DENY` trên từng tài nguyên | Triển khai trực tiếp bằng DCL chuẩn SQL, kiểm soát chi tiết từng thao tác | Khó quản trị nếu gán trực tiếp cho từng người dùng lẻ | Áp dụng kết hợp để gán tập lệnh `GRANT`/`DENY` cho các vai trò trên từng bảng cơ sở |
| **MAC** | Đối chiếu nhãn bảo mật cố định giữa chủ thể và dữ liệu | Mức an toàn cao nhất, chống rò rỉ quyền tùy tiện | Cứng nhắc, phức tạp khi áp dụng cho nghiệp vụ quản lý thông thường | Không áp dụng nguyên bản; tham khảo tinh thần áp đặt chính sách bắt buộc tại CSDL |
| **RBAC** | Gom quyền vào `Role`, gán người dùng vào `Role` | Quản trị tập trung, dễ mở rộng, khớp cơ cấu tổ chức, dễ kiểm toán | Chưa tự động tách biệt phạm vi dữ liệu giữa hai người dùng cùng vai trò (ví dụ hai trưởng khoa khác nhau) | **Mô hình xương sống** với 4 `DATABASE ROLE` thật trong SQL Server |
| **Row / Column-Level Security** | Lọc dòng và che cột động dựa trên danh tính phiên (`USER_NAME()`, `IS_ROLEMEMBER()`) | Giải quyết triệt để phân quyền theo phạm vi đơn vị/cá nhân và bảo vệ cột nhạy cảm | Không thể thực hiện chỉ bằng lệnh `GRANT`/`DENY` mức bảng; đòi hỏi thiết kế các lớp truy xuất trung gian trong CSDL | **Áp dụng làm quy tắc phạm vi dữ liệu** cho 4 vai trò (làm cơ sở thiết kế các đối tượng dữ liệu ở Chương 3) |

**Kiến trúc bảo mật phân cấp của Microsoft SQL Server:**

Microsoft SQL Server tổ chức hệ thống bảo mật theo ba thành phần cốt lõi: **Principals** (chủ thể được cấp quyền gồm `Server Login`, `Database User`, `Database Role`), **Securables** (tài nguyên cần bảo vệ ở nhiều cấp độ như máy chủ, cơ sở dữ liệu, lược đồ, các bảng dữ liệu và các đối tượng truy xuất, xử lý dữ liệu khác trong CSDL) và **Permissions** (các quyền thao tác được điều khiển bằng `GRANT`, `REVOKE`, `DENY`). Luồng kiểm tra quyền diễn ra theo thứ tự phân cấp:

> `Server Login` (xác thực ở mức máy chủ) → `Database User` (ánh xạ vào CSDL cụ thể) → `Database Role` (thừa hưởng quyền theo vai trò) → `Object Permission (GRANT / DENY)` (quyền mức đối tượng) → `Row/Column-Level Access Control` (lọc dòng và che cột theo phạm vi dữ liệu).

Trong SQL Server, hai quy tắc kỹ thuật đặc biệt quan trọng cần nắm vững khi thiết kế bảo mật:
1. **Quy tắc ưu tiên của `DENY`:** Nếu một chủ thể vừa được `GRANT` vừa bị `DENY` cùng một quyền (trực tiếp hoặc gián tiếp qua Role), lệnh **`DENY` luôn có độ ưu tiên cao hơn** và sẽ chặn hoàn toàn thao tác đó (trả về mã lỗi `229 – permission denied`).
2. **Cơ chế Chuỗi sở hữu (Ownership Chaining):** Khi một đối tượng truy xuất hoặc xử lý dữ liệu trong CSDL có cùng chủ sở hữu (ví dụ cùng thuộc lược đồ `dbo`) với các bảng nền mà nó tham chiếu, SQL Server cho phép người dùng sử dụng đối tượng đó mà không cần có quyền truy cập trực tiếp trên bảng nền. Cơ chế này là nền tảng cho phép hệ thống áp đặt lệnh **`DENY` hoàn toàn trên các bảng gốc nhạy cảm hoặc bảng nhật ký kiểm toán**, buộc người dùng tiếp cận dữ liệu thông qua các lớp truy xuất trung gian có kiểm soát phạm vi và cho phép hệ thống tự động ghi nhận vết kiểm toán mà không cần mở quyền ghi trực tiếp trên bảng nhật ký.

**Định hướng lựa chọn mô hình cho hệ thống:** Hệ thống quản lý hồ sơ nhân sự, phân công phòng ban và hợp đồng lao động tại Trường Đại học Thủy lợi áp dụng mô hình kết hợp **RBAC + DAC + Kiểm soát phạm vi mức dòng/cột (Data Scope)** thực thi 100% tại Microsoft SQL Server, không xây dựng bảng quyền giả lập ở tầng ứng dụng.

---

### 2.2. Thiết kế phân quyền cho hệ thống

**Kiến trúc thực thi phân quyền đồng nhất giữa Ứng dụng Web và SSMS:**

Hệ thống áp dụng nguyên tắc **"mỗi người dùng là một `SQL Server Login` và `Database User` thật"**. Ứng dụng ExpressJS tuyệt đối không sử dụng tài khoản quyền cao dùng chung như `sa` hay `db_owner` để kết nối CSDL. Khi người dùng đăng nhập qua biểu mẫu `/login`, máy chủ ứng dụng sử dụng chính tên đăng nhập và mật khẩu đó để mở một `ConnectionPool` riêng biệt (lưu ánh xạ `Map<sessionId, sql.ConnectionPool>` trên RAM và đóng ngay khi đăng xuất). Nhờ vậy, dù người dùng thao tác qua giao diện Web hay mở trực tiếp SQL Server Management Studio (SSMS) bằng cùng tài khoản đó, mọi truy vấn đều đi qua chung một bộ máy kiểm soát bảo mật của SQL Server.

**Biểu đồ 2.1. Kiến trúc thực thi phân quyền đồng nhất tại SQL Server**

```mermaid
flowchart TD
    UI["Giao diện Web (ExpressJS + EJS MVC)"] --> Auth["Kết nối mssql bằng chính SQL Login của phiên người dùng"]
    SSMS["Truy cập trực tiếp trên SSMS bằng SQL Login"] --> Engine["Bộ máy bảo mật SQL Server (Security Engine)"]
    Auth --> Engine
    Engine --> CheckRole["Xác định Database Role (role_admin / role_hr / role_dept_manager / role_employee)"]
    CheckRole --> DCL["Kiểm tra quyền DCL (GRANT / DENY) trực tiếp trên 7 bảng cơ sở"]
    DCL --> Policy["Áp đặt chính sách phạm vi dòng, che cột nhạy cảm & tách biệt kiểm toán (Cơ sở cho Chương 3)"]
    Policy --> Base["CSDL 7 bảng chuẩn 3NF"]
```

**Thiết kế 4 vai trò CSDL (`DATABASE ROLE`) theo nguyên tắc phân tách trách nhiệm:**

Bốn nhóm người dùng của bài toán được ánh xạ 1–1 thành bốn `DATABASE ROLE` thật trong SQL Server (tạo bằng lệnh `CREATE ROLE`), mỗi vai trò có ranh giới quyền hạn rõ ràng trên 7 bảng cơ sở và phạm vi dữ liệu riêng biệt:

1. **`role_admin` (Quản trị hệ thống):** Chịu trách nhiệm tạo mới `SQL Login` / `Database User`, ánh xạ tài khoản với hồ sơ nhân sự trên bảng `UserAccounts`, gán hoặc thay đổi vai trò cho người dùng trong 4 vai trò CSDL, theo dõi cấu hình phân quyền thực tế từ danh mục hệ thống (`sys.database_principals`, `sys.database_role_members`, `sys.database_permissions`) và chỉ đọc bảng nhật ký kiểm toán `AuditLogs`. Theo nguyên tắc đặc quyền tối thiểu, tài khoản quản trị chỉ được cấp nhóm quyền quản trị tài khoản cần thiết (`ALTER ANY LOGIN` ở mức máy chủ; `ALTER ANY USER`, `ALTER ANY ROLE` ở mức CSDL), tuyệt đối **không** cấp `sa` hay `sysadmin`. Trên dữ liệu nghiệp vụ, `role_admin` chỉ được đọc hai bảng danh mục `Departments`, `Positions` và được xem thông tin tổng quan nhân sự toàn trường (nhưng bắt buộc ẩn mức lương cơ bản và thu nhập định mức); đồng thời bị **`DENY`** truy cập trực tiếp các bảng nghiệp vụ `Employees`, `EmployeeDepartments`, `Contracts` và bị **`DENY INSERT, UPDATE, DELETE`** trên `AuditLogs` để không thể tự ý thêm, sửa hay xóa bằng chứng kiểm toán.
2. **`role_hr` (Cán bộ quản lý nhân sự – Phòng Tổ chức cán bộ):** Phụ trách vận hành toàn bộ nghiệp vụ nhân sự trên phạm vi toàn trường (`ALL`), bao gồm quyền xem, thêm mới và cập nhật trực tiếp trên 5 bảng nghiệp vụ (`Departments`, `Positions`, `Employees`, `EmployeeDepartments`, `Contracts`). Vai trò này được phép tra cứu, lọc danh sách nhân sự toàn trường, xem mức lương cơ bản cùng thu nhập định mức của mọi cán bộ và là vai trò duy nhất được khởi phát quy trình chấm dứt làm việc khi cán bộ nghỉ việc. Để bảo toàn dữ liệu lịch sử và bảo đảm nguyên tắc phân tách trách nhiệm, `role_hr` bị **`DENY DELETE`** trên cả 5 bảng nghiệp vụ (chỉ được chuyển trạng thái, không được xóa vật lý) và bị **`DENY`** hoàn toàn mọi truy cập trực tiếp trên hai bảng `UserAccounts` và `AuditLogs` (không được tự ý quản trị tài khoản SQL và không được xem hay can thiệp vào nhật ký kiểm toán).
3. **`role_dept_manager` (Trưởng đơn vị – Khoa/Phòng):** Chỉ được đọc trực tiếp hai bảng danh mục `Departments` và `Positions`, đồng thời chỉ được tra cứu và lọc danh sách những nhân sự đang công tác chính hoặc kiêm nhiệm tại các đơn vị mà chính trưởng đơn vị đó đang công tác (mỗi nhân sự chỉ hiển thị một lần, không bị lặp dòng). Nhằm ngăn ngừa nguy cơ xem vượt phạm vi đơn vị hoặc tiếp cận thông tin nhạy cảm, `role_dept_manager` bị **`DENY`** hoàn toàn truy cập trực tiếp trên 5 bảng `Employees`, `EmployeeDepartments`, `Contracts`, `UserAccounts` và `AuditLogs`; mọi dữ liệu tổng quan trả về cho vai trò này phải tự động che giấu số căn cước công dân (`CitizenID`), mức lương cơ bản (`BaseSalary`) và thu nhập định mức, đồng thời không được phép thực hiện thao tác tính thu nhập hay chấm dứt làm việc của cán bộ.
4. **`role_employee` (Nhân viên / Giảng viên):** Chỉ có nhu cầu tra cứu thông tin của chính bản thân mình gồm hồ sơ cá nhân, các đơn vị đang công tác chính hoặc kiêm nhiệm, trạng thái hợp đồng hiện hành và thu nhập định mức hằng tháng. Để cô lập hoàn toàn dữ liệu giữa các cán bộ và bảo vệ dữ liệu nội bộ, `role_employee` bị **`DENY` hoàn toàn trên cả 7 bảng cơ sở**; mọi quyền đọc thông tin cá nhân và xem thu nhập định mức đều phải bị ràng buộc chặt chẽ theo đúng danh tính tài khoản đang đăng nhập (`USER_NAME()`), không được phép tra cứu danh sách tập thể hay thực hiện bất kỳ thao tác thay đổi dữ liệu nào.

**Bảng 2.2. Ma trận phân quyền chức năng và phạm vi dữ liệu**

| Chức năng | `role_admin` | `role_hr` | `role_dept_manager` | `role_employee` |
|---|---|---|---|---|
| Quản trị SQL Login / User & Gán Role | Toàn quyền (quyền tối thiểu) | Không | Không | Không |
| Xem ma trận quyền thực tế từ danh mục hệ thống (`sys.database_*`) | Có | Không | Không | Không |
| Xem nhật ký kiểm toán (`AuditLogs`) | Toàn hệ thống (Chỉ đọc) | Không | Không | Không |
| Thêm / Sửa / Xóa trực tiếp `AuditLogs` | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** |
| Quản lý danh mục phòng ban và chức vụ (`Departments`, `Positions`) | Xem | Toàn quyền (không xóa vật lý) | Xem | Không (chỉ xem đơn vị công tác của bản thân) |
| Xem thông tin tổng quan nhân sự | Toàn trường (ẩn lương & thu nhập) | Toàn trường (`ALL`) | Đơn vị mình công tác/kiêm nhiệm (không trùng dòng, che số CCCD) | Chỉ hồ sơ cá nhân (`SELF`) |
| Tìm kiếm, lọc danh sách nhân sự (theo từ khóa, đơn vị chính/kiêm nhiệm, chức vụ) | Không | Toàn trường (`ALL`) | Trong phạm vi đơn vị mình công tác/kiêm nhiệm | Không |
| Thêm mới / Cập nhật hồ sơ nhân sự | Không | Có | Không | Không |
| Xóa vật lý dữ liệu nghiệp vụ (phòng ban, chức vụ, hồ sơ, phân công, hợp đồng) | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** | **Cấm (`DENY`)** |
| Quản lý phân công & kiêm nhiệm nhiều phòng ban | Không | Toàn quyền (thêm/sửa/kết thúc) | Không | Không |
| Xem mức lương cơ bản & thu nhập định mức hằng tháng | Không (bị che giấu) | Toàn trường | **Cấm (bị che giấu)** | Chỉ của bản thân (`SELF`) |
| Thêm mới / Cập nhật hợp đồng lao động | Không | Có (bắt buộc kiểm tra quy tắc hợp đồng và tự động ghi nhật ký kiểm toán) | Không | Không |
| Chấm dứt làm việc & khóa quyền đăng nhập | Không | Có (xử lý đồng bộ hợp đồng, mọi phân công, trạng thái hồ sơ và thu hồi quyền kết nối) | Không | Không |

**Bảng 2.3. Ma trận phân quyền trực tiếp trên 7 bảng cơ sở (DCL: `GRANT` / `DENY`)**

| Bảng cơ sở (Chương 1) | `role_admin` | `role_hr` | `role_dept_manager` | `role_employee` |
|---|---|---|---|---|
| `Departments` | `GRANT SELECT` | `GRANT SELECT, INSERT, UPDATE` (`DENY DELETE`) | `GRANT SELECT` | `DENY` |
| `Positions` | `GRANT SELECT` | `GRANT SELECT, INSERT, UPDATE` (`DENY DELETE`) | `GRANT SELECT` | `DENY` |
| `Employees` | `DENY` | `GRANT SELECT, INSERT, UPDATE` (`DENY DELETE`) | `DENY` | `DENY` |
| `EmployeeDepartments` | `DENY` | `GRANT SELECT, INSERT, UPDATE` (`DENY DELETE`) | `DENY` | `DENY` |
| `Contracts` | `DENY` | `GRANT SELECT, INSERT, UPDATE` (`DENY DELETE`) | `DENY` | `DENY` |
| `UserAccounts` | `GRANT SELECT, INSERT, UPDATE` | `DENY` | `DENY` | `DENY` |
| `AuditLogs` | `GRANT SELECT` (`DENY INSERT, UPDATE, DELETE`) | `DENY` | `DENY` | `DENY` |

*Nhận xét từ Bảng 2.3:* Ma trận phân quyền trực tiếp ở mức bảng đã thiết lập một hàng rào bảo vệ nghiêm ngặt: mọi thao tác xóa vật lý đều bị chặn hoàn toàn; không vai trò nào có thể tự ý sửa đổi bằng chứng kiểm toán trên `AuditLogs`; hai vai trò `role_dept_manager` và `role_employee` hoàn toàn không thể đọc trực tiếp các bảng chứa thông tin nhạy cảm (`Employees`, `EmployeeDepartments`, `Contracts`); đồng thời `role_hr` bị cách ly khỏi hai bảng bảo mật hệ thống (`UserAccounts`, `AuditLogs`).

**Quy tắc kiểm soát phạm vi dữ liệu mức dòng (Row-Level) và che giấu cột nhạy cảm (Column-Level):**

Bên cạnh phân quyền ở mức bảng, hệ thống quy định rõ chính sách kiểm soát chi tiết theo từng dòng và từng cột dựa trên danh tính phiên đang kết nối (`USER_NAME()`) và vai trò hiện hành (`IS_ROLEMEMBER()`):

- **Phạm vi dữ liệu mức dòng (Row-Level Data Scope):**
  - **Phạm vi toàn trường (`ALL`) – áp dụng cho `role_admin` và `role_hr`:** Được phép nhìn thấy toàn bộ danh sách hồ sơ nhân sự trong Nhà trường.
  - **Phạm vi đơn vị (`DEPARTMENT`) – áp dụng cho `role_dept_manager`:** Do quan hệ giữa nhân sự và đơn vị là quan hệ nhiều–nhiều (một cán bộ có một đơn vị công tác chính và có thể kiêm nhiệm tại một hoặc nhiều đơn vị khác), trưởng đơn vị chỉ được nhìn thấy những nhân sự có ít nhất một phân công đang hiệu lực (`Status = 'Active'`) tại bất kỳ đơn vị nào mà chính trưởng đơn vị đó cũng đang có phân công hiệu lực (với tài khoản trong `UserAccounts` khớp `USER_NAME()` và chưa bị khóa `IsLocked = 0`). Quy tắc phải đảm bảo bao quát đủ cả nhân sự công tác chính lẫn nhân sự kiêm nhiệm, đồng thời **không làm trùng lặp bản ghi** ngay cả khi trưởng đơn vị và nhân sự cùng công tác hoặc kiêm nhiệm chung tại nhiều đơn vị.
  - **Phạm vi cá nhân (`SELF`) – áp dụng cho `role_employee`:** Chỉ được nhìn thấy duy nhất bản ghi hồ sơ nhân sự gắn với chính tên tài khoản đang kết nối trong bảng `UserAccounts` ở trạng thái chưa bị khóa (`IsLocked = 0`), tuyệt đối không thể nhìn thấy dữ liệu của bất kỳ cán bộ nào khác.
- **Quy tắc che giấu cột nhạy cảm (Column-Level Masking):**
  - **Số căn cước công dân (`CitizenID`):** Chỉ hiển thị đối với `role_hr`, `role_admin` và chính chủ `role_employee`; bắt buộc che giấu (trả về giá trị rỗng `NULL` hoặc chuỗi che) đối với `role_dept_manager`.
  - **Mức lương cơ bản (`BaseSalary`) và thu nhập định mức hằng tháng:** Là thông tin tài chính nhạy cảm, chỉ hiển thị đối với `role_hr` (toàn trường) và chính chủ `role_employee` (cá nhân); bắt buộc ẩn hoàn toàn (trả về `NULL`) đối với `role_dept_manager` và `role_admin`.

**Kịch bản cài đặt phân quyền nền tảng bằng T-SQL (`database/security/01_roles_logins_permissions.sql`):**

Phần phân quyền nền tảng gồm tạo 4 vai trò CSDL, thiết lập quyền DCL trực tiếp trên 7 bảng cơ sở và khởi tạo tài khoản đăng nhập mẫu được cài đặt bằng kịch bản T-SQL như sau:

```sql
-- 1. Tạo 4 Database Roles thật trong SQL Server
CREATE ROLE role_admin;
CREATE ROLE role_hr;
CREATE ROLE role_dept_manager;
CREATE ROLE role_employee;
GO

-- 2. Phân quyền trực tiếp mức Bảng trên 7 bảng cơ sở (DCL: GRANT / DENY)
-- role_admin: xem danh mục, quản trị UserAccounts, chỉ đọc AuditLogs, cấm trực tiếp bảng nghiệp vụ
GRANT SELECT ON dbo.Departments TO role_admin;
GRANT SELECT ON dbo.Positions TO role_admin;
GRANT SELECT, INSERT, UPDATE ON dbo.UserAccounts TO role_admin;
GRANT SELECT ON dbo.AuditLogs TO role_admin;
DENY INSERT, UPDATE, DELETE ON dbo.AuditLogs TO role_admin;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Employees TO role_admin;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.EmployeeDepartments TO role_admin;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Contracts TO role_admin;

-- role_hr: xem/thêm/sửa 5 bảng nghiệp vụ (cấm xóa vật lý), cấm trực tiếp UserAccounts & AuditLogs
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

-- role_dept_manager: chỉ đọc danh mục, cấm trực tiếp các bảng hồ sơ, phân công, hợp đồng, tài khoản, audit
GRANT SELECT ON dbo.Departments TO role_dept_manager;
GRANT SELECT ON dbo.Positions TO role_dept_manager;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Employees TO role_dept_manager;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.EmployeeDepartments TO role_dept_manager;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Contracts TO role_dept_manager;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.UserAccounts TO role_dept_manager;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.AuditLogs TO role_dept_manager;

-- role_employee: cấm truy cập trực tiếp hoàn toàn cả 7 bảng cơ sở
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Departments TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Positions TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Employees TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.EmployeeDepartments TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.Contracts TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.UserAccounts TO role_employee;
DENY SELECT, INSERT, UPDATE, DELETE ON dbo.AuditLogs TO role_employee;
GO

-- 3. Khởi tạo SQL Login, Database User và gán vào Database Role (minh họa)
CREATE LOGIN login_hr_01 WITH PASSWORD = N'Hr@2026!Strong', CHECK_POLICY = ON;
CREATE USER login_hr_01 FOR LOGIN login_hr_01;
ALTER ROLE role_hr ADD MEMBER login_hr_01;
GO
```

*(Lưu ý: Kịch bản trên thiết lập tầng phân quyền nền tảng ở mức vai trò, tài khoản và 7 bảng cơ sở. Các câu lệnh `GRANT`/`DENY` cho từng đối tượng truy xuất, tra cứu, tính toán và xử lý nghiệp vụ chuyên biệt sẽ được bổ sung tương ứng sau khi các đối tượng này được xây dựng ở Chương 3.)*

**Danh mục tài khoản kiểm thử và kịch bản xác minh phân quyền nền tảng:**

Để kiểm chứng cơ chế phân quyền hoạt động nhất quán trên cả giao diện Web lẫn SSMS, hệ thống xây dựng sẵn 5 tài khoản `SQL Login` / `Database User` đại diện cho đầy đủ 4 vai trò cùng các tình huống kiêm nhiệm nhiều phòng ban:

**Bảng 2.4. Danh mục tài khoản SQL Login mẫu và kịch bản kiểm thử phân quyền**

| SQL Login / User | Database Role | Phân công mẫu (`EmployeeDepartments`) | Kịch bản kiểm thử bảo mật trọng tâm |
|---|---|---|---|
| `login_admin_01` | `role_admin` | Không gắn hồ sơ (hoặc Phòng Tổ chức – Cán bộ) | Tạo `SQL Login`/`Database User` mới, đổi vai trò, đọc ma trận quyền từ `sys.database_*`, đọc `Departments`, `Positions`, `UserAccounts`, `AuditLogs`; kiểm chứng SQL Server trả lỗi `229` khi thử `DELETE FROM AuditLogs` hoặc truy vấn trực tiếp `Employees`, `Contracts` |
| `login_hr_01` | `role_hr` | Chính: Phòng Tổ chức – Cán bộ | Thực hiện xem/thêm/sửa trên 5 bảng nghiệp vụ (`Departments`, `Positions`, `Employees`, `EmployeeDepartments`, `Contracts`); kiểm chứng bị từ chối với lỗi `229` khi thử xóa vật lý (`DELETE FROM Employees`) hoặc truy vấn trực tiếp `UserAccounts`, `AuditLogs` |
| `login_mgr_cntt` | `role_dept_manager` | Chính: Khoa Công nghệ thông tin | Đọc trực tiếp hai bảng danh mục `Departments`, `Positions`; kiểm chứng bị từ chối với lỗi `229` khi truy vấn trực tiếp `Employees`, `EmployeeDepartments`, `Contracts`, `UserAccounts`, `AuditLogs` — làm căn cứ buộc trưởng đơn vị chỉ xem và lọc nhân sự thuộc Khoa CNTT (gồm cả kiêm nhiệm, không trùng dòng, bị che `CitizenID`/`BaseSalary`/thu nhập) qua lớp truy xuất kiểm soát ở Chương 3 |
| `login_emp_01` | `role_employee` | Chính: Khoa CNTT • **Kiêm nhiệm: Phòng Đào tạo** | Kiểm chứng bị từ chối với lỗi `229` khi truy vấn trực tiếp bất kỳ bảng nào trong 7 bảng gốc, bảo đảm nhân viên chỉ có thể xem đúng hồ sơ cá nhân và thu nhập định mức của bản thân qua lớp truy xuất dành riêng ở Chương 3 |
| `login_emp_02` | `role_employee` | Chính: Khoa Công trình | Kiểm thử cô lập dữ liệu chéo giữa các nhân viên (không thể tiếp cận dữ liệu của `login_emp_01`) và kiểm chứng tài khoản bị từ chối đăng nhập ngay lập tức sau khi bị thu hồi quyền kết nối (`DENY CONNECT`) khi chấm dứt làm việc |

Ngoài ra, màn hình quản trị bảo mật của `role_admin` (`/admin/security`) không đọc từ bảng cấu hình tĩnh mà truy vấn trực tiếp các bảng danh mục hệ thống (**System Catalog**) của SQL Server gồm `sys.database_principals`, `sys.database_role_members` và `sys.database_permissions` để hiển thị trung thực danh sách tài khoản, vai trò và ma trận `GRANT`/`DENY` đang có hiệu lực thực tế trong CSDL.

**Từ thiết kế phân quyền đến yêu cầu xây dựng các đối tượng dữ liệu (Cơ sở phát triển Chương 3):**

Việc thiết lập 4 vai trò cùng các lệnh `GRANT`/`DENY` trực tiếp trên 7 bảng cơ sở (Bảng 2.3) là điều kiện cần để khóa chặt quyền truy cập vào dữ liệu gốc, nhưng bản thân phân quyền mức bảng chỉ kiểm soát được việc **được phép hay bị cấm thao tác trên cả một bảng**. Khi đối chiếu Bảng 2.3 với các yêu cầu nghiệp vụ tại Bảng 2.2 và quy tắc phạm vi mức dòng/mức cột ở trên, phát sinh **5 bài toán bảo mật và nghiệp vụ chuyên sâu** mà phân quyền mức bảng đơn thuần không thể tự giải quyết — đây chính là **cơ sở trực tiếp để thiết kế 5 đối tượng dữ liệu trong Chương 3**:

1. **Bài toán cung cấp góc nhìn tổng quan nhân sự có lọc dòng và che cột theo vai trò (Cơ sở cho mục `3.1`):** Theo Bảng 2.3, `role_admin`, `role_dept_manager` và `role_employee` đều bị `DENY` trực tiếp trên `Employees`, `EmployeeDepartments` và `Contracts`, trong khi nghiệp vụ yêu cầu mỗi vai trò vẫn phải xem được tập thông tin tổng hợp phù hợp với phạm vi (`ALL` ẩn lương với quản trị viên; `DEPARTMENT` theo quan hệ kiêm nhiệm nhiều–nhiều không trùng dòng và ẩn số CCCD/lương/thu nhập với trưởng đơn vị; `SELF` với nhân viên). Do đó, Chương 3 cần xây dựng một lớp tổng hợp dữ liệu nhân sự trung gian đặt trong CSDL, tự nhận diện danh tính và vai trò đang kết nối (`USER_NAME()`, `IS_ROLEMEMBER()`), tự lọc đúng phạm vi dòng và che các cột nhạy cảm, vận dụng cơ chế chuỗi sở hữu để cấp quyền đọc an toàn cho cả 4 vai trò mà không phải mở quyền trên bảng gốc.
2. **Bài toán tìm kiếm và lọc nhân sự có tham số theo phạm vi quyền và quan hệ kiêm nhiệm (Cơ sở cho mục `3.2`):** Cả `role_hr` và `role_dept_manager` đều cần lọc danh sách nhân sự theo nhiều tiêu chí kết hợp (từ khóa, đơn vị công tác bao gồm cả kiêm nhiệm, chức vụ, trạng thái làm việc). Tuy nhiên, `role_dept_manager` bị cấm truy vấn trực tiếp `Employees` và `EmployeeDepartments` nên không thể tự ghép bảng để lọc theo đơn vị kiêm nhiệm mà không phá vỡ rào chắn bảo mật hoặc gây trùng lặp dòng kết quả. Vì vậy, Chương 3 cần xây dựng một quy trình xử lý tra cứu có tham số ngay trong CSDL, kế thừa toàn bộ quy tắc lọc phạm vi và che cột theo vai trò người gọi, hỗ trợ lọc chính xác cả nhân sự công tác chính lẫn kiêm nhiệm mà không lặp bản ghi, rồi cấp quyền thực thi riêng cho `role_hr` và `role_dept_manager` (từ chối đối với `role_admin` và `role_employee`).
3. **Bài toán đóng gói công thức tính thu nhập định mức và phân quyền tách biệt (Cơ sở cho mục `3.3`):** Thu nhập định mức hằng tháng được xác định từ mức lương cơ bản của hợp đồng đang hiệu lực kết hợp với hệ số phụ cấp chức vụ cao nhất trong tất cả các phân công đang hiệu lực của cán bộ (không cộng dồn phụ cấp khi kiêm nhiệm). Theo chính sách bảo mật, chỉ `role_hr` (toàn trường) và `role_employee` (cá nhân) được phép tiếp cận con số này, trong khi `role_employee` lại bị `DENY` trực tiếp trên `Contracts`, `EmployeeDepartments` và `Positions`, còn `role_admin` và `role_dept_manager` bị cấm xem. Do đó, Chương 3 cần xây dựng một đơn vị tính toán thu nhập định mức đóng gói trong CSDL để tái sử dụng thống nhất và cấp quyền thực thi tách biệt chỉ cho `role_hr` và `role_employee`.
4. **Bài toán tự động kiểm tra ràng buộc hợp đồng liên bảng và ghi vết kiểm toán bất khả xâm phạm (Cơ sở cho mục `3.4`):** Để bảo đảm nguyên tắc phân tách trách nhiệm, `role_hr` có quyền thêm mới và cập nhật `Contracts` nhưng bị `DENY` hoàn toàn bảng `AuditLogs`, còn `role_admin` chỉ được đọc `AuditLogs`. Trong khi đó, mọi thao tác thêm/sửa hợp đồng (dù qua ứng dụng Web hay trực tiếp trên SSMS) đều phải tự động chặn các vi phạm nghiệp vụ liên bảng (như ký hợp đồng cho nhân sự đã nghỉ việc hoặc tạo hai hợp đồng đang hiệu lực chồng lấn thời gian) và tự động ghi dữ liệu trước/sau kèm danh tính tài khoản thực thi vào `AuditLogs`. Do đó, Chương 3 cần xây dựng một cơ chế tự động phản ứng khi dữ liệu bảng `Contracts` thay đổi, tận dụng chuỗi sở hữu (Ownership Chaining) để vừa kiểm tra nghiệp vụ vừa âm thầm ghi vết vào `AuditLogs` mà không phải nới lỏng lệnh `DENY` trên `AuditLogs` đối với `role_hr`.
5. **Bài toán thực hiện quy trình chấm dứt làm việc đồng bộ nguyên tử kèm khóa tài khoản vượt ranh giới quyền (Cơ sở cho mục `3.5`):** Khi cán bộ nghỉ việc, `role_hr` là người thực hiện nghiệp vụ nhưng chỉ có quyền cập nhật trên `Contracts`, `EmployeeDepartments`, `Employees`, còn bảng `UserAccounts` bị `DENY` và quyền thu hồi kết nối CSDL (`DENY CONNECT`) không thuộc thẩm quyền quản trị tự do của `role_hr`. Nếu thực hiện rời rạc nhiều bước có thể dẫn tới mất đồng bộ giữa dữ liệu và quyền đăng nhập; ngược lại nếu cấp thẳng quyền quản trị tài khoản cho `role_hr` sẽ vi phạm nguyên tắc đặc quyền tối thiểu. Vì vậy, Chương 3 cần xây dựng một quy trình xử lý chấm dứt làm việc trọn gói theo nguyên tắc "tất cả hoặc không có gì", có khóa chống xung đột đồng thời, xử lý đồng bộ hợp đồng, toàn bộ phân công chính/kiêm nhiệm, trạng thái hồ sơ, đánh dấu khóa trong `UserAccounts` và thu hồi quyền `CONNECT` dưới ngữ cảnh thực thi đặc quyền tối thiểu, rồi chỉ cấp quyền thực thi quy trình này cho duy nhất `role_hr`.

**Bảng 2.5. Tổng hợp các khoảng trống phân quyền mức bảng làm cơ sở phát triển Chương 3**

| STT | Ràng buộc phân quyền đặt ra ở Chương 2 | Giới hạn nếu chỉ dùng `GRANT`/`DENY` mức bảng | Yêu cầu thiết kế làm cơ sở cho Chương 3 |
|---|---|---|---|
| 1 | `role_admin`, `role_dept_manager`, `role_employee` bị `DENY` bảng gốc nhưng vẫn cần xem tổng quan theo phạm vi (`ALL` / `DEPARTMENT` không trùng dòng / `SELF`) và che cột nhạy cảm | `GRANT`/`DENY` mức bảng không lọc được từng dòng theo quan hệ kiêm nhiệm nhiều–nhiều và không che được từng cột theo vai trò | Xây dựng lớp tổng hợp dữ liệu nhân sự trung gian tự lọc phạm vi, che cột nhạy cảm và cấp quyền đọc an toàn cho 4 vai trò (triển khai ở mục `3.1`) |
| 2 | `role_hr` và `role_dept_manager` cần lọc nhân sự theo từ khóa, đơn vị (cả chính lẫn kiêm nhiệm), chức vụ, trạng thái; riêng `role_dept_manager` bị `DENY` bảng gốc | Trưởng đơn vị không thể tự ghép bảng để lọc theo đơn vị kiêm nhiệm mà không phá vỡ rào chắn `DENY` hoặc gây trùng dòng | Xây dựng quy trình tra cứu có tham số kế thừa bộ lọc phạm vi và che cột, cấp quyền thực thi riêng cho `role_hr` và `role_dept_manager` (triển khai ở mục `3.2`) |
| 3 | Chỉ `role_hr` và `role_employee` được xem thu nhập định mức từ lương cơ bản và hệ số phụ cấp cao nhất; `role_employee` lại bị `DENY` các bảng nguồn | Nhân viên không thể tự tính trực tiếp từ bảng gốc; cần tách biệt quyền tính toán để chặn `role_admin` và `role_dept_manager` | Xây dựng đơn vị tính toán thu nhập định mức đóng gói công thức nghiệp vụ và cấp quyền thực thi tách biệt cho `role_hr` và `role_employee` (triển khai ở mục `3.3`) |
| 4 | `role_hr` được thêm/sửa `Contracts` nhưng bị `DENY` `AuditLogs`; mọi thay đổi hợp đồng phải tự kiểm tra quy tắc liên bảng và ghi vết không thể sửa xóa | `GRANT`/`DENY` và ràng buộc cột đơn giản không chặn được hợp đồng chồng lấn thời gian và không tự ghi vết vào bảng đang bị `DENY` | Xây dựng cơ chế tự động kiểm tra tính hợp lệ và ghi vết biến động hợp đồng vào `AuditLogs` qua chuỗi sở hữu (triển khai ở mục `3.4`) |
| 5 | `role_hr` cần chấm dứt đồng bộ hợp đồng, mọi phân công, hồ sơ, khóa `UserAccounts` và thu hồi `CONNECT` dù bị `DENY` `UserAccounts` và không có quyền quản trị tài khoản | Thao tác rời rạc dễ gây sai lệch dữ liệu–quyền đăng nhập; mở quyền quản trị tài khoản cho `role_hr` lại phá vỡ nguyên tắc đặc quyền tối thiểu | Xây dựng quy trình chấm dứt làm việc nguyên tử ("tất cả hoặc không có gì") với ngữ cảnh thực thi đặc quyền tối thiểu, chỉ cấp quyền cho `role_hr` (triển khai ở mục `3.5`) |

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
