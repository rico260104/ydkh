import db from '$lib/db.js';

export async function load() {
  const [rows] = await db.query(
    'SELECT name, email, phone, address, maps_embed_url FROM foundation_profile LIMIT 1'
  );
  return { contact: rows[0] ?? null };
}

export const actions = {
  default: async ({ request }) => {
    const data = await request.formData();
    const name    = data.get('name')?.toString().trim() ?? '';
    const email   = data.get('email')?.toString().trim() ?? '';
    const message = data.get('message')?.toString().trim() ?? '';

    if (!name || !email || !message) {
      return { success: false, error: 'Semua kolom wajib diisi.' };
    }

    await db.query(
      'INSERT INTO contact_messages (name, email, message) VALUES (?, ?, ?)',
      [name, email, message]
    );

    return { success: true };
  }
};
