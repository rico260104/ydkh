import db from '$lib/db.js';

// Load data for the Beranda (Home) page
export async function load() {
  const [profile] = await db.query(
    'SELECT name, tagline, description, vision, mission FROM foundation_profile LIMIT 1'
  );
  const [stats] = await db.query(
    'SELECT COUNT(*) AS total_members FROM board_members'
  );

  return {
    profile: profile[0] ?? null,
    total_members: stats[0]?.total_members ?? 0
  };
}
