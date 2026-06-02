import db from '$lib/db.js';

export async function load() {
  const [items] = await db.query(
    'SELECT id, image_url, caption FROM gallery_items ORDER BY id DESC'
  );
  return { items };
}
