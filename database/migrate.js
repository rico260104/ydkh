/**
 * Migration runner — creates tables if they don't exist.
 * Safe to run on every startup (idempotent via CREATE TABLE IF NOT EXISTS).
 * Usage: node database/migrate.js
 */

import { readFileSync } from 'fs';
import { createConnection } from 'mysql2/promise';
import { fileURLToPath } from 'url';
import { dirname, join } from 'path';

const __dirname = dirname(fileURLToPath(import.meta.url));

async function migrate() {
  const connection = await createConnection({
    host:     process.env.MYSQLHOST     || process.env.DB_HOST     || 'localhost',
    port:     Number(process.env.MYSQLPORT || process.env.DB_PORT) || 3306,
    user:     process.env.MYSQLUSER     || process.env.DB_USER     || 'root',
    password: process.env.MYSQLPASSWORD || process.env.DB_PASSWORD || '',
    database: process.env.MYSQLDATABASE || process.env.DB_NAME     || 'ydkh',
    ssl:      process.env.MYSQL_SSL ? { rejectUnauthorized: false } : undefined,
    multipleStatements: true
  });

  const schema = readFileSync(join(__dirname, 'schema.sql'), 'utf8');
  await connection.query(schema);
  console.log('[migrate] Tables ready.');

  // Auto-seed if foundation_profile is empty
  const [rows] = await connection.query('SELECT COUNT(*) AS total FROM foundation_profile');
  if (rows[0].total === 0) {
    console.log('[migrate] No data found — running seed...');
    const seed = readFileSync(join(__dirname, 'seed.sql'), 'utf8');
    await connection.query(seed);
    console.log('[migrate] Seed complete.');
  } else {
    console.log('[migrate] Data already exists — skipping seed.');
  }

  await connection.end();
}

migrate().catch((err) => {
  console.error('[migrate] Failed:', err.message);
  process.exit(1);
});
