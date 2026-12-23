const sql = require('mssql');

/**
 * Quản lý ánh xạ ConnectionPool riêng theo từng phiên làm việc (Map<sessionId, ConnectionPool>).
 * Nguyên tắc bảo mật:
 * - Không sử dụng tài khoản đặc quyền dùng chung (sa, db_owner).
 * - Mỗi phiên người dùng mở kết nối bằng chính SQL Login + mật khẩu đã xác thực.
 * - Mật khẩu chỉ dùng tại thời điểm mở Pool trên RAM, không lưu ra cookie, session store hay ổ đĩa.
 */
const sessionPools = new Map();

function buildConfig(sqlLogin, password) {
  return {
    user: sqlLogin,
    password,
    server: process.env.DB_SERVER || 'localhost',
    port: Number(process.env.DB_PORT) || 1433,
    database: process.env.DB_DATABASE || 'QLHSNSDHTL',
    connectionTimeout: Number(process.env.DB_CONNECTION_TIMEOUT) || 15000,
    requestTimeout: Number(process.env.DB_REQUEST_TIMEOUT) || 15000,
    pool: {
      max: 5,
      min: 0,
      idleTimeoutMillis: 30000,
    },
    options: {
      encrypt: process.env.DB_ENCRYPT === 'true',
      trustServerCertificate: process.env.DB_TRUST_SERVER_CERTIFICATE !== 'false',
    },
  };
}

/**
 * Mở ConnectionPool mới cho sessionId và đọc ngữ cảnh danh tính/vai trò từ SQL Server.
 */
async function openSessionPool(sessionId, sqlLogin, password) {
  await closeSessionPool(sessionId);

  const pool = new sql.ConnectionPool(buildConfig(sqlLogin, password));
  await pool.connect();

  // Xác định danh tính SQL User và Database Role thật từ SQL Server
  const ctxResult = await pool.request().query(`
    SELECT
      USER_NAME() AS SqlUserName,
      ORIGINAL_LOGIN() AS OriginalLogin,
      CAST(IS_ROLEMEMBER('role_admin') AS BIT) AS IsAdmin,
      CAST(IS_ROLEMEMBER('role_hr') AS BIT) AS IsHr,
      CAST(IS_ROLEMEMBER('role_dept_manager') AS BIT) AS IsDeptManager,
      CAST(IS_ROLEMEMBER('role_employee') AS BIT) AS IsEmployee
  `);

  const row = ctxResult.recordset[0] || {};
  let primaryRole = 'unknown';
  if (row.IsAdmin) primaryRole = 'role_admin';
  else if (row.IsHr) primaryRole = 'role_hr';
  else if (row.IsDeptManager) primaryRole = 'role_dept_manager';
  else if (row.IsEmployee) primaryRole = 'role_employee';

  sessionPools.set(sessionId, pool);

  return {
    pool,
    userContext: {
      sqlUserName: row.SqlUserName || sqlLogin,
      originalLogin: row.OriginalLogin || sqlLogin,
      role: primaryRole,
      isAdmin: Boolean(row.IsAdmin),
      isHr: Boolean(row.IsHr),
      isDeptManager: Boolean(row.IsDeptManager),
      isEmployee: Boolean(row.IsEmployee),
    },
  };
}

function getPool(sessionId) {
  return sessionPools.get(sessionId) || null;
}

async function closeSessionPool(sessionId) {
  const existing = sessionPools.get(sessionId);
  if (existing) {
    sessionPools.delete(sessionId);
    try {
      await existing.close();
    } catch (err) {
      console.error('[sqlConnectionManager] Lỗi khi đóng Pool:', err.message);
    }
  }
}

async function closeAllPools() {
  const closures = [];
  for (const [sid, pool] of sessionPools.entries()) {
    sessionPools.delete(sid);
    closures.push(pool.close().catch(() => {}));
  }
  await Promise.all(closures);
}

module.exports = {
  sql,
  openSessionPool,
  getPool,
  closeSessionPool,
  closeAllPools,
};
