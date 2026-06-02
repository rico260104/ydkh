import db from '$lib/db.js';

// Load global site profile available to all pages via parent()
export async function load() {
  const [rows] = await db.query(
    'SELECT name, tagline, description, email, phone, address FROM foundation_profile LIMIT 1'
  );
  return {
    profile: rows[0] ?? null
  };
}
