import db from '$lib/db.js';

// Load history entries ordered by year ascending
export async function load() {
  const [entries] = await db.query(
    'SELECT id, year, title, description FROM history ORDER BY year ASC'
  );
  return { entries };
}
