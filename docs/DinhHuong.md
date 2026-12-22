# ĐỊNH HƯỚNG ĐỀ TÀI VÀ MÔ HÌNH PHÂN QUYỀN

**Học phần:** Hệ quản trị cơ sở dữ liệu  
**Bối cảnh:** Trường Đại học Thủy lợi  
**Trạng thái:** Bản định hướng để các thành viên đọc và thảo luận

---

## 1. Bối cảnh và yêu cầu bài tập lớn

Theo đề cương giảng viên cung cấp, nhóm cần xây dựng một ứng dụng quản lý có áp dụng mô hình phân quyền bảo mật.

Các nội dung chính cần thực hiện:

- Phân tích và thiết kế hệ thống quản lý.
- Thiết kế cơ sở dữ liệu quan hệ, biểu đồ ERD và mô tả thuộc tính.
- Thiết kế mô hình phân quyền cho ứng dụng.
- Xây dựng và ứng dụng các đối tượng SQL Server:
  - View.
  - Stored Procedure.
  - Function.
  - Trigger.
  - Transaction.
- Hoàn thiện mã nguồn ứng dụng, mã nguồn CSDL và báo cáo.

Báo cáo có riêng **Chương 2 – Thiết kế phân quyền ứng dụng**, gồm:
- 2.1. Tổng quan về các mô hình phân quyền.
- 2.2. Thiết kế phân quyền cho hệ thống.

Vì vậy, phân quyền không nên chỉ là chức năng phụ trợ mà phải được xem là một nội dung thiết kế quan trọng của đề tài.

## 2. Định hướng lựa chọn đề tài

Sau khi cân nhắc phạm vi và số lượng bảng dữ liệu, nhóm định hướng lựa chọn:

**Hệ thống quản lý hồ sơ nhân sự và hợp đồng lao động tại Trường Đại học Thủy lợi.**

### 2.1. Lý do lựa chọn

Phương án này được ưu tiên vì:

1. Phạm vi nghiệp vụ đủ nhỏ để nhóm 5 thành viên có thể phân tích, thiết kế và triển khai.
2. Có các đối tượng dữ liệu rõ ràng: đơn vị, chức vụ, nhân viên, hợp đồng và tài khoản.
3. Có nhiều nhóm người dùng với trách nhiệm khác nhau, phù hợp để thiết kế mô hình phân quyền.
4. Có thể kết hợp phân quyền theo vai trò và phạm vi dữ liệu.
5. Có các nghiệp vụ phù hợp để áp dụng View, Stored Procedure, Function, Trigger và Transaction trong SQL Server.

### 2.2. Phạm vi nghiệp vụ

Hệ thống tập trung vào hai nghiệp vụ chính:

- Quản lý hồ sơ nhân sự.
- Quản lý hợp đồng lao động.

Các chức năng dự kiến:

- Quản lý danh sách đơn vị.
- Quản lý chức vụ.
- Quản lý hồ sơ nhân sự.
- Quản lý hợp đồng của từng nhân sự.
- Quản lý tài khoản đăng nhập.
- Quản lý vai trò và quyền hạn.
- Tra cứu và thống kê thông tin trong phạm vi được cấp quyền.

**Không đưa vào phạm vi triển khai ban đầu:** chấm công, tính lương, tuyển dụng, đào tạo, đánh giá nhân sự và quy trình điều chuyển phức tạp.

Mục tiêu là giữ đề tài tập trung, tránh mở rộng quá nhiều nghiệp vụ dẫn đến tăng số bảng và khối lượng kiểm thử.

## 3. Định hướng mô hình phân quyền

Nhóm dự kiến sử dụng mô hình kết hợp:

**RBAC (Role-Based Access Control) + Data Scope.**

### 3.1. RBAC – Phân quyền theo vai trò

RBAC xác định người dùng được phép thực hiện những chức năng nào dựa trên vai trò được gán cho tài khoản.

Các vai trò dự kiến:

| Vai trò | Trách nhiệm |
|---|---|
| Administrator | Quản trị tài khoản, vai trò và cấu hình hệ thống |
| HR Manager | Quản lý hồ sơ nhân sự và hợp đồng |
| Department Manager | Theo dõi nhân sự thuộc đơn vị mình |
| Employee | Tra cứu hồ sơ cá nhân theo quyền được cấp |

### 3.2. Data Scope – Phân quyền theo phạm vi dữ liệu

Data Scope xác định người dùng được phép truy cập những bản ghi dữ liệu nào.

Ví dụ:

- Administrator: được truy cập dữ liệu toàn hệ thống.
- HR Manager: được quản lý dữ liệu nhân sự và hợp đồng toàn trường.
- Department Manager: chỉ được xem dữ liệu nhân sự thuộc đơn vị mình.
- Employee: chỉ được xem hồ sơ của chính mình và những thông tin được cho phép.

Hai cơ chế có nhiệm vụ khác nhau:

