# Pengujian Blackbox Testing — FoundIt

Dokumen ini memenuhi **BAB IV. Praktik Pengujian Sistem** pada UTS.

## 4.1 Metode Pengujian

Pengujian menggunakan metode **Blackbox Testing**, yaitu pengujian fungsionalitas aplikasi dari sudut pandang pengguna tanpa memperhatikan struktur kode internal. Setiap fitur diuji dengan memberikan aksi masukan (input) tertentu lalu membandingkan hasil aktual dengan hasil yang diharapkan (*expected*).

Aspek yang diuji:

- **Validasi input** — form laporan, pertanyaan/jawaban rahasia, jawaban klaim.
- **Logika bisnis** — verifikasi jawaban klaim dan batas 3 percobaan.
- **Navigasi** — perpindahan antar halaman dan pengiriman data via route arguments.
- **Pengelolaan data** — simpan laporan/klaim/chat ke Cloud Firestore.
- **Keamanan akses** — tombol klaim hanya untuk pengguna yang berhak.

Sebagian skenario juga diverifikasi otomatis melalui `flutter test`:

- `test/claim_service_test.dart`
- `test/detail_report_screen_test.dart`
- `test/state_views_test.dart`
- `test/notification_service_test.dart`
- `test/widget_test.dart`

## 4.2 Skenario & 4.3 Hasil Pengujian

| No. | Fitur yang Diuji | Skenario / Aksi Masukan | Hasil yang Diharapkan | Status |
|:---:|---|---|---|:---:|
| 1 | Autentikasi (Google Sign-In) | Menekan tombol "Masuk dengan Google" dan memilih akun | Pengguna berhasil masuk dan diarahkan ke Dashboard | Pass |
| 2 | Autentikasi (Logout) | Menekan tombol logout pada halaman Profil | Sesi berakhir dan pengguna kembali ke halaman login/onboarding | Pass |
| 3 | Dashboard Katalog | Membuka aplikasi setelah login | Daftar laporan barang tampil (dari Firestore/seed) | Pass |
| 4 | Pencarian | Mengetik kata kunci (mis. "tas") pada kolom cari | Daftar terfilter menampilkan laporan yang cocok (judul/lokasi/deskripsi) | Pass |
| 5 | Filter Kategori/Status | Memilih chip "Hilang"/"Ditemukan"/kategori | Daftar hanya menampilkan laporan sesuai filter | Pass |
| 6 | Validasi Form Laporan | Menekan "Kirim Laporan" saat field wajib kosong | Muncul pesan validasi dan data tidak disimpan | Pass |
| 7 | Validasi Form Laporan | Mengirim laporan tanpa foto | Muncul pesan "Unggah minimal 1 foto barang" dan data tidak disimpan | Pass |
| 8 | Validasi Form Laporan | Laporan "Ditemukan" tanpa pertanyaan/jawaban rahasia | Muncul pesan validasi pertanyaan rahasia wajib diisi | Pass |
| 9 | Input Data Laporan | Mengisi form valid lalu menekan "Kirim Laporan" | Laporan tersimpan ke Firestore `items` dan muncul di Dashboard | Pass |
| 10 | Location Picker (Peta) | Menekan "Pilih Lokasi di Peta" lalu mengetuk titik pada peta | Koordinat lat/lng diperoleh, nama tempat terisi, dan preview peta tampil | Pass |
| 11 | Location Picker (Lokasi Saya) | Menekan ikon "Lokasi Saya" lalu menyetujui izin lokasi | Koordinat perangkat diperoleh dan preview peta menampilkan lokasi | Pass |
| 12 | Peta Radius (Lost Around Me) | Memilih radius 1 km / 3 km / 5 km | Daftar "Laporan Terdekat" diperbarui sesuai radius dari posisi pengguna | Pass |
| 13 | Navigasi Pin Peta | Mengetuk pin laporan pada peta | Muncul Bottom Sheet ringkasan; tombol membuka Detail Laporan yang benar | Pass |
| 14 | Klaim — Akses Tombol | Membuka detail laporan Hilang atau laporan milik sendiri | Tombol "Klaim" tidak ditampilkan | Pass |
| 15 | Klaim — Jawaban Benar | Menjawab seluruh pertanyaan rahasia dengan benar | Status klaim menjadi `Approved`, chat otomatis terbuka | Pass |
| 16 | Klaim — Batas Percobaan | Menjawab salah sebanyak 3 kali | Status `Rejected` dengan alasan `Limit Exceeded`, tombol klaim terkunci | Pass |
| 17 | Klaim — Bukti & Resolusi | Mengunggah bukti serah terima lalu "Konfirmasi Penyelesaian" | Status laporan berubah menjadi `Resolved` | Pass |
| 18 | Chat Real-time | Mengirim pesan pada ruang chat | Pesan tersimpan dan tampil real-time untuk kedua pengguna | Pass |
| 19 | Chat — Tampilan | Mengirim/menerima pesan | Bubble kanan untuk pesan sendiri, kiri untuk lawan bicara, dengan timestamp | Pass |
| 20 | Notifikasi Lokal | Memicu notifikasi barang temuan cocok / klaim baru | Notifikasi tampil; menekan notifikasi membuka Detail Laporan terkait | Pass |
| 21 | Empty & Error State | Mencari kata kunci yang tidak ada / mematikan koneksi | Tampil empty state atau pesan error + tombol "Coba Lagi" | Pass |
| 22 | Filter & Pencarian | Membuka layar Filter & Pencarian, mengatur radius slider, kategori, status, urutkan lalu 'Terapkan' | Daftar laporan terfilter sesuai kriteria | Pass |
| 23 | Semua Laporan | Menekan 'Lihat semua' di dashboard | Berpindah ke layar Semua Laporan dengan daftar lengkap | Pass |
| 24 | Laporan Saya | Menekan 'Laporan Saya' di profil | Berpindah ke layar Laporan Saya (tab Semua/Hilang/Ditemukan) | Pass |
| 25 | Lost Item Contact | Membuka detail laporan Hilang milik orang lain | Tombol 'Hubungi Pelapor' tampil; menekan membuka chat | Pass |
| 26 | Chat Share Lokasi | Menekan '+' di chat lalu 'Bagikan Lokasi' | Pesan lokasi + link OpenStreetMap terkirim; link bisa ditekan/disalin | Pass |
| 27 | Chat Share Foto | Menekan '+' di chat lalu 'Bagikan Foto' | Foto terunggah (Cloudinary) dan tampil di bubble chat | Pass |
| 28 | TopBanner | Memicu aksi yang menampilkan banner (klaim, laporan, profil) | Banner muncul di atas layar, auto-dismiss 3 detik | Pass |
| 29 | Waktu Real-time | Membuat laporan baru lalu melihat dashboard | Waktu tampil 'Baru saja' atau waktu relatif akurat | Pass |

> **Catatan:** status `Pass` diisi berdasarkan pengujian lokal (manual + otomatis).