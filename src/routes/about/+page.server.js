import db from '$lib/db.js';

export async function load() {
  const [profile] = await db.query(
    'SELECT name, founding_story, vision, mission FROM foundation_profile LIMIT 1'
  );
  const [milestones] = await db.query(
    'SELECT id, year, title, description FROM milestones ORDER BY year ASC'
  );
  return { profile: profile[0] ?? null, milestones };
}
