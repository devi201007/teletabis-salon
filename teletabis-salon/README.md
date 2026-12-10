# Teletabis Salon

## Menjalankan aplikasi dengan MySQL

1. Jalankan service **MySQL** dari Laragon.
2. Buka phpMyAdmin, pilih **Import**, lalu impor file `database.sql`. File ini membuat database `teletabis_salon`, tabel aplikasi, dua akun demo, dan 30 layanan awal.
3. Salin `.env.example` menjadi `.env`, lalu sesuaikan host, port, username, dan password MySQL dengan konfigurasi Laragon.
4. Dari folder proyek, jalankan `npm install`.
5. Terapkan skema stok secara aman dan aditif dengan `npm run db:migrate`.
6. Isi data barang dan relasi pemakaian layanan dengan `npm run db:seed`.
7. Jalankan `npm start`.
8. Buka http://localhost:3000.
cd C:\laragon\www\teletabis-salon\teletabis-salon
npm run migrate

Jika mengubah `DB_NAME` di `.env`, samakan nama database dengan yang dibuat di phpMyAdmin. Jangan unggah atau bagikan `.env` maupun `.datakey`. `.datakey` dibuat otomatis saat server pertama kali dijalankan; simpan cadangannya dengan aman karena diperlukan untuk membaca nomor HP yang terenkripsi.

Akun demo setelah impor:

- Admin operasional: `admin@teletabis.id` / `Admin_Teletabis#123`
- Admin keamanan: `keamanan@teletabis.id` / `Keamanan_Teletabis#2026`
- Kasir: `kasir@teletabis.id` / `Kasir_Teletabis#2026`
- Customer: `bilqis@teletabis.id` / `Bilqis123#`
- Customer: 'bleeeh@teletabis.id' / 'Bilqis21#baik'
 olenbulegay@teletabis.id / Olen_Buronan#123

 Bekam (sering juga disebut cupping therapy atau al-hijamah) adalah metode pengobatan tradisional dan terapi komplementer yang menggunakan cangkir atau mangkuk khusus untuk menciptakan tekanan vakum dan menyedot permukaan kulit.

 alat bekam

Segera ganti password demo setelah login. Pembatasan jam login admin/kasir saat ini **dinonaktifkan**. Untuk mengaktifkannya kembali, atur `LOGIN_HOURS_ENABLED=1` di `.env` lalu restart server. Nilai `0` (default) menonaktifkannya; fungsi pemeriksaan jam tetap tersedia di server.

> Database SQLite lama (`salon.db`) tidak dihapus atau otomatis dipindahkan. Impor `database.sql` menyiapkan database MySQL baru; ekspor data SQLite lama secara terpisah sebelum beralih jika ada data yang ingin dipertahankan.

## Mengelola layanan dan foto

Admin operasional dapat menambah atau mengedit layanan dari dashboard, termasuk harga reguler, harga diskon, durasi, dan foto. Harga diskon harus lebih kecil daripada harga reguler. Harga yang ditampilkan pada booking disimpan sebagai snapshot, sehingga perubahan harga berikutnya tidak mengubah booking lama. Penghapusan meminta password admin dan hanya menonaktifkan layanan.

Unggah foto JPG, PNG, atau WebP (maksimal 5 MB) langsung dari browser dashboard admin. Untuk layanan yang sudah ada, klik **Ganti foto** di baris layanan, pilih gambar dari perangkat, dan aplikasi otomatis menyimpan foto serta menghubungkannya ke database dan halaman website. Saat menambah/mengedit layanan, formulir juga menerima unggahan dan menampilkan pratinjau. Isi database menyimpan alamat foto, sedangkan berkas gambar disimpan di `public/images/services/`. Saat server mulai, foto lama yang nama filenya sama atau mirip dengan nama layanan akan dicocokkan dan alamatnya diperbaiki otomatis. Foto tampil dalam kartu dengan ukuran dan crop seragam.

Setiap layanan memiliki penjelasan yang disimpan di database, ditampilkan saat tombol **Lihat detail** dipilih, dan bisa diedit dari dashboard admin. Nama dan jabatan empat staf pada halaman Tentang Kami saat ini adalah contoh; sesuaikan dengan nama tim salon yang sebenarnya.

Foto suasana salon di halaman Tentang Kami berada di `public/images/salon/` sebagai `foto_salon_1.jpg`, `foto_salon_2.jpg`, dan `foto_salon_3.jpg`. Foto empat staf berada di `public/images/team/` sebagai `stafF-1.jpg` sampai `stafF-4.jpg`.

Konten halaman bisa diedit di `public/index.html`, `public/layanan.html`, `public/tentang-kami.html`, `public/login.html`, dan `public/dashboard.html`. `public/app.js` mengatur data dinamis dan interaksi form.

## Kategori admin dan stok barang

