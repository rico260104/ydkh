import db from '$lib/db.js';

// Load contact info from foundation profile
export async function load() {
  const [rows] = await db.query(
    'SELECT name, email, phone, address, maps_embed_url FROM foundation_profile LIMIT 1'
  );
  return { contact: rows[0] ?? null };
}
