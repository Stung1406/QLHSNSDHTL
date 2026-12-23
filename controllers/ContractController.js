const contractRepository = require('../repositories/contractRepository');
const employeeRepository = require('../repositories/employeeRepository');

exports.index = async (req, res, next) => {
  try {
    const contracts = await contractRepository.findAllContracts(req.dbPool);
    return res.render('contracts/index', {
      title: 'Danh sách hợp đồng lao động',
      contracts,
    });
  } catch (err) {
    return next(err);
  }
};

exports.create = async (req, res, next) => {
  try {
    const employees = await employeeRepository.getOverviewScoped(req.dbPool);
    return res.render('contracts/create', {
      title: 'Thêm mới hợp đồng lao động',
      contract: { ContractType: 'FixedTerm', Status: 'Active' },
      employees,
    });
  } catch (err) {
    return next(err);
  }
};

exports.store = async (req, res, next) => {
  try {
    await contractRepository.createContract(req.dbPool, req.body);
    req.session.flash = {
      type: 'success',
      message: 'Thêm mới hợp đồng thành công (đã kiểm tra ràng buộc và ghi nhật ký kiểm toán).',
    };
    return res.redirect('/contracts');
  } catch (err) {
    return next(err);
  }
};

exports.show = async (req, res, next) => {
  try {
    const contract = await contractRepository.findContractById(req.dbPool, Number(req.params.id));
    if (!contract) {
      req.session.flash = { type: 'warning', message: 'Không tìm thấy hợp đồng lao động.' };
      return res.redirect('/contracts');
    }
    return res.render('contracts/show', {
      title: `Chi tiết hợp đồng: ${contract.ContractNumber}`,
      contract,
    });
  } catch (err) {
    return next(err);
  }
};

exports.edit = async (req, res, next) => {
  try {
    const [contract, employees] = await Promise.all([
      contractRepository.findContractById(req.dbPool, Number(req.params.id)),
      employeeRepository.getOverviewScoped(req.dbPool),
    ]);
    if (!contract) {
      req.session.flash = { type: 'warning', message: 'Không tìm thấy hợp đồng lao động.' };
      return res.redirect('/contracts');
    }
    return res.render('contracts/edit', {
      title: `Cập nhật hợp đồng: ${contract.ContractNumber}`,
      contract,
      employees,
    });
  } catch (err) {
    return next(err);
  }
};

exports.update = async (req, res, next) => {
  try {
    await contractRepository.updateContract(req.dbPool, Number(req.params.id), req.body);
    req.session.flash = { type: 'success', message: 'Cập nhật hợp đồng lao động thành công.' };
    return res.redirect('/contracts');
  } catch (err) {
    return next(err);
  }
};

exports.showTerminateForm = async (req, res, next) => {
  try {
    const employee = await employeeRepository.findEmployeeById(req.dbPool, Number(req.params.employeeId));
    if (!employee) {
      req.session.flash = { type: 'warning', message: 'Không tìm thấy nhân sự.' };
      return res.redirect('/contracts');
    }
    return res.render('contracts/terminate', {
      title: `Chấm dứt làm việc: ${employee.FullName}`,
      employee,
    });
  } catch (err) {
    return next(err);
  }
};

exports.terminate = async (req, res, next) => {
  try {
    await contractRepository.terminateEmployment(req.dbPool, {
      employeeId: Number(req.params.employeeId),
      terminateDate: req.body.terminateDate,
      reason: req.body.reason,
    });
    req.session.flash = {
      type: 'success',
      message: 'Đã xử lý chấm dứt làm việc, thanh lý hợp đồng, kết thúc mọi phân công và thu hồi quyền truy cập đồng bộ.',
    };
    return res.redirect('/contracts');
  } catch (err) {
    return next(err);
  }
};