Peran admin dipisah dengan izin server: **Admin Operasional** hanya mengelola stok dan layanan, sedangkan **Admin Keamanan** hanya mengakses monitoring, pengguna, audit, backup/restore, dan penguncian sesi. Jalankan `npm run db:migrate` untuk memperbarui database lama; migrasi mengubah admin lama menjadi admin operasional dan membuat akun admin keamanan demo bila belum ada. Ganti password demo segera setelah login. Daftar booking disembunyikan dari halaman admin; booking customer dan kasir tetap tersedia. Customer dapat memilih beberapa layanan dalam satu pengajuan; setiap layanan tampil sebagai baris booking tersendiri pada waktu yang dipilih. Bahan opsional per layanan dapat ditetapkan admin operasional dengan jumlah pemakaian dan biaya tambahan; customer dapat memilihnya saat booking, biaya menjadi bagian snapshot harga, dan stoknya ikut dihitung/dipotong saat booking dikonfirmasi.

Jalankan `npm run db:migrate` setelah mengimpor database dan sebelum server pertama kali dijalankan; migrasi menambahkan tabel stok, bahan layanan wajib/opsional, snapshot pemakaian booking, kolom status dan role yang diperlukan tanpa menghapus tabel stok lama. Setelah itu jalankan `npm run db:seed`. Seeder aman dijalankan ulang, membuat barang dengan stok 0, menetapkan ambang stok minimum, dan menghubungkan nama layanan yang cocok tanpa mengganti jumlah pemakaian yang sudah diubah admin. Layanan yang tidak cocok dicatat di log proses seed.

Admin operasional dapat memfilter barang berdasarkan kategori atau nama, menambah/mengubah/menghapus barang, mengisi stok awal banyak barang, menambah stok, mengoreksi stok, dan melihat riwayat per barang. Penambahan barang dicatat di riwayat sebagai aktivitas daftar barang. Barang yang masih digunakan oleh layanan tidak dapat dihapus. Mutasi stok dan pemakaian booking dicatat dengan saldo sebelum/sesudah, kasir/admin pencatat, serta nomor booking jika terkait. Daftar stok kasir diperbarui otomatis saat halaman sedang terbuka. Di **Kelola Layanan**, admin dapat mengatur bahan wajib dan bahan opsional beserta biaya tambahannya.

Saat kasir mengubah booking ke **dikonfirmasi** atau langsung ke **selesai**, stok barang habis pakai dikurangi atomik; alat tidak dipotong. Stok yang tidak cukup membatalkan seluruh perubahan status dan menampilkan nama barang serta jumlah yang kurang. Daftar booking di dashboard kasir dipisahkan berdasarkan seluruh status; booking menunggu menampilkan peringatan merah jika stok bahan habis pakai tidak mencukupi kebutuhan layanan. Kasir juga dapat mengubah status menjadi **ditolak** dan wajib mengisi alasan penolakan; pelanggan melihat alasan tersebut di daftar booking. Status **ditolak** dan **batal** bersifat final; customer perlu membuat booking baru untuk mengajukan kembali. Jika stok sudah terpotong sebelum booking ditolak atau dibatalkan, stok dikembalikan dari snapshot pemakaian.

## Fitur keamanan

- Peran customer/kasir/admin operasional/admin keamanan, token sesi per tab yang disimpan di `sessionStorage` (server hanya menyimpan hash token), CAPTCHA sekali pakai, dan penguncian akun setelah lima kegagalan login. Setiap tab dapat memakai akun/role berbeda tanpa logout dari tab lain. Pembatasan login admin/kasir pukul 09.00–21.00 WIB dapat diaktifkan melalui `LOGIN_HOURS_ENABLED=1`.
- Nomor HP dienkripsi AES-256-GCM; password di-hash bcrypt.
- Panic button Admin Keamanan mengakhiri sesi Admin Operasional dan kasir; sesi Admin Keamanan serta customer tetap aktif.
- Watermark dashboard menampilkan identitas akun dan IP.
- Password baru harus memenuhi kebijakan kompleksitas dan tidak boleh sama dengan tiga password terakhir; password berusia lebih dari 90 hari ditandai.
- Audit log memiliki hash SHA-256 berantai, dapat diverifikasi dari dashboard, dan akses ditolak dicatat.
- Backup admin keamanan mencakup definisi tabel dan data MySQL, dengan checksum SHA-256 di folder `backups/`. Tombol **Pulihkan backup ini** memeriksa checksum, membuat backup kondisi terkini terlebih dahulu, memulihkan data dalam transaksi, lalu mengakhiri semua sesi agar pengguna login ulang.
- Upload gambar dibatasi ukuran dan divalidasi berdasarkan signature berkas.

| Materi | Implementasi |
|---|---|
| Siklus hidup basis data | Skema MySQL/InnoDB di `database.sql` dan migrasi; backup, checksum, dan restore tersedia dari dashboard |
| RBAC dan autentikasi | Peran customer/kasir/admin operasional/admin keamanan, CAPTCHA, token sesi per tab, lockout, dan pembatasan jam login staf |
| Enkripsi dan integritas | AES-256-GCM untuk nomor HP, bcrypt untuk password, hash berantai SHA-256 untuk audit |
| Validasi dan keamanan web | Prepared statements, validasi input, Helmet, rate limit, dan validasi file upload |
| Relasi dan histori | Foreign key, indeks, serta snapshot harga pada setiap booking |
