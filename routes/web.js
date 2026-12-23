const express = require('express');

const { requireSqlSession } = require('../middlewares/authSqlSession');
const AuthController = require('../controllers/AuthController');
const DashboardController = require('../controllers/DashboardController');
const DepartmentController = require('../controllers/DepartmentController');
const EmployeeController = require('../controllers/EmployeeController');
const AssignmentController = require('../controllers/AssignmentController');
const ContractController = require('../controllers/ContractController');
const ProfileController = require('../controllers/ProfileController');
const AdminSecurityController = require('../controllers/AdminSecurityController');

const router = express.Router();

// ====================================================================
// 1. Xác thực phiên SQL Login
// ====================================================================
router.get('/login', AuthController.showLoginForm);
router.post('/login', AuthController.login);
router.post('/logout', requireSqlSession, AuthController.logout);

// ====================================================================
// 2. Trang chủ tổng quan (tất cả 4 vai trò)
// ====================================================================
router.get('/', requireSqlSession, DashboardController.index);

// ====================================================================
// 3. Danh mục phòng ban / đơn vị (kế thừa bộ route MVC projectQLNS)
// ====================================================================
router.get('/departments', requireSqlSession, DepartmentController.index);
router.get('/departments/create', requireSqlSession, DepartmentController.create);
router.post('/departments/store', requireSqlSession, DepartmentController.store);
router.get('/departments/:id', requireSqlSession, DepartmentController.show);
router.get('/departments/:id/edit', requireSqlSession, DepartmentController.edit);
router.post('/departments/:id/update', requireSqlSession, DepartmentController.update);

// ====================================================================
// 4. Hồ sơ nhân sự & tra cứu theo phạm vi quyền
// ====================================================================
router.get('/employees', requireSqlSession, EmployeeController.index);
router.get('/employees/create', requireSqlSession, EmployeeController.create);
router.post('/employees/store', requireSqlSession, EmployeeController.store);
router.get('/employees/:id', requireSqlSession, EmployeeController.show);
router.get('/employees/:id/edit', requireSqlSession, EmployeeController.edit);
router.post('/employees/:id/update', requireSqlSession, EmployeeController.update);

// ====================================================================
// 5. Phân công công tác & kiêm nhiệm nhiều phòng ban (N-N)
// ====================================================================
router.get('/assignments', requireSqlSession, AssignmentController.index);
router.get('/assignments/create', requireSqlSession, AssignmentController.create);
router.post('/assignments/store', requireSqlSession, AssignmentController.store);
router.get('/assignments/:id/edit', requireSqlSession, AssignmentController.edit);
router.post('/assignments/:id/update', requireSqlSession, AssignmentController.update);

// ====================================================================
// 6. Hợp đồng lao động & chấm dứt làm việc đồng bộ
// ====================================================================
router.get('/contracts', requireSqlSession, ContractController.index);
router.get('/contracts/create', requireSqlSession, ContractController.create);
router.post('/contracts/store', requireSqlSession, ContractController.store);
router.get('/contracts/:id', requireSqlSession, ContractController.show);
router.get('/contracts/:id/edit', requireSqlSession, ContractController.edit);
router.post('/contracts/:id/update', requireSqlSession, ContractController.update);
router.get('/contracts/:employeeId/terminate', requireSqlSession, ContractController.showTerminateForm);
router.post('/contracts/:employeeId/terminate', requireSqlSession, ContractController.terminate);

// ====================================================================
// 7. Hồ sơ, đơn vị kiêm nhiệm & thu nhập định mức cá nhân
// ====================================================================
router.get('/me', requireSqlSession, ProfileController.show);

// ====================================================================
// 8. Quản trị SQL Login / User / Role & Nhật ký kiểm toán (Administrator)
// ====================================================================
router.get('/admin/security', requireSqlSession, AdminSecurityController.securityMatrix);
router.get('/admin/users/create', requireSqlSession, AdminSecurityController.showCreateUserForm);
router.post('/admin/users/store', requireSqlSession, AdminSecurityController.storeUser);
router.post('/admin/users/:sqlUserName/role', requireSqlSession, AdminSecurityController.changeUserRole);
router.get('/admin/audit-logs', requireSqlSession, AdminSecurityController.auditLogs);

module.exports = router;
