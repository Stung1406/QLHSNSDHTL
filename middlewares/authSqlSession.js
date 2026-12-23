const sqlConnectionManager = require('../repositories/sqlConnectionManager');

/**
 * Middleware bắt buộc phiên đã đăng nhập bằng SQL Login hợp lệ
 * và có ConnectionPool đang hoạt động gắn với sessionId hiện tại.
 *
 * LƯU Ý: Không tự kiểm tra phân quyền dữ liệu bằng if/else trên bảng ảo;
 * toàn bộ quyền thao tác và phạm vi dữ liệu do SQL Server quyết định trực tiếp
 * trên kết nối của chính người dùng.
 */
function requireSqlSession(req, res, next) {
  const userContext = req.session && req.session.userContext;
  const pool = sqlConnectionManager.getPool(req.sessionID);

  if (!userContext || !pool) {
    if (req.session) {
      req.session.flash = {
        type: 'warning',
        message: 'Phiên làm việc đã hết hạn hoặc bạn chưa đăng nhập. Vui lòng đăng nhập lại.',
      };
    }
    return res.redirect('/login');
  }

  req.dbPool = pool;
  res.locals.currentUser = userContext;
  return next();
}

module.exports = {
  requireSqlSession,
};
