const employeeRepository = require('../repositories/employeeRepository');

exports.index = async (req, res, next) => {
  try {
    const employees = await employeeRepository.getOverviewScoped(req.dbPool);
    const activeCount = employees.filter((e) => e.Status === 'Active').length;
    const onLeaveCount = employees.filter((e) => e.Status === 'OnLeave').length;
    const terminatedCount = employees.filter((e) => e.Status === 'Terminated').length;

    return res.render('home', {
      title: 'Trang chủ tổng quan',
      stats: {
        totalVisible: employees.length,
        activeCount,
        onLeaveCount,
        terminatedCount,
      },
      employees: employees.slice(0, 10),
      errorMessage: null,
    });
  } catch (err) {
    return next(err);
  }
};
