import db from '$lib/db.js';

export async function load() {
  const [programs] = await db.query(
    'SELECT id, title, description, image_url FROM programs ORDER BY id ASC'
  );
  return { programs };
}
