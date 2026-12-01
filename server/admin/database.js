const { Pool } = require('pg');
const { readFileSync } = require('fs');

function createPool() {
  const url = process.env.CONTRACT_DATABASE_URL || process.env.DATABASE_URL;
  if (!url) throw new Error('Contract database URL is required');
  return new Pool({
    connectionString: url,
    max: 5,
    connectionTimeoutMillis: 7000,
    statement_timeout: 15000,
    ssl: process.env.PGSSLROOTCERT
      ? {
          ca: readFileSync(process.env.PGSSLROOTCERT, 'utf8'),
          rejectUnauthorized: true,
        }
      : undefined,
  });
}
module.exports = { createPool };
