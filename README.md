# FoundIt

**Lost it? Let's Find It Together.**

Platform pencarian dan pengelolaan barang hilang berbasis komunitas, dibangun dengan Flutter & Dart untuk UTS Pemrograman Mobile II.

---

## Tentang Aplikasi

FoundIt membantu masyarakat menemukan kembali barang yang hilang secara aman, cepat, dan terorganisasi. Berbeda dari media sosial konvensional, FoundIt membangun ekosistem kolaboratif melalui pencarian terstruktur, peta radius, sistem verifikasi kepemilikan (pertanyaan rahasia maks. 3x), dan In-App Chat privat.

## Fitur

### MVP UTS (12 fitur)

| No  | Fitur              | Deskripsi                                                                                                                      |
| :-- | :----------------- | :----------------------------------------------------------------------------------------------------------------------------- |
| 1   | Login Google       | Autentikasi Firebase Authentication (Google Auth)                                                                              |
| 2   | Dashboard Katalog  | Katalog visual laporan barang hilang & ditemukan, dengan halaman detail                                                        |
| 3   | Form Laporan       | Formulir lost/found: nama, kategori, ciri khusus, foto, lokasi, imbalan                                                        |
| 4   | Pencarian & Filter | Pencarian kata kunci + filter kategori/status                                                                                  |
| 5   | Filter & Pencarian | Layar filter lengkap: lokasi, kata kunci, kategori, status, radius slider 1-10 km, urutkan, Reset/Terapkan                     |
| 6   | Peta Radius (OSM)  | Peta interaktif OpenStreetMap dengan pin bernomor, radius slider, daftar laporan terdekat                                      |
| 7   | Klaim & Status     | Klaim dengan pertanyaan rahasia (maks. 3x) untuk Found; "Hubungi Pelapor" untuk Lost; status Open/Resolved; bukti serah terima |
| 8   | In-App Chat        | Obrolan real-time privat (Firestore) setelah klaim disetujui; share lokasi & foto                                              |
| 9   | Notifikasi Lokal   | Notifikasi barang temuan cocok / klaim masuk (flutter_local_notifications)                                                     |
| 10  | Profil Dasar       | Edit nama/foto, statistik (Laporan/Selesai/Klaim), Laporan Saya, pengaturan, logout                                            |
| 11  | Semua Laporan      | Layar daftar semua laporan dengan search & filter                                                                              |
| 12  | Laporan Saya       | Layar daftar laporan milik pengguna (tab Semua/Hilang/Ditemukan)                                                               |

### UI tambahan (diintegrasikan ke MVP)

- TopBanner (alert di atas layar, auto-dismiss)
- MapPreview di detail laporan
- Tombol "Hubungi Pelapor" untuk item Hilang
- Animasi transisi halaman (fade + slide + scale)

## Screenshot

|                     Onboarding 1                      |                     Onboarding 2                      |                     Login                      |
| :---------------------------------------------------: | :---------------------------------------------------: | :--------------------------------------------: |
| ![Onboarding 1](docs/screenshots/ss-onboarding-1.png) | ![Onboarding 2](docs/screenshots/ss-onboarding-2.png) | ![Login](docs/screenshots/01-login-google.png) |

|                      Halaman Utama                      |                     Form Laporan                      |                         Peta Radius                          |
| :-----------------------------------------------------: | :---------------------------------------------------: | :----------------------------------------------------------: |
| ![Halaman Utama](docs/screenshots/ss-halaman-utama.png) | ![Form Laporan](docs/screenshots/ss-form-laporan.png) | ![Peta Radius](docs/screenshots/ss-peta-radius-aroundme.png) |

|                       Filter & Pencarian                        |                      Detail Laporan                       |                     Klaim Barang                      |
| :-------------------------------------------------------------: | :-------------------------------------------------------: | :---------------------------------------------------: |
| ![Filter & Pencarian](docs/screenshots/ss-filter-pencarian.png) | ![Detail Laporan](docs/screenshots/ss-detail-laporan.png) | ![Klaim Barang](docs/screenshots/ss-klaim-barang.png) |

