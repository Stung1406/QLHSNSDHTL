const { sql } = require('./sqlConnectionManager');

/**
 * Repository hợp đồng lao động (dbo.Contracts) và giao tác chấm dứt làm việc
 * (dbo.sp_Tx_TerminateEmployment – triển khai tại Chương 3).
 * Mọi INSERT/UPDATE trên dbo.Contracts tự động kích hoạt Trigger trg_Contracts_ValidateAndAudit.
 */
async function findAllContracts(pool) {
  const result = await pool.request().query(`
    SELECT c.ContractID, c.ContractNumber, c.EmployeeID, e.EmployeeCode, e.FullName,
           c.ContractType, c.SignedDate, c.StartDate, c.EndDate,
           c.BaseSalary, c.Status, c.Note
    FROM dbo.Contracts c
    INNER JOIN dbo.Employees e ON e.EmployeeID = c.EmployeeID
    ORDER BY c.StartDate DESC, c.ContractID DESC
  `);
  return result.recordset;
}

async function findContractById(pool, contractId) {
  const result = await pool
    .request()
    .input('ContractID', sql.Int, contractId)
    .query(`
      SELECT c.ContractID, c.ContractNumber, c.EmployeeID, e.EmployeeCode, e.FullName,
             c.ContractType, c.SignedDate, c.StartDate, c.EndDate,
             c.BaseSalary, c.Status, c.Note
      FROM dbo.Contracts c
      INNER JOIN dbo.Employees e ON e.EmployeeID = c.EmployeeID
      WHERE c.ContractID = @ContractID
    `);
  return result.recordset[0] || null;
}

async function createContract(pool, payload) {
  const result = await pool
    .request()
    .input('ContractNumber', sql.VarChar(30), payload.ContractNumber)
    .input('EmployeeID', sql.Int, Number(payload.EmployeeID))
    .input('ContractType', sql.VarChar(20), payload.ContractType)
    .input('SignedDate', sql.Date, payload.SignedDate)
    .input('StartDate', sql.Date, payload.StartDate)
    .input('EndDate', sql.Date, payload.EndDate || null)
    .input('BaseSalary', sql.Decimal(18, 2), Number(payload.BaseSalary))
    .input('Status', sql.VarChar(20), payload.Status || 'Active')
    .input('Note', sql.NVarChar(255), payload.Note || null)
    .query(`
      INSERT INTO dbo.Contracts (
        ContractNumber, EmployeeID, ContractType, SignedDate,
        StartDate, EndDate, BaseSalary, Status, Note
      )
      OUTPUT INSERTED.ContractID
      VALUES (
        @ContractNumber, @EmployeeID, @ContractType, @SignedDate,
        @StartDate, @EndDate, @BaseSalary, @Status, @Note
      )
    `);
  return result.recordset[0];
}

async function updateContract(pool, contractId, payload) {
  await pool
    .request()
    .input('ContractID', sql.Int, contractId)
    .input('ContractNumber', sql.VarChar(30), payload.ContractNumber)
    .input('ContractType', sql.VarChar(20), payload.ContractType)
    .input('SignedDate', sql.Date, payload.SignedDate)
    .input('StartDate', sql.Date, payload.StartDate)
    .input('EndDate', sql.Date, payload.EndDate || null)
    .input('BaseSalary', sql.Decimal(18, 2), Number(payload.BaseSalary))
    .input('Status', sql.VarChar(20), payload.Status || 'Active')
    .input('Note', sql.NVarChar(255), payload.Note || null)
    .query(`
      UPDATE dbo.Contracts
      SET ContractNumber = @ContractNumber,
          ContractType   = @ContractType,
          SignedDate     = @SignedDate,
          StartDate      = @StartDate,
          EndDate        = @EndDate,
          BaseSalary     = @BaseSalary,
          Status         = @Status,
          Note           = @Note
      WHERE ContractID = @ContractID
    `);
}

async function terminateEmployment(pool, { employeeId, terminateDate, reason }) {
  await pool
    .request()
    .input('EmployeeID', sql.Int, Number(employeeId))
    .input('TerminateDate', sql.Date, terminateDate)
    .input('Reason', sql.NVarChar(255), reason || null)
    .execute('dbo.sp_Tx_TerminateEmployment');
}

module.exports = {
  findAllContracts,
  findContractById,
  createContract,
  updateContract,
  terminateEmployment,
};
