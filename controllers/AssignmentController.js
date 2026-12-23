const assignmentRepository = require('../repositories/assignmentRepository');
const employeeRepository = require('../repositories/employeeRepository');
const departmentRepository = require('../repositories/departmentRepository');

exports.index = async (req, res, next) => {
  try {
    const assignments = await assignmentRepository.findAllAssignments(req.dbPool);
    return res.render('assignments/index', {
      title: 'Phân công công tác và kiêm nhiệm (N-N)',
      assignments,
    });
  } catch (err) {
    return next(err);
  }
};

exports.create = async (req, res, next) => {
  try {
    const [employees, departments, positions] = await Promise.all([
      employeeRepository.getOverviewScoped(req.dbPool),
      departmentRepository.findAllDepartments(req.dbPool),
      departmentRepository.findAllPositions(req.dbPool),
    ]);
    return res.render('assignments/create', {
      title: 'Thêm phân công / kiêm nhiệm mới',
      assignment: { IsPrimary: false, Status: 'Active' },
      employees,
      departments,
      positions,
    });
  } catch (err) {
    return next(err);
  }
};

exports.store = async (req, res, next) => {
  try {
    await assignmentRepository.createAssignment(req.dbPool, req.body);
    req.session.flash = { type: 'success', message: 'Lưu phân công công tác thành công.' };
    return res.redirect('/assignments');
  } catch (err) {
    return next(err);
  }
};

exports.edit = async (req, res, next) => {
  try {
    const [assignment, employees, departments, positions] = await Promise.all([
      assignmentRepository.findAssignmentById(req.dbPool, Number(req.params.id)),
      employeeRepository.getOverviewScoped(req.dbPool),
      departmentRepository.findAllDepartments(req.dbPool),
      departmentRepository.findAllPositions(req.dbPool),
    ]);
    if (!assignment) {
      req.session.flash = { type: 'warning', message: 'Không tìm thấy bản ghi phân công.' };
      return res.redirect('/assignments');
    }
    return res.render('assignments/edit', {
      title: 'Cập nhật phân công công tác',
      assignment,
      employees,
      departments,
      positions,
    });
  } catch (err) {
    return next(err);
  }
};

exports.update = async (req, res, next) => {
  try {
    await assignmentRepository.updateAssignment(req.dbPool, Number(req.params.id), req.body);
    req.session.flash = { type: 'success', message: 'Cập nhật phân công thành công.' };
    return res.redirect('/assignments');
  } catch (err) {
    return next(err);
  }
};
