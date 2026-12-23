const departmentRepository = require('../repositories/departmentRepository');

exports.index = async (req, res, next) => {
  try {
    const [departments, positions] = await Promise.all([
      departmentRepository.findAllDepartments(req.dbPool),
      departmentRepository.findAllPositions(req.dbPool),
    ]);
    return res.render('departments/index', {
      title: 'Danh mục đơn vị và chức vụ',
      departments,
      positions,
    });
  } catch (err) {
    return next(err);
  }
};

exports.create = (req, res) => {
  return res.render('departments/create', {
    title: 'Thêm mới đơn vị',
    department: { Status: 'Active' },
  });
};

exports.store = async (req, res, next) => {
  try {
    await departmentRepository.createDepartment(req.dbPool, req.body);
    req.session.flash = { type: 'success', message: 'Thêm mới đơn vị thành công.' };
    return res.redirect('/departments');
  } catch (err) {
    return next(err);
  }
};

exports.show = async (req, res, next) => {
  try {
    const department = await departmentRepository.findDepartmentById(req.dbPool, Number(req.params.id));
    if (!department) {
      req.session.flash = { type: 'warning', message: 'Không tìm thấy đơn vị.' };
      return res.redirect('/departments');
    }
    return res.render('departments/show', {
      title: `Chi tiết đơn vị: ${department.DepartmentName}`,
      department,
    });
  } catch (err) {
    return next(err);
  }
};

exports.edit = async (req, res, next) => {
  try {
    const department = await departmentRepository.findDepartmentById(req.dbPool, Number(req.params.id));
    if (!department) {
      req.session.flash = { type: 'warning', message: 'Không tìm thấy đơn vị.' };
      return res.redirect('/departments');
    }
    return res.render('departments/edit', {
      title: `Cập nhật đơn vị: ${department.DepartmentName}`,
      department,
    });
  } catch (err) {
    return next(err);
  }
};

exports.update = async (req, res, next) => {
  try {
    await departmentRepository.updateDepartment(req.dbPool, Number(req.params.id), req.body);
    req.session.flash = { type: 'success', message: 'Cập nhật thông tin đơn vị thành công.' };
    return res.redirect('/departments');
  } catch (err) {
    return next(err);
  }
};
