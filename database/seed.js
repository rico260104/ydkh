/**
 * Node.js seed runner
 * Usage: node database/seed.js
 * Requires .env to be configured (copy from .env.example)
 */

import { readFileSync } from 'fs';
import { createConnection } from 'mysql2/promise';
import { fileURLToPath } from 'url';
import { dirname, join } from 'path';
import 'dotenv/config';

const __dirname = dirname(fileURLToPath(import.meta.url));

async function run() {
  const connection = await createConnection({
    host: process.env.DB_HOST || 'localhost',
    port: Number(process.env.DB_PORT) || 3306,
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    multipleStatements: true
  });

  console.log('Connected to MySQL.');

  const schema = readFileSync(join(__dirname, 'schema.sql'), 'utf8');
  const seed = readFileSync(join(__dirname, 'seed.sql'), 'utf8');

  console.log('Running schema...');
  await connection.query(schema);

  console.log('Running seed...');
  await connection.query(seed);

  console.log('Done! Database seeded successfully.');
  await connection.end();
}

run().catch((err) => {
  console.error('Seed failed:', err.message);
  process.exit(1);
});
