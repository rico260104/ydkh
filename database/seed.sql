-- ============================================================
-- Seed data — Versi Umum (sample, replace before launch)
-- UI content in Indonesian as per convention
-- ============================================================

-- Foundation profile
INSERT INTO foundation_profile (name, tagline, description, founding_story, vision, mission, email, phone, address)
VALUES (
  'Yayasan Dhamar Kahuripan Haqqullah',
  'Bersama membangun kehidupan yang lebih baik untuk semua.',
  'Yayasan Dhamar Kahuripan Haqqullah adalah lembaga nirlaba yang berdedikasi untuk kemajuan masyarakat melalui pendidikan, pemberdayaan, dan pelayanan sosial yang inklusif dan berkelanjutan.',
  'Yayasan Dhamar Kahuripan Haqqullah lahir dari keprihatinan mendalam terhadap kondisi sosial masyarakat yang memerlukan perhatian dan dukungan. Didirikan oleh sekelompok individu yang berdedikasi, yayasan ini bertekad untuk hadir sebagai mitra nyata dalam perjalanan masyarakat menuju kehidupan yang lebih baik, bermartabat, dan sejahtera.',
  'Menjadi yayasan terdepan dalam mewujudkan kehidupan masyarakat yang berdaya, sejahtera, dan bermartabat.',
  'Menyelenggarakan program pendidikan dan pemberdayaan masyarakat yang berkualitas.\nMemberikan pelayanan sosial kepada masyarakat yang membutuhkan.\nMembina generasi penerus yang berkarakter, kreatif, dan berdaya saing.\nMembangun kemitraan strategis untuk menciptakan dampak yang lebih luas.',
  'info@ydkh.or.id',
  '+62 800 0000 0000',
  'Jl. Contoh No. 1, Kota, Provinsi, Indonesia'
);

-- Milestones
INSERT INTO milestones (year, title, description) VALUES
(2010, 'Gagasan Awal', 'Sekelompok tokoh masyarakat bersepakat untuk mendirikan lembaga sosial yang dapat memberikan dampak nyata bagi kehidupan masyarakat sekitar.'),
(2012, 'Pendirian Yayasan', 'Yayasan Dhamar Kahuripan Haqqullah resmi berdiri secara hukum. Susunan pengurus pertama ditetapkan dan program awal mulai dirancang.'),
(2015, 'Pengembangan Program', 'Yayasan memperluas jangkauan program di bidang pendidikan, kesehatan, dan pemberdayaan ekonomi masyarakat.'),
(2018, 'Kemitraan Strategis', 'Terjalinnya berbagai kemitraan dengan organisasi lokal dan nasional untuk memperkuat kapasitas dan dampak program yayasan.'),
(2022, 'Penguatan Kelembagaan', 'Yayasan melakukan pembenahan internal dan penguatan tata kelola untuk memastikan keberlanjutan program jangka panjang.'),
(2024, 'Transformasi Digital', 'Peluncuran website resmi sebagai wujud keterbukaan informasi dan komitmen yayasan terhadap pelayanan publik yang lebih baik.');

-- Board members
INSERT INTO board_members (full_name, position, photo_url, bio, order_index) VALUES
('Ahmad Fauzi, S.H.', 'Ketua Umum', NULL, 'Memimpin yayasan dengan penuh amanah dan dedikasi untuk kemajuan masyarakat.', 1),
('Siti Rahmawati, M.M.', 'Wakil Ketua', NULL, 'Bertanggung jawab atas koordinasi program dan pengembangan sumber daya yayasan.', 2),
('Muhammad Ridwan', 'Sekretaris Umum', NULL, 'Mengelola administrasi dan kesekretariatan yayasan secara tertib dan profesional.', 3),
('Ahmad Yusuf, S.E.', 'Bendahara Umum', NULL, 'Mengelola keuangan yayasan secara transparan dan akuntabel.', 4),
('Hasan Basri, S.Pd.', 'Ketua Bidang Pendidikan', NULL, 'Memimpin program pendidikan dan pemberdayaan generasi muda.', 5),
('Dr. Nurhayati, M.Pd.', 'Ketua Bidang Sosial', NULL, 'Mengembangkan program sosial kemasyarakatan yang inklusif dan berkelanjutan.', 6);

-- Programs
INSERT INTO programs (title, description, image_url) VALUES
('Beasiswa Pendidikan', 'Program beasiswa untuk siswa dan mahasiswa berprestasi dari keluarga kurang mampu, agar mereka dapat terus mengakses pendidikan berkualitas tanpa hambatan finansial.', NULL),
('Pemberdayaan UMKM', 'Pendampingan dan pelatihan bagi pelaku usaha mikro, kecil, dan menengah agar mampu mengembangkan usaha secara mandiri dan berkelanjutan.', NULL),
('Kesehatan Masyarakat', 'Layanan kesehatan gratis dan penyuluhan hidup sehat untuk masyarakat di daerah yang memiliki keterbatasan akses terhadap fasilitas kesehatan.', NULL),
('Rumah Belajar', 'Pusat kegiatan belajar dan pengembangan keterampilan bagi anak-anak dan remaja di lingkungan sekitar yayasan.', NULL),
('Bantuan Sosial Darurat', 'Respon cepat berupa bantuan pangan, sandang, dan kebutuhan dasar bagi masyarakat yang terdampak bencana atau kondisi darurat.', NULL),
('Lingkungan Hidup', 'Program pelestarian lingkungan melalui penghijauan, pengelolaan sampah, dan edukasi lingkungan kepada masyarakat.', NULL);
