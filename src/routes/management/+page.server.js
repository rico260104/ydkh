import db from '$lib/db.js';

// Load board members ordered by display_order
export async function load() {
  const [members] = await db.query(
    'SELECT id, name, position, photo_url, bio FROM board_members ORDER BY display_order ASC'
  );
  return { members };
}
