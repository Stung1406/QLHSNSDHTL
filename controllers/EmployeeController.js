const employeeRepository = require('../repositories/employeeRepository');
const departmentRepository = require('../repositories/departmentRepository');
const assignmentRepository = require('../repositories/assignmentRepository');

exports.index = async (req, res, next) => {
  try {
    const filters = {
      keyword: req.query.keyword || '',
      departmentId: req.query.departmentId || '',
      positionId: req.query.positionId || '',
      status: req.query.status || '',
    };

    const [departments, positions] = await Promise.all([
      departmentRepository.findAllDepartments(req.dbPool),
      departmentRepository.findAllPositions(req.dbPool),
    ]);

    const employees = req.session.userContext.isAdmin
      ? await employeeRepository.getOverviewScoped(req.dbPool)
      : await employeeRepository.searchEmployeesByScope(req.dbPool, filters);

    return res.render('employees/index', {
      title: 'Danh sách và tra cứu nhân sự',
      employees,
      departments,
      positions,
      filters,
    });
  } catch (err) {
    return next(err);
  }
};

exports.create = (req, res) => {
  return res.render('employees/create', {
    title: 'Thêm mới hồ sơ nhân sự',
    employee: { Status: 'Active' },
  });
};

exports.store = async (req, res, next) => {
  try {
    await employeeRepository.createEmployee(req.dbPool, req.body);
    req.session.flash = { type: 'success', message: 'Thêm mới hồ sơ nhân sự thành công.' };
    return res.redirect('/employees');
  } catch (err) {
    return next(err);
  }
};

exports.show = async (req, res, next) => {
  try {
    const employeeId = Number(req.params.id);
    const employee = await employeeRepository.findEmployeeById(req.dbPool, employeeId);
    if (!employee) {
      req.session.flash = { type: 'warning', message: 'Không tìm thấy hồ sơ nhân sự.' };
      return res.redirect('/employees');
    }
    const assignments = await assignmentRepository.findAssignmentsByEmployee(req.dbPool, employeeId);
    return res.render('employees/show', {
      title: `Hồ sơ nhân sự: ${employee.FullName}`,
      employee,
      assignments,
    });
  } catch (err) {
    return next(err);
  }
};

exports.edit = async (req, res, next) => {
  try {
    const employee = await employeeRepository.findEmployeeById(req.dbPool, Number(req.params.id));
    if (!employee) {
      req.session.flash = { type: 'warning', message: 'Không tìm thấy hồ sơ nhân sự.' };
      return res.redirect('/employees');
    }
    return res.render('employees/edit', {
      title: `Cập nhật hồ sơ: ${employee.FullName}`,
      employee,
    });
  } catch (err) {
    return next(err);
  }
};

exports.update = async (req, res, next) => {
  try {
    await employeeRepository.updateEmployee(req.dbPool, Number(req.params.id), req.body);
    req.session.flash = { type: 'success', message: 'Cập nhật hồ sơ nhân sự thành công.' };
    return res.redirect('/employees');
  } catch (err) {
    return next(err);
  }
};
