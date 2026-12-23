require('dotenv').config();

const path = require('path');
const express = require('express');
const session = require('express-session');

const webRoutes = require('./routes/web');
const sqlConnectionManager = require('./repositories/sqlConnectionManager');

const app = express();
const PORT = Number(process.env.PORT) || 3000;

// Cấu hình View Engine EJS
app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));

// Middleware phân tích body form & tệp tĩnh
app.use(express.urlencoded({ extended: true }));
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

// Quản lý phiên đăng nhập (không lưu mật khẩu SQL ra cookie/ổ đĩa)
app.use(
  session({
    name: 'qlhsns.sid',
    secret: process.env.SESSION_SECRET || 'dev-session-secret-change-me',
    resave: false,
    saveUninitialized: false,
    cookie: {
      httpOnly: true,
      sameSite: 'lax',
      maxAge: 2 * 60 * 60 * 1000, // 2 giờ
    },
  })
);

// Middleware cung cấp Flash Message & ngữ cảnh mặc định cho toàn bộ EJS views
app.use((req, res, next) => {
  res.locals.flash = req.session.flash || null;
  delete req.session.flash;

  res.locals.currentUser = req.session.userContext || null;
  res.locals.currentPath = req.path;
  next();
});

// Gắn toàn bộ tuyến đường MVC
app.use('/', webRoutes);

// Xử lý 404
app.use((req, res) => {
  res.status(404).render('home', {
    title: 'Không tìm thấy trang',
    stats: null,
    errorMessage: 'Đường dẫn bạn truy cập không tồn tại trong hệ thống.',
  });
});

// Xử lý lỗi tập trung (bao gồm lỗi quyền 229 và lỗi nghiệp vụ từ SQL Server)
app.use((err, req, res, next) => {
  const status = err.status || 500;
  const message =
    err.number === 229
      ? 'Truy cập bị từ chối bởi Hệ quản trị CSDL SQL Server (Lỗi 229 - Không đủ quyền thực thi).'
      : err.message || 'Đã xảy ra lỗi hệ thống.';

  console.error('[AppError]', err);

  if (req.session) {
    req.session.flash = { type: 'danger', message };
    return res.redirect(req.get('Referrer') || '/');
  }
  return res.status(status).send(message);
});

// Đóng sạch toàn bộ SQL ConnectionPool khi tắt ứng dụng
async function gracefulShutdown() {
  await sqlConnectionManager.closeAllPools();
  process.exit(0);
}

process.on('SIGINT', gracefulShutdown);
process.on('SIGTERM', gracefulShutdown);

if (require.main === module) {
  app.listen(PORT, () => {
    console.log(`QLHSNS DHTL đang chạy tại http://localhost:${PORT}`);
  });
}

module.exports = app;
