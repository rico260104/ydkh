-- ============================================================
-- Seed data (sample) — replace with real content before launch
-- UI text (content) is in Indonesian as per convention
-- ============================================================

USE ydkh;

-- Foundation profile
INSERT INTO foundation_profile (name, tagline, description, vision, mission, email, phone, address)
VALUES (
  'Yayasan Dhamar Kahuripan Haqqullah',
  'Berkhidmat untuk umat, berlandaskan kebenaran ilahi.',
  'Yayasan Dhamar Kahuripan Haqqullah adalah lembaga nirlaba yang berdedikasi untuk kemajuan umat melalui pendidikan, dakwah, dan pelayanan sosial yang berlandaskan nilai-nilai Islam yang lurus.',
  'Menjadi yayasan terdepan dalam menegakkan kebenaran ilahi dan mengangkat harkat umat Islam di Indonesia.',
  'Menyelenggarakan kegiatan pendidikan dan dakwah Islam yang berkualitas.\nMemberikan pelayanan sosial kepada masyarakat yang membutuhkan.\nMembina generasi penerus yang berakhlak mulia dan beriman kuat.\nMempererat ukhuwah islamiyah di tengah masyarakat.',
  'info@ydkh.or.id',
  '+62 800 0000 0000',
  'Jl. Contoh No. 1, Kota, Provinsi, Indonesia'
);

-- History entries (timeline)
INSERT INTO history (year, title, description) VALUES
(2010, 'Gagasan Awal', 'Lahirnya gagasan pendirian yayasan oleh sekelompok tokoh masyarakat dan ulama yang bersatu tekad untuk mendirikan lembaga dakwah yang berlandaskan kebenaran ilahi.'),
(2012, 'Pendirian Yayasan', 'Yayasan Dhamar Kahuripan Haqqullah resmi berdiri dan mendapat pengesahan hukum. Susunan pengurus pertama dikukuhkan dalam sebuah majelis yang dihadiri para tokoh agama dan masyarakat.'),
(2015, 'Pengembangan Program', 'Yayasan mulai mengembangkan program-program unggulan di bidang pendidikan, dakwah, dan sosial kemasyarakatan yang menjangkau lapisan masyarakat yang lebih luas.'),
(2020, 'Dekade Pertama', 'Memasuki satu dekade keberadaannya, yayasan telah melayani ribuan warga dan memperkuat fondasi kelembagaan menuju visi jangka panjang.'),
(2024, 'Transformasi Digital', 'Yayasan melakukan transformasi digital dengan kehadiran website resmi ini sebagai wujud keterbukaan informasi dan pelayanan yang lebih baik kepada masyarakat.');

-- Board members (sample — replace with real data)
INSERT INTO board_members (name, position, photo_url, bio, display_order) VALUES
('H. Ahmad Fauzi', 'Ketua Umum', NULL, 'Memimpin yayasan dengan penuh amanah dan dedikasi sejak periode pertama kepengurusan.', 1),
('Hj. Siti Rahmawati', 'Wakil Ketua', NULL, 'Bertanggung jawab atas koordinasi program dan pengembangan sumber daya manusia yayasan.', 2),
('Ustadz Muhammad Ridwan', 'Sekretaris Umum', NULL, 'Mengelola administrasi dan kesekretariatan yayasan dengan tertib dan profesional.', 3),
('Ahmad Yusuf, S.E.', 'Bendahara Umum', NULL, 'Mengelola keuangan yayasan secara transparan dan akuntabel.', 4),
('Ustadz Hasan Basri', 'Ketua Bidang Dakwah', NULL, 'Memimpin kegiatan dakwah dan pengajian di bawah naungan yayasan.', 5),
('Dr. Nurhayati, M.Pd.', 'Ketua Bidang Pendidikan', NULL, 'Mengembangkan program pendidikan Islam yang berkualitas dan inklusif.', 6);
