const { sql } = require('./sqlConnectionManager');

/**
 * Repository quản lý phân công công tác chính và kiêm nhiệm nhiều đơn vị (N-N)
 * trên bảng dbo.EmployeeDepartments (được bảo vệ bởi UX_EmpDept_ActivePair & UX_EmpDept_OnePrimary).
 */
async function findAllAssignments(pool) {
  const result = await pool.request().query(`
    SELECT ed.AssignmentID, ed.EmployeeID, e.EmployeeCode, e.FullName,
           ed.DepartmentID, d.DepartmentName,
           ed.PositionID, p.PositionName, p.AllowanceCoeff,
           ed.IsPrimary, ed.StartDate, ed.EndDate, ed.Status
    FROM dbo.EmployeeDepartments ed
    INNER JOIN dbo.Employees e   ON e.EmployeeID = ed.EmployeeID
    INNER JOIN dbo.Departments d ON d.DepartmentID = ed.DepartmentID
    INNER JOIN dbo.Positions p   ON p.PositionID = ed.PositionID
    ORDER BY e.EmployeeCode ASC, ed.IsPrimary DESC, ed.StartDate DESC
  `);
  return result.recordset;
}

async function findAssignmentsByEmployee(pool, employeeId) {
  const result = await pool
    .request()
    .input('EmployeeID', sql.Int, employeeId)
    .query(`
      SELECT ed.AssignmentID, ed.EmployeeID, ed.DepartmentID, d.DepartmentName,
             ed.PositionID, p.PositionName, p.AllowanceCoeff,
             ed.IsPrimary, ed.StartDate, ed.EndDate, ed.Status
      FROM dbo.EmployeeDepartments ed
      INNER JOIN dbo.Departments d ON d.DepartmentID = ed.DepartmentID
      INNER JOIN dbo.Positions p   ON p.PositionID = ed.PositionID
      WHERE ed.EmployeeID = @EmployeeID
      ORDER BY ed.Status ASC, ed.IsPrimary DESC, ed.StartDate DESC
    `);
  return result.recordset;
}

async function findAssignmentById(pool, assignmentId) {
  const result = await pool
    .request()
    .input('AssignmentID', sql.Int, assignmentId)
    .query(`
      SELECT AssignmentID, EmployeeID, DepartmentID, PositionID,
             IsPrimary, StartDate, EndDate, Status
      FROM dbo.EmployeeDepartments
      WHERE AssignmentID = @AssignmentID
    `);
  return result.recordset[0] || null;
}

async function createAssignment(pool, payload) {
  const result = await pool
    .request()
    .input('EmployeeID', sql.Int, Number(payload.EmployeeID))
    .input('DepartmentID', sql.Int, Number(payload.DepartmentID))
    .input('PositionID', sql.Int, Number(payload.PositionID))
    .input('IsPrimary', sql.Bit, payload.IsPrimary === '1' || payload.IsPrimary === true ? 1 : 0)
    .input('StartDate', sql.Date, payload.StartDate)
    .input('EndDate', sql.Date, payload.EndDate || null)
    .input('Status', sql.VarChar(20), payload.Status || 'Active')
    .query(`
      INSERT INTO dbo.EmployeeDepartments (
        EmployeeID, DepartmentID, PositionID, IsPrimary, StartDate, EndDate, Status
      )
      OUTPUT INSERTED.AssignmentID
      VALUES (
        @EmployeeID, @DepartmentID, @PositionID, @IsPrimary, @StartDate, @EndDate, @Status
      )
    `);
  return result.recordset[0];
}

async function updateAssignment(pool, assignmentId, payload) {
  await pool
    .request()
    .input('AssignmentID', sql.Int, assignmentId)
    .input('DepartmentID', sql.Int, Number(payload.DepartmentID))
    .input('PositionID', sql.Int, Number(payload.PositionID))
    .input('IsPrimary', sql.Bit, payload.IsPrimary === '1' || payload.IsPrimary === true ? 1 : 0)
    .input('StartDate', sql.Date, payload.StartDate)
    .input('EndDate', sql.Date, payload.EndDate || null)
    .input('Status', sql.VarChar(20), payload.Status || 'Active')
    .query(`
      UPDATE dbo.EmployeeDepartments
      SET DepartmentID = @DepartmentID,
          PositionID   = @PositionID,
          IsPrimary    = @IsPrimary,
          StartDate    = @StartDate,
          EndDate      = @EndDate,
          Status       = @Status
      WHERE AssignmentID = @AssignmentID
    `);
}

module.exports = {
  findAllAssignments,
  findAssignmentsByEmployee,
  findAssignmentById,
  createAssignment,
  updateAssignment,
};
