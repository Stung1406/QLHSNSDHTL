const { sql } = require('./sqlConnectionManager');

const ALLOWED_ROLES = ['role_admin', 'role_hr', 'role_dept_manager', 'role_employee'];

/**
 * Repository quản trị bảo mật SQL Server (dành cho role_admin).
 * - Đọc danh sách tài khoản, thành viên Role và ma trận GRANT/DENY trực tiếp từ System Catalog.
 * - Đọc nhật ký AuditLogs ở chế độ chỉ đọc (DENY INSERT, UPDATE, DELETE).
 * - Khung tạo SQL Login/User và đổi Role (bọc định danh bằng QUOTENAME).
 */
async function getSqlUsersAndRoles(pool) {
  const result = await pool.request().query(`
    SELECT
      ua.AccountID,
      ua.SqlUserName,
      ua.EmployeeID,
      ua.IsLocked,
      ua.CreatedAt,
      ua.LastLoginAt,
      r.name AS RoleName
    FROM dbo.UserAccounts ua
    LEFT JOIN sys.database_principals u
      ON u.name = ua.SqlUserName AND u.type IN ('S', 'U')
    LEFT JOIN sys.database_role_members drm
      ON drm.member_principal_id = u.principal_id
    LEFT JOIN sys.database_principals r
      ON r.principal_id = drm.role_principal_id AND r.type = 'R'
    ORDER BY ua.AccountID ASC
  `);
  return result.recordset;
}

async function getSecurityPermissionMatrix(pool) {
  const result = await pool.request().query(`
    SELECT
      dp.name AS RoleName,
      OBJECT_SCHEMA_NAME(perm.major_id) + '.' + OBJECT_NAME(perm.major_id) AS ObjectName,
      o.type_desc AS ObjectType,
      perm.permission_name AS PermissionName,
      perm.state_desc AS PermissionState
    FROM sys.database_permissions perm
    INNER JOIN sys.database_principals dp
      ON perm.grantee_principal_id = dp.principal_id
    LEFT JOIN sys.objects o
      ON perm.major_id = o.object_id
    WHERE dp.type = 'R'
      AND dp.name IN ('role_admin', 'role_hr', 'role_dept_manager', 'role_employee')
      AND perm.major_id > 0
    ORDER BY dp.name, ObjectName, perm.permission_name
  `);
  return result.recordset;
}

async function getAuditLogs(pool, limit = 100) {
  const result = await pool
    .request()
    .input('TopN', sql.Int, Number(limit))
    .query(`
      SELECT TOP (@TopN)
        LogID, TableName, RecordID, ActionType,
        OldData, NewData, ExecutedBySqlUser, ExecutedAt
      FROM dbo.AuditLogs
      ORDER BY ExecutedAt DESC, LogID DESC
    `);
  return result.recordset;
}

async function createSqlAccountAndMapping(pool, { sqlUserName, password, roleName, employeeId }) {
  if (!ALLOWED_ROLES.includes(roleName)) {
    throw new Error('Vai trò CSDL không hợp lệ.');
  }
  if (!/^[A-Za-z][A-Za-z0-9_]{2,63}$/.test(sqlUserName)) {
    throw new Error('Tên tài khoản SQL chỉ gồm chữ, số, dấu gạch dưới và dài 3-64 ký tự.');
  }

  // Tạo LOGIN, DATABASE USER, gán DATABASE ROLE bằng Dynamic SQL bọc QUOTENAME và ghi ánh xạ UserAccounts
  await pool
    .request()
    .input('SqlUserName', sql.NVarChar(128), sqlUserName)
    .input('Password', sql.NVarChar(128), password)
    .input('RoleName', sql.NVarChar(128), roleName)
    .input('EmployeeID', sql.Int, employeeId ? Number(employeeId) : null)
    .query(`
      DECLARE @sql NVARCHAR(MAX);
      SET @sql = N'CREATE LOGIN ' + QUOTENAME(@SqlUserName) + N' WITH PASSWORD = ' + QUOTENAME(@Password, '''') + N', CHECK_POLICY = ON; '
               + N'CREATE USER '  + QUOTENAME(@SqlUserName) + N' FOR LOGIN ' + QUOTENAME(@SqlUserName) + N'; '
               + N'ALTER ROLE '   + QUOTENAME(@RoleName)    + N' ADD MEMBER ' + QUOTENAME(@SqlUserName) + N';';
      EXEC sp_executesql @sql;

      INSERT INTO dbo.UserAccounts (SqlUserName, EmployeeID, IsLocked)
      VALUES (@SqlUserName, @EmployeeID, 0);
    `);
}

async function changeSqlUserRole(pool, { sqlUserName, newRoleName }) {
  if (!ALLOWED_ROLES.includes(newRoleName)) {
    throw new Error('Vai trò CSDL không hợp lệ.');
  }

  await pool
    .request()
    .input('SqlUserName', sql.NVarChar(128), sqlUserName)
    .input('NewRoleName', sql.NVarChar(128), newRoleName)
    .query(`
      DECLARE @dropSql NVARCHAR(MAX) = N'';
      SELECT @dropSql += N'ALTER ROLE ' + QUOTENAME(r.name) + N' DROP MEMBER ' + QUOTENAME(@SqlUserName) + N'; '
      FROM sys.database_role_members drm
      INNER JOIN sys.database_principals u ON u.principal_id = drm.member_principal_id
      INNER JOIN sys.database_principals r ON r.principal_id = drm.role_principal_id
      WHERE u.name = @SqlUserName
        AND r.name IN ('role_admin', 'role_hr', 'role_dept_manager', 'role_employee');

      IF LEN(@dropSql) > 0 EXEC sp_executesql @dropSql;

      DECLARE @addSql NVARCHAR(MAX) = N'ALTER ROLE ' + QUOTENAME(@NewRoleName) + N' ADD MEMBER ' + QUOTENAME(@SqlUserName) + N';';
      EXEC sp_executesql @addSql;
    `);
}

module.exports = {
  ALLOWED_ROLES,
  getSqlUsersAndRoles,
  getSecurityPermissionMatrix,
  getAuditLogs,
  createSqlAccountAndMapping,
  changeSqlUserRole,
};