- RBAC trả lời: **Người dùng được phép làm gì?**
- Data Scope trả lời: **Người dùng được phép thao tác trên dữ liệu nào?**

Việc kết hợp hai cơ chế giúp hệ thống không chỉ kiểm tra quyền chức năng mà còn giới hạn phạm vi dữ liệu.

### 3.3. Nguyên tắc kiểm tra quyền

Không chỉ ẩn hoặc hiện chức năng trên giao diện.

Khi người dùng gửi yêu cầu, hệ thống cần:

1. Kiểm tra trạng thái đăng nhập.
2. Xác định tài khoản và vai trò từ Session.
3. Kiểm tra quyền thực hiện chức năng.
4. Kiểm tra phạm vi dữ liệu được phép truy cập.
5. Chỉ thực hiện thao tác khi cả hai điều kiện đều hợp lệ.

Không tin tưởng `UserID`, `RoleID` hoặc `DepartmentID` do trình duyệt tự gửi lên để quyết định quyền truy cập.

## 4. Định hướng thiết kế cơ sở dữ liệu

Do giảng viên định hướng đề tài nhỏ, nhóm dự kiến giới hạn khoảng **5–7 bảng**.

Phương án đang được đề xuất gồm 7 bảng:

| STT | Bảng | Chức năng |
|---|---|---|
| 1 | Departments | Lưu thông tin đơn vị, khoa, phòng |
| 2 | Positions | Lưu thông tin chức vụ |
| 3 | Employees | Lưu hồ sơ nhân sự |
| 4 | Contracts | Lưu hợp đồng lao động |
| 5 | Users | Lưu tài khoản đăng nhập |
| 6 | Roles | Lưu danh sách vai trò |
| 7 | Permissions | Lưu các quyền gắn với vai trò |

### 4.1. Quan hệ dữ liệu dự kiến

- Một đơn vị có nhiều nhân sự.
- Một chức vụ có thể được nhiều nhân sự đảm nhiệm.
- Một nhân sự có thể có nhiều hợp đồng theo thời gian.
- Một nhân sự có thể liên kết với một tài khoản đăng nhập.
- Một vai trò có thể được gán cho nhiều tài khoản.
- Một vai trò có nhiều quyền hạn.

Để giữ giới hạn 7 bảng, phiên bản ban đầu dự kiến mỗi tài khoản có một vai trò chính. Bảng `Permissions` sẽ chứa `RoleID`, mã quyền và tên quyền.

Đây là phương án RBAC giản lược cho bài tập lớn, chưa hỗ trợ một tài khoản có nhiều vai trò hoặc cơ chế phân quyền phức tạp hơn.

### 4.2. Giới hạn về lịch sử dữ liệu

Bảng `Contracts` cho phép lưu nhiều hợp đồng của một nhân sự, qua đó giữ được lịch sử hợp đồng.

Tuy nhiên, thiết kế ban đầu chưa có bảng riêng để lưu toàn bộ lịch sử thay đổi đơn vị, chức vụ hoặc quá trình công tác. Không nên tuyên bố hệ thống quản lý đầy đủ lịch sử nhân sự nếu chưa bổ sung cấu trúc dữ liệu tương ứng.

## 5. Định hướng ma trận phân quyền

Ma trận dưới đây là đề xuất ban đầu, cần được nhóm thống nhất trước khi triển khai.

| Chức năng | Admin | HR Manager | Department Manager | Employee |
|---|---|---|---|---|
| Quản lý tài khoản | Toàn quyền | Không | Không | Không |
| Xem hồ sơ nhân sự | Toàn trường | Toàn trường | Đơn vị mình | Cá nhân |
| Thêm hồ sơ nhân sự | Có | Có | Không | Không |
| Chỉnh sửa hồ sơ | Có | Có | Không | Không |
| Xóa hồ sơ | Có | Theo chính sách | Không | Không |
| Quản lý hợp đồng | Có | Có | Không | Không |
| Tra cứu hợp đồng | Có | Có | Theo quyết định của nhóm | Theo quyết định của nhóm |

Nhóm cần tiếp tục xác định cụ thể:
- Có cho phép HR Manager xóa hồ sơ hay chỉ chuyển trạng thái?
- Department Manager có được xem thông tin hợp đồng của nhân sự thuộc đơn vị mình không?
- Employee được xem toàn bộ hồ sơ cá nhân hay chỉ một số trường thông tin?
- Có cần ghi nhận người thực hiện và thời điểm thay đổi dữ liệu không?

## 6. Công nghệ dự kiến

| Thành phần | Công nghệ |
|---|---|
| Frontend | HTML, CSS, JavaScript, Bootstrap |
| Backend | Node.js, ExpressJS |
| Database | Microsoft SQL Server |
| Quản trị CSDL | SQL Server Management Studio (SSMS) |
| Kết nối CSDL | Node.js package `mssql` |
| Xác thực | Session + Cookie |
| Xử lý nghiệp vụ dữ liệu | SQL Server Objects |

