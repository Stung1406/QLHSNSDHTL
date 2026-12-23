const { sql } = require('./sqlConnectionManager');

/**
 * Repository hồ sơ nhân sự.
 * - Tra cứu tổng quan / lọc theo phạm vi gọi qua View vw_EmployeeOverview_Scoped
 *   và Stored Procedure sp_SearchEmployeesByScope (triển khai ở Chương 3).
 * - Ghi hồ sơ gốc thực hiện trên dbo.Employees (chỉ role_hr có quyền INSERT/UPDATE).
 */
async function getOverviewScoped(pool) {
  const result = await pool.request().query(`
    SELECT *
    FROM dbo.vw_EmployeeOverview_Scoped
    ORDER BY EmployeeCode ASC
  `);
  return result.recordset;
}

async function searchEmployeesByScope(pool, filters = {}) {
  const result = await pool
    .request()
    .input('Keyword', sql.NVarChar(100), filters.keyword || null)
    .input('DepartmentID', sql.Int, filters.departmentId ? Number(filters.departmentId) : null)
    .input('PositionID', sql.Int, filters.positionId ? Number(filters.positionId) : null)
    .input('Status', sql.VarChar(20), filters.status || null)
    .execute('dbo.sp_SearchEmployeesByScope');
  return result.recordset;
}

async function findEmployeeById(pool, employeeId) {
  const result = await pool
    .request()
    .input('EmployeeID', sql.Int, employeeId)
    .query(`
      SELECT EmployeeID, EmployeeCode, FullName, Gender, DateOfBirth,
             CitizenID, Email, PhoneNumber, Address, HireDate, Status
      FROM dbo.Employees
      WHERE EmployeeID = @EmployeeID
    `);
  return result.recordset[0] || null;
}

async function createEmployee(pool, payload) {
  const result = await pool
    .request()
    .input('EmployeeCode', sql.VarChar(20), payload.EmployeeCode)
    .input('FullName', sql.NVarChar(100), payload.FullName)
    .input('Gender', sql.NVarChar(10), payload.Gender || null)
    .input('DateOfBirth', sql.Date, payload.DateOfBirth)
    .input('CitizenID', sql.VarChar(20), payload.CitizenID)
    .input('Email', sql.VarChar(100), payload.Email)
    .input('PhoneNumber', sql.VarChar(20), payload.PhoneNumber || null)
    .input('Address', sql.NVarChar(255), payload.Address || null)
    .input('HireDate', sql.Date, payload.HireDate)
    .input('Status', sql.VarChar(20), payload.Status || 'Active')
    .query(`
      INSERT INTO dbo.Employees (
        EmployeeCode, FullName, Gender, DateOfBirth, CitizenID,
        Email, PhoneNumber, Address, HireDate, Status
      )
      OUTPUT INSERTED.EmployeeID
      VALUES (
        @EmployeeCode, @FullName, @Gender, @DateOfBirth, @CitizenID,
        @Email, @PhoneNumber, @Address, @HireDate, @Status
      )
    `);
  return result.recordset[0];
}

async function updateEmployee(pool, employeeId, payload) {
  await pool
    .request()
    .input('EmployeeID', sql.Int, employeeId)
    .input('EmployeeCode', sql.VarChar(20), payload.EmployeeCode)
    .input('FullName', sql.NVarChar(100), payload.FullName)
    .input('Gender', sql.NVarChar(10), payload.Gender || null)
    .input('DateOfBirth', sql.Date, payload.DateOfBirth)
    .input('CitizenID', sql.VarChar(20), payload.CitizenID)
    .input('Email', sql.VarChar(100), payload.Email)
    .input('PhoneNumber', sql.VarChar(20), payload.PhoneNumber || null)
    .input('Address', sql.NVarChar(255), payload.Address || null)
    .input('HireDate', sql.Date, payload.HireDate)
    .input('Status', sql.VarChar(20), payload.Status || 'Active')
    .query(`
      UPDATE dbo.Employees
      SET EmployeeCode = @EmployeeCode,
          FullName     = @FullName,
          Gender       = @Gender,
          DateOfBirth  = @DateOfBirth,
          CitizenID    = @CitizenID,
          Email        = @Email,
          PhoneNumber  = @PhoneNumber,
          Address      = @Address,
          HireDate     = @HireDate,
          Status       = @Status
      WHERE EmployeeID = @EmployeeID
    `);
}

async function getMyProfile(pool) {
  // Đọc hồ sơ cá nhân theo đúng USER_NAME() qua View + Function tính thu nhập định mức
  const result = await pool.request().query(`
    SELECT v.*,
           CASE
             WHEN IS_ROLEMEMBER('role_hr') = 1 OR IS_ROLEMEMBER('role_employee') = 1
             THEN dbo.fn_CalcMonthlyTotalIncome(v.EmployeeID)
             ELSE NULL
           END AS CalculatedMonthlyIncome
    FROM dbo.vw_EmployeeOverview_Scoped v
  `);
  return result.recordset[0] || null;
}

module.exports = {
  getOverviewScoped,
  searchEmployeesByScope,
  findEmployeeById,
  createEmployee,
  updateEmployee,
  getMyProfile,
};
