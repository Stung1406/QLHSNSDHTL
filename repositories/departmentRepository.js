const { sql } = require('./sqlConnectionManager');

/**
 * Repository quản lý danh mục đơn vị/phòng ban (dbo.Departments)
 * và danh mục chức vụ (dbo.Positions) – dùng truy vấn tham số hóa, không xóa vật lý.
 */
async function findAllDepartments(pool) {
  const result = await pool.request().query(`
    SELECT DepartmentID, DepartmentCode, DepartmentName, Description, PhoneNumber, Email, Status
    FROM dbo.Departments
    ORDER BY DepartmentName ASC
  `);
  return result.recordset;
}

async function findDepartmentById(pool, departmentId) {
  const result = await pool
    .request()
    .input('DepartmentID', sql.Int, departmentId)
    .query(`
      SELECT DepartmentID, DepartmentCode, DepartmentName, Description, PhoneNumber, Email, Status
      FROM dbo.Departments
      WHERE DepartmentID = @DepartmentID
    `);
  return result.recordset[0] || null;
}

async function createDepartment(pool, payload) {
  const result = await pool
    .request()
    .input('DepartmentCode', sql.VarChar(20), payload.DepartmentCode)
    .input('DepartmentName', sql.NVarChar(100), payload.DepartmentName)
    .input('Description', sql.NVarChar(255), payload.Description || null)
    .input('PhoneNumber', sql.VarChar(20), payload.PhoneNumber || null)
    .input('Email', sql.VarChar(100), payload.Email || null)
    .input('Status', sql.VarChar(20), payload.Status || 'Active')
    .query(`
      INSERT INTO dbo.Departments (DepartmentCode, DepartmentName, Description, PhoneNumber, Email, Status)
      OUTPUT INSERTED.DepartmentID
      VALUES (@DepartmentCode, @DepartmentName, @Description, @PhoneNumber, @Email, @Status)
    `);
  return result.recordset[0];
}

async function updateDepartment(pool, departmentId, payload) {
  await pool
    .request()
    .input('DepartmentID', sql.Int, departmentId)
    .input('DepartmentCode', sql.VarChar(20), payload.DepartmentCode)
    .input('DepartmentName', sql.NVarChar(100), payload.DepartmentName)
    .input('Description', sql.NVarChar(255), payload.Description || null)
    .input('PhoneNumber', sql.VarChar(20), payload.PhoneNumber || null)
    .input('Email', sql.VarChar(100), payload.Email || null)
    .input('Status', sql.VarChar(20), payload.Status || 'Active')
    .query(`
      UPDATE dbo.Departments
      SET DepartmentCode = @DepartmentCode,
          DepartmentName = @DepartmentName,
          Description    = @Description,
          PhoneNumber    = @PhoneNumber,
          Email          = @Email,
          Status         = @Status
      WHERE DepartmentID = @DepartmentID
    `);
}

async function findAllPositions(pool) {
  const result = await pool.request().query(`
    SELECT PositionID, PositionCode, PositionName, AllowanceCoeff, Status
    FROM dbo.Positions
    ORDER BY AllowanceCoeff DESC, PositionName ASC
  `);
  return result.recordset;
}

module.exports = {
  findAllDepartments,
  findDepartmentById,
  createDepartment,
  updateDepartment,
  findAllPositions,
};
