import db from '$lib/db.js';

export async function load() {
  const [members] = await db.query(
    'SELECT id, full_name, position, photo_url, bio FROM board_members ORDER BY order_index ASC'
  );
  return { members };
}
