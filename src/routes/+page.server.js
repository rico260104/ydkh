import db from '$lib/db.js';

export async function load() {
  const [profile] = await db.query(
    'SELECT name, tagline, description, vision, mission FROM foundation_profile LIMIT 1'
  );
  const [[members], [programs], [gallery]] = await Promise.all([
    db.query('SELECT COUNT(*) AS total FROM board_members'),
    db.query('SELECT COUNT(*) AS total FROM programs'),
    db.query('SELECT COUNT(*) AS total FROM gallery_items')
  ]);

  return {
    profile: profile[0] ?? null,
    stats: {
      total_members: members[0]?.total ?? 0,
      total_programs: programs[0]?.total ?? 0,
      total_gallery: gallery[0]?.total ?? 0
    }
  };
}
