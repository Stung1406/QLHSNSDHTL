const sqlConnectionManager = require('../repositories/sqlConnectionManager');

exports.showLoginForm = (req, res) => {
  if (req.session && req.session.userContext && sqlConnectionManager.getPool(req.sessionID)) {
    return res.redirect('/');
  }
  return res.render('auth/login', {
    title: 'Đăng nhập hệ thống',
    error: null,
  });
};

exports.login = async (req, res) => {
  const { sqlLogin, password } = req.body;
  if (!sqlLogin || !password) {
    return res.status(400).render('auth/login', {
      title: 'Đăng nhập hệ thống',
      error: 'Vui lòng nhập đầy đủ tên tài khoản SQL Login và mật khẩu.',
    });
  }

  try {
    const { userContext } = await sqlConnectionManager.openSessionPool(
      req.sessionID,
      sqlLogin.trim(),
      password
    );
    req.session.userContext = userContext;
    req.session.flash = {
      type: 'success',
      message: `Đăng nhập thành công với tài khoản ${userContext.sqlUserName} (${userContext.role}).`,
    };
    return res.redirect('/');
  } catch (err) {
    return res.status(401).render('auth/login', {
      title: 'Đăng nhập hệ thống',
      error: 'Đăng nhập thất bại: sai thông tin tài khoản hoặc tài khoản đã bị thu hồi quyền kết nối.',
    });
  }
};

exports.logout = async (req, res) => {
  const sid = req.sessionID;
  await sqlConnectionManager.closeSessionPool(sid);
  req.session.destroy(() => {
    res.clearCookie('qlhsns.sid');
    return res.redirect('/login');
  });
};
