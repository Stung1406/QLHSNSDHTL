const adminSecurityRepository = require('../repositories/adminSecurityRepository');
const employeeRepository = require('../repositories/employeeRepository');

exports.securityMatrix = async (req, res, next) => {
  try {
    const [users, permissions] = await Promise.all([
      adminSecurityRepository.getSqlUsersAndRoles(req.dbPool),
      adminSecurityRepository.getSecurityPermissionMatrix(req.dbPool),
    ]);
    return res.render('admin/security', {
      title: 'Quản trị tài khoản và ma trận phân quyền SQL Server',
      users,
      permissions,
      allowedRoles: adminSecurityRepository.ALLOWED_ROLES,
    });
  } catch (err) {
    return next(err);
  }
};

exports.showCreateUserForm = async (req, res, next) => {
  try {
    const employees = await employeeRepository.getOverviewScoped(req.dbPool);
    return res.render('admin/create_user', {
      title: 'Tạo tài khoản SQL Login và gán vai trò',
      employees,
      allowedRoles: adminSecurityRepository.ALLOWED_ROLES,
    });
  } catch (err) {
    return next(err);
  }
};

exports.storeUser = async (req, res, next) => {
  try {
    await adminSecurityRepository.createSqlAccountAndMapping(req.dbPool, req.body);
    req.session.flash = { type: 'success', message: 'Tạo tài khoản và gán vai trò thành công.' };
    return res.redirect('/admin/security');
  } catch (err) {
    return next(err);
  }
};

exports.changeUserRole = async (req, res, next) => {
  try {
    await adminSecurityRepository.changeSqlUserRole(req.dbPool, {
      sqlUserName: req.params.sqlUserName,
      newRoleName: req.body.newRoleName,
    });
    req.session.flash = { type: 'success', message: 'Cập nhật vai trò cho tài khoản thành công.' };
    return res.redirect('/admin/security');
  } catch (err) {
    return next(err);
  }
};

exports.auditLogs = async (req, res, next) => {
  try {
    const logs = await adminSecurityRepository.getAuditLogs(req.dbPool, 100);
    return res.render('admin/audit_logs', {
      title: 'Nhật ký kiểm toán biến động dữ liệu',
      logs,
    });
  } catch (err) {
    return next(err);
  }
};