### Nguyên tắc kiến trúc

- Trình duyệt giao tiếp với ExpressJS thông qua HTTP API.
- Frontend không kết nối trực tiếp với SQL Server.
- Backend đảm nhiệm xác thực, kiểm tra quyền và điều phối nghiệp vụ.
- SQL Server lưu trữ dữ liệu, ràng buộc và các đối tượng xử lý nghiệp vụ.
- Tài khoản kết nối CSDL của ứng dụng không sử dụng quyền `sa` hoặc quyền quản trị toàn bộ máy chủ.
- Các truy vấn cần sử dụng tham số, tránh nối chuỗi SQL không an toàn.

## 7. Định hướng áp dụng các đối tượng SQL Server

Nhóm cần xây dựng các đối tượng dữ liệu gắn với nghiệp vụ thực tế, không tạo đối tượng chỉ để đủ số lượng.

Một số hướng dự kiến:

| Đối tượng | Hướng ứng dụng |
|---|---|
| View | Tra cứu danh sách nhân sự kèm thông tin đơn vị và chức vụ |
| Stored Procedure | Thêm hoặc cập nhật hồ sơ nhân sự |
| Stored Procedure | Tra cứu nhân sự theo phạm vi dữ liệu |
| Function | Tính toán hoặc kiểm tra thông tin hợp đồng |
| Trigger | Kiểm tra hoặc ghi nhận một số thay đổi dữ liệu |
| Transaction | Đảm bảo tính toàn vẹn khi thực hiện nghiệp vụ gồm nhiều thao tác |

Danh sách trên là định hướng. Khi thiết kế CSDL và nghiệp vụ cụ thể, nhóm sẽ xác định đầu vào, đầu ra, điều kiện và cách kiểm thử cho từng đối tượng.

## 8. Quyết định định hướng về phạm vi dữ liệu

Nhóm nghiêng về phương án:

**Mô phỏng dữ liệu nhân sự của toàn Trường Đại học Thủy lợi, nhưng chỉ triển khai các nghiệp vụ hồ sơ nhân sự và hợp đồng lao động.**

Điều này có nghĩa:

- Có thể tạo dữ liệu mẫu cho nhiều đơn vị.
- Mỗi nhân sự thuộc một đơn vị và có chức vụ tương ứng.
- Tài khoản Trưởng đơn vị chỉ được xem dữ liệu thuộc đơn vị của mình.
- Tài khoản HR Manager có thể quản lý dữ liệu toàn trường.
- Tài khoản Employee chỉ được xem dữ liệu cá nhân theo quyền được cấp.

Đây là cách thể hiện Data Scope rõ ràng mà không phải xây dựng một hệ thống HRM toàn diện.

Dữ liệu đơn vị sử dụng trong bản demo sẽ là dữ liệu mô phỏng; không mặc định rằng cấu trúc mẫu đã phản ánh đầy đủ cơ cấu tổ chức chính thức của trường.

## 9. Những nội dung cần thống nhất trước khi triển khai

1. Chốt tên đề tài và phạm vi nghiệp vụ.
2. Chốt 7 bảng dữ liệu và các thuộc tính.
3. Chốt quan hệ giữa các bảng.
4. Chốt danh sách vai trò và quyền hạn.
5. Chốt phạm vi dữ liệu của từng vai trò.
6. Chốt chức năng cụ thể của từng thành viên.
7. Chốt các đối tượng SQL Server cần xây dựng.
8. Thống nhất cấu trúc thư mục, Git và quy trình tích hợp mã nguồn.

---

## 10. Kết luận định hướng

Nhóm lựa chọn hướng xây dựng hệ thống quản lý hồ sơ nhân sự và hợp đồng lao động tại Trường Đại học Thủy lợi, với quy mô dữ liệu ban đầu khoảng 7 bảng.

Điểm trọng tâm của đề tài không chỉ là CRUD hồ sơ nhân sự mà còn là việc thiết kế và triển khai mô hình phân quyền kết hợp RBAC và Data Scope.

Phương án này hướng tới sự cân bằng giữa:
- Phạm vi nghiệp vụ vừa sức với nhóm 5 thành viên.
- Đáp ứng yêu cầu phân tích, thiết kế CSDL.
- Có nội dung phân quyền đủ rõ để trình bày Chương 2.
- Có nghiệp vụ thực tế để vận dụng các đối tượng SQL Server.
- Có thể kế thừa một phần sản phẩm môn Công nghệ Web trước đó nếu phù hợp.

**Lưu ý:** Đây là tài liệu định hướng để nhóm thảo luận, chưa phải đặc tả kỹ thuật cuối cùng. Các bảng, thuộc tính, ma trận quyền và nghiệp vụ sẽ được chốt sau khi nhóm thống nhất phạm vi.

--tài liệu đối chiếu : https://github.com/Stung1406/projectQLNS