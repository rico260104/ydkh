import mysql from 'mysql2/promise';

// Support both Railway-injected env vars (MYSQL*) and local .env (DB_*)
const pool = mysql.createPool({
  host:     process.env.MYSQLHOST     || process.env.DB_HOST     || 'localhost',
  port:     Number(process.env.MYSQLPORT || process.env.DB_PORT) || 3306,
  user:     process.env.MYSQLUSER     || process.env.DB_USER     || 'root',
  password: process.env.MYSQLPASSWORD || process.env.DB_PASSWORD || '',
  database: process.env.MYSQLDATABASE || process.env.DB_NAME     || 'ydkh',
  waitForConnections: true,
  connectionLimit: 10,
  ssl: process.env.MYSQL_SSL ? { rejectUnauthorized: false } : undefined
});

export default pool;