|                    Notifikasi                     |                   Profil                   |     
| :-----------------------------------------------: | :----------------------------------------: | 
| ![Notifikasi](docs/screenshots/ss-notifikasi.png) | ![Profil](docs/screenshots/ss-profile.png) |     

## Tech Stack

| Komponen           | Teknologi                                 |
| :----------------- | :---------------------------------------- |
| Frontend           | Flutter (Dart)                            |
| State Management   | Provider                                  |
| Autentikasi        | Firebase Authentication (Google Auth)     |
| Database & Chat    | Cloud Firestore (real-time via snapshots) |
| Media Storage      | Cloudinary (unsigned upload, tanpa Blaze) |
| Peta & Geolokasi   | OpenStreetMap (flutter_map, geolocator)   |
| Notifikasi         | flutter_local_notifications (lokal)       |
| Internasionalisasi | flutter_localizations (locale id-ID)      |

## Struktur Proyek

```
lib/
  main.dart, firebase_options.dart
  data/            (dummy_reports, firestore_collections)
  models/          (ItemReport, AppUser, Claim, ChatMessage)
  providers/       (AuthProvider, ItemProvider)
  screens/
    auth/          (auth_gate, login, onboarding1/2)
    dashboard/     (dashboard)
    reports/       (report_form, detail_report, reports_list, filter_search, location_picker)
    map/           (map_screen)
    chat/          (chat_list, chat_room)
    claim/         (claim_screen)
    profile/       (profile_screen)
    notifications/ (notifications_screen)
  services/        (chat, claim, image_upload, reverse_geocoding, notifications/)
  theme/           (app_colors, app_spacing, app_shadows, app_text_styles, app_theme)
  utils/           (app_router, app_transitions)
  widgets/         (app_bottom_nav, map_preview, report_card, state_views, status_badge, top_banner)
```

## Cara Menjalankan

### Prasyarat

- Flutter SDK ^3.13.2
- Android SDK (untuk build APK)
- Akun Firebase (project `foundit-apps`) — lihat `docs/FIREBASE_SETUP.md`

### Langkah

```bash
flutter pub get
flutter run -d chrome          # web (cepat, untuk cek UI)
flutter build apk --debug      # build APK
flutter run -d <device-id>     # Android (MuMu/HP)
```

Untuk Android, sambungkan perangkat lalu jalankan `flutter run`.

## Dokumentasi

| File                                              | Keterangan                                               |
| :------------------------------------------------ | :------------------------------------------------------- |
| `docs/FoundIt-Project.md`                         | Ringkasan proyek, masalah, fitur, arsitektur, biaya      |
| `docs/FIRESTORE_SCHEMA.md`                        | Skema koleksi Firestore                                  |
| `docs/FIREBASE_SETUP.md`                          | Checklist setup Firebase & Cloudinary + rules production |
| `docs/BLACKBOX_TESTING.md`                        | Tabel pengujian Blackbox (29 skenario)                   |
| `docs/PETA_DOKUMENT.md`                           | Indeks dokumen + struktur kode                           |
| `docs/TEMA-DESIGN.md`                             | Catatan tema & design system                             |
| `docs/screenshots/`                               | Bukti screenshot pengujian                               |
| `docs/UTS TIF Ganjil 2026-2027 TIF RP 24B CID.md` | Ketentuan UTS                                            |
| `firestore.rules`                                 | Rules Firestore (production)                             |
| `storage.rules`                                   | Rules Storage (opsional, tidak dipakai)                  |

## Anggota Kelompok

| Nama            | NIM         | Kelas           | Peran     |
| --------------- | ----------- | --------------- | --------- |
| Aditya Beckham  | 24552011066 | TIF RP 24 B CID | Developer |
| Alpin Aminulloh | 24552011368 | TIF RP 24 B CID | Developer |

## Dosen Pengampu

Dedi Rosadi, S.Kom. — Pemrograman Mobile II / 3 SKS

## Lisensi

Proyek akademik UTS Pemrograman Mobile II. Tidak untuk distribusi komersial.
