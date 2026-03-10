# Concrete CMS Local Development

## Prasyarat

- Docker Desktop aktif
- Port `8080`, `8081`, `3307` tidak dipakai aplikasi lain

## Menjalankan Proyek

1. Salin konfigurasi env jika belum ada:
   - Gunakan `.env.local` untuk lokal
2. Jalankan container:
   - `docker compose up -d --build`
3. Install Concrete CMS (sekali saja):
   - `docker compose exec app composer create-project concretecms/composer .`
4. Buka:
   - Website: `http://localhost:8080`
   - phpMyAdmin: `http://localhost:8081`

## Konfigurasi Installer Concrete CMS

- Database server: `db`
- Database name: `concrete`
- Database username: `concrete`
- Database password: lihat `.env.local`
- Database port: `3306`

## Backup Database

- Export:
  - `docker compose exec -T db mariadb-dump -u root -p${MYSQL_ROOT_PASSWORD} ${MYSQL_DATABASE} > backup_local.sql`
- Import:
  - `docker compose exec -T db mariadb -u root -p${MYSQL_ROOT_PASSWORD} ${MYSQL_DATABASE} < backup_local.sql`

## Migrasi Ke Hosting (Ringkas)

1. Backup file + SQL
2. Upload source code
3. Import SQL di hosting
4. Sesuaikan config environment produksi
5. Verifikasi halaman publik, login admin, upload file
