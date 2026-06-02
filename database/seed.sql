-- ============================================================
-- Seed data (sample) — replace with real content before launch
-- UI text (content) is in Indonesian as per convention
-- ============================================================

USE ydkh_umum;

-- Foundation profile
INSERT INTO foundation_profile (name, tagline, description, vision, mission, email, phone, address)
VALUES (
  'Yayasan Dhamar Kahuripan Haqqullah',
  'Berkhidmat untuk masyarakat, berlandaskan nilai-nilai kebaikan.',
  'Yayasan Dhamar Kahuripan Haqqullah adalah lembaga nirlaba yang berdedikasi untuk kemajuan masyarakat melalui pendidikan, pemberdayaan, dan pelayanan sosial yang berlandaskan nilai-nilai kemanusiaan.',
  'Menjadi yayasan terdepan dalam mendorong kemajuan dan kesejahteraan masyarakat Indonesia.',
  'Menyelenggarakan kegiatan pendidikan dan pemberdayaan masyarakat yang berkualitas.\nMemberikan pelayanan sosial kepada masyarakat yang membutuhkan.\nMembina generasi penerus yang berkarakter dan berdaya saing.\nMempererat kebersamaan dan solidaritas di tengah masyarakat.',
  'info@ydkh.or.id',
  '+62 800 0000 0000',
  'Jl. Contoh No. 1, Kota, Provinsi, Indonesia'
);

-- History entries (timeline)
INSERT INTO history (year, title, description) VALUES
(2010, 'Gagasan Awal', 'Lahirnya gagasan pendirian yayasan oleh sekelompok tokoh masyarakat yang bersatu tekad untuk mendirikan lembaga sosial yang berlandaskan nilai kebaikan dan pengabdian kepada masyarakat.'),
(2012, 'Pendirian Yayasan', 'Yayasan Dhamar Kahuripan Haqqullah resmi berdiri dan mendapat pengesahan hukum. Susunan pengurus pertama dikukuhkan dalam sebuah pertemuan yang dihadiri para tokoh dan pemangku kepentingan.'),
(2015, 'Pengembangan Program', 'Yayasan mulai mengembangkan program-program unggulan di bidang pendidikan, pemberdayaan, dan sosial kemasyarakatan yang menjangkau lapisan masyarakat yang lebih luas.'),
(2020, 'Dekade Pertama', 'Memasuki satu dekade keberadaannya, yayasan telah melayani ribuan warga dan memperkuat fondasi kelembagaan menuju visi jangka panjang yang berkelanjutan.'),
(2024, 'Transformasi Digital', 'Yayasan melakukan transformasi digital dengan kehadiran website resmi ini sebagai wujud keterbukaan informasi dan pelayanan yang lebih baik kepada masyarakat.');

-- Board members (sample — replace with real data)
INSERT INTO board_members (name, position, photo_url, bio, display_order) VALUES
('Ahmad Fauzi', 'Ketua Umum', NULL, 'Memimpin yayasan dengan penuh amanah dan dedikasi sejak periode pertama kepengurusan.', 1),
('Siti Rahmawati', 'Wakil Ketua', NULL, 'Bertanggung jawab atas koordinasi program dan pengembangan sumber daya manusia yayasan.', 2),
('Muhammad Ridwan', 'Sekretaris Umum', NULL, 'Mengelola administrasi dan kesekretariatan yayasan dengan tertib dan profesional.', 3),
('Ahmad Yusuf, S.E.', 'Bendahara Umum', NULL, 'Mengelola keuangan yayasan secara transparan dan akuntabel.', 4),
('Hasan Basri', 'Ketua Bidang Sosial', NULL, 'Memimpin kegiatan sosial dan kemasyarakatan di bawah naungan yayasan.', 5),
('Dr. Nurhayati, M.Pd.', 'Ketua Bidang Pendidikan', NULL, 'Mengembangkan program pendidikan yang berkualitas dan inklusif untuk masyarakat.', 6);
