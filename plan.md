# Plan Pengembangan Concrete CMS (Lokal -> Hosting)

## Tujuan

Membangun web portofolio menggunakan Concrete CMS dari lokal (Docker) agar mudah dimigrasikan ke hosting kapan pun.

## Stack Standar

- Concrete CMS 9.x
- PHP 8.2/8.3
- MariaDB 10.11 (atau MySQL 8.0)
- Docker Compose

## Fase 1 - Fondasi Proyek

1. Buat struktur proyek dengan folder `docker/` dan `web/`.
2. Siapkan `docker-compose.yml` untuk service `app`, `db`, dan `phpmyadmin` (opsional).
3. Siapkan `.env.example`, `.env.local`, `.gitignore`, dan `README.md`.

## Fase 2 - Setup Lokal

1. Jalankan container dengan `docker compose up -d`.
2. Install Concrete CMS via Composer di folder `web/`.
3. Buka installer di browser dan hubungkan ke database container.
4. Verifikasi login dashboard, buat halaman contoh, dan upload file contoh.

## Fase 3 - Migrasi-Ready

1. Semua kredensial dan URL pakai environment variable.
2. Pisahkan konfigurasi `development`, `staging`, `production`.
3. Commit hanya source + config penting; jangan commit secret, cache, log, volume DB.

## Fase 4 - Staging

1. Siapkan `docker-compose.staging.yml`.
2. Export database dari lokal lalu import ke staging.
3. Smoke test: halaman publik, login admin, upload media, form.

## Fase 5 - Production (Hosting)

1. Freeze perubahan konten saat cutover.
2. Backup final file + database.
3. Upload source ke hosting, import DB, set env production.
4. Update domain/URL, clear cache Concrete CMS.
5. Validasi end-to-end dan monitoring 24-48 jam.

## Checklist Verifikasi

- `docker compose up -d` sukses.
- Installer Concrete CMS bisa dibuka.
- Data DB dan file upload tetap ada setelah restart container.
- Restore DB di staging sukses tanpa error.
- Error log bersih dari fatal error saat pre-go-live.

## Rollback Plan

- Simpan backup file + `.sql` sebelum deploy.
- Jika terjadi error kritis, restore file + DB ke snapshot terakhir.
