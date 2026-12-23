const employeeRepository = require('../repositories/employeeRepository');

exports.show = async (req, res, next) => {
  try {
    const profile = await employeeRepository.getMyProfile(req.dbPool);
    return res.render('profile/me', {
      title: 'Hồ sơ và thu nhập cá nhân',
      profile,
    });
  } catch (err) {
    return next(err);
  }
};
