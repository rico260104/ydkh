# Yayasan Dhamar Kahuripan Haqqullah — Website Company Profile

Website company profile resmi **Yayasan Dhamar Kahuripan Haqqullah**, dibangun dengan SvelteKit, Tailwind CSS, dan MySQL.

## Prasyarat

- Node.js >= 18
- MySQL >= 8

## Setup

```bash
# 1. Install dependencies
npm install

# 2. Konfigurasi database
cp .env.example .env
# Isi nilai di .env sesuai konfigurasi MySQL lokal

# 3. Jalankan schema & seed
npm run db:seed

# 4. Letakkan file logo di static/logo.png

# 5. Jalankan server development
npm run dev
```

## Struktur Utama

```
src/
  routes/
    +layout.svelte            # Navbar & Footer global
    +page.svelte              # Beranda
    history/+page.svelte      # Sejarah Pendirian
    management/+page.svelte   # Susunan Pengurus
    contact/+page.svelte      # Kontak
  lib/
    db.js                     # Koneksi MySQL (pool)
database/
  schema.sql                  # DDL tabel
  seed.sql                    # Data contoh
  seed.js                     # Runner seed Node.js
static/
  logo.png                    # Logo yayasan (letakkan manual)
```

## Konvensi Kode

- Kode, nama tabel, kolom, variabel → **Bahasa Inggris**
- Teks tampil ke pengguna → **Bahasa Indonesia**

## Build Produksi

```bash
npm run build
node build   # atau deploy ke server Node.js
```
