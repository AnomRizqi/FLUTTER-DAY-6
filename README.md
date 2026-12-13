# Aplikasi Notifikasi Kampus — Flutter + REST API + FCM

- **Nama:** Anom Rizqi
- **NIM:** 1124160146

Aplikasi mobile Flutter yang terhubung ke Firebase Authentication, Firebase Cloud Messaging (FCM), dan backend REST API (`notification_api` Flask + MySQL via Ngrok). Setiap perangkat yang login otomatis terdaftar di database beserta FCM token-nya, bisa mengubah data profil mahasiswa, membaca riwayat di Kotak Masuk, dan memperbarui status baca secara *real-time* ke Web Admin.

---

## Fitur Utama

- **Login Firebase + Bearer Token:** Mengirim Firebase ID Token di header `Authorization: Bearer <token>` pada setiap request ke backend.
- **Auto-Sync Device & FCM Token:** Saat Dashboard dibuka (atau token berubah), FCM token HP otomatis didaftarkan ke `POST /api/me/devices` dan dihapus saat logout (`DELETE /api/me/devices/<token>`).
- **Kelola Profil Mahasiswa:** Ubah Nama, NIM, Program Studi, Angkatan, dan No. HP (`PUT /api/me`) lengkap dengan validasi lokal dan validasi server (`422` / `409`).
- **Kotak Masuk & Status Baca Real-Time:** Riwayat notifikasi dengan filter *Belum dibaca saja*, *pull-to-refresh*, *Tandai semua dibaca*, serta otomatis menandai *sudah dibaca* (`PATCH /api/me/notifications/<id>/read`) saat notifikasi dibuka dari push notification maupun dari Kotak Masuk.

---

## Struktur Folder `lib/`

```text
lib/
├── api/
│   ├── api_config.dart             # Konfigurasi Base URL API (Ngrok / lokal) & timeout
│   └── api_service.dart            # Mesin HTTP request, Bearer token, & fungsi endpoint
├── models/
│   ├── user_profile.dart           # Model profil user & parsing JSON (fromJson)
│   └── app_notification.dart       # Model notifikasi kotak masuk & toDetailMap()
├── screens/
│   ├── dashboard_screen.dart       # Halaman utama setelah login (profil + badge notif)
│   ├── profile_screen.dart         # Form ubah profil mahasiswa (validasi 2 lapis)
│   └── inbox_screen.dart           # Daftar kotak masuk notifikasi & filter unread
├── fcm_token_card.dart             # Kartu tampil & salin FCM token perangkat
├── firebase_options.dart           # Konfigurasi Firebase project
├── main.dart                       # Entry point, AuthWrapper, & halaman Login
├── notification_detail_screen.dart # Detail notifikasi + auto mark-as-read ke API
└── notification_service.dart       # Handler FCM foreground, background, & terminated
```

---

## Cara Menjalankan

1. Pastikan backend Flask (`notification_api`), MySQL (Laragon), dan tunnel Ngrok sudah berjalan.
2. Sesuaikan `baseUrl` di `lib/api/api_config.dart` (diakhiri `/api`), lalu jalankan aplikasi:
   ```bash
   flutter pub get
   flutter run
   ```
3. Untuk membuat file APK *release*:
   ```bash
   flutter build apk --release
   ```

---

## 📱 Tangkapan Layar (Screenshots)

### 1. Autentikasi, Dashboard & Ubah Profil

| Login Aplikasi | Dashboard (Profil Belum Lengkap) | Ubah Profil (`Profil Saya`) |
| :---: | :---: | :---: |
| <img src="screenshots/login.png" alt="Login Aplikasi" width="210"> | <img src="screenshots/dashboard_belum_lengkap.png" alt="Dashboard Belum Lengkap" width="210"> | <img src="screenshots/ubah_profil.png" alt="Ubah Profil" width="210"> |

---

### 2. Pengujian Multi-Device (Dashboard & FCM Token)

| Device 1 (`Deny Dermawan`) | Device 2 (`Ahmad Ilyas`) | Device 3 (`Firlo`) | Device 4 (`Nathan Edi`) | Device 5 (`Azril Global`) |
| :---: | :---: | :---: | :---: | :---: |
| <img src="screenshots/device_deny.jpg" alt="Device Deny Dermawan" width="165"> | <img src="screenshots/device_ahmad.png" alt="Device Ahmad Ilyas" width="165"> | <img src="screenshots/device_firlo.jpg" alt="Device Firlo" width="165"> | <img src="screenshots/device_nathan.jpg" alt="Device Nathan Edi" width="165"> | <img src="screenshots/device_azril.jpg" alt="Device Azril Global" width="165"> |

---

### 3. Pengujian Push Notification (FCM dengan Gambar)

| Notifikasi 1 — Deny (`Deni binong banjir`) | Notifikasi 2 — Ahmad Ilyas (`binong jadi kali`) | Notifikasi 3 — Firlo (`BINONG TENGGLEMMMM`) | Notifikasi 4 — Nathan (`login tan`) | Notifikasi 5 — Azril (`war neck`) |
| :---: | :---: | :---: | :---: | :---: |
| <img src="screenshots/notif_deni.jpg" alt="Notifikasi Deny" width="165"> | <img src="screenshots/notif_ilyas.jpg" alt="Notifikasi Ahmad Ilyas" width="165"> | <img src="screenshots/notif_firlo.jpg" alt="Notifikasi Firlo" width="165"> | <img src="screenshots/notif_nathan.jpg" alt="Notifikasi Nathan" width="165"> | <img src="screenshots/notif_azril.jpg" alt="Notifikasi Azril" width="165"> |

---

### 4. Web Admin (`Notifikasi Kampus`)

Seluruh akun mahasiswa yang login dari aplikasi Flutter (13 user) beserta 6 perangkat Android yang terhubung lewat Ngrok langsung tercatat otomatis di database MySQL dan tampil di Web Admin:

| Data User (Web Admin) | Device Terdaftar (Web Admin) |
| :---: | :---: |
| <img src="screenshots/web_users.jpg" alt="Data User Web Admin" width="420"> | <img src="screenshots/web_devices.jpg" alt="Device Terdaftar Web Admin" width="420"> |
