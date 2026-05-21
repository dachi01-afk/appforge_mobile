# PRD — AppForge Mobile App (Client)

> **Product Requirements Document** — AppForge Flutter Mobile App
> Versi: 1.0 | Status: Draft | Terakhir diperbarui: 2026-05-21

---

## 1. Ringkasan Eksekutif

AppForge Mobile adalah aplikasi klien berbasis Flutter untuk platform pemesanan jasa pembuatan aplikasi. Aplikasi ini berinteraksi dengan Backend REST API yang telah dibangun menggunakan Laravel. Melalui aplikasi ini, klien dapat melakukan pemesanan, memantau progres, dan berkomunikasi dengan admin.

### Tujuan Bisnis
- Memberikan kemudahan bagi klien untuk memesan jasa pembuatan aplikasi melalui perangkat mobile (Android & iOS).
- Memfasilitasi pemantauan (tracking) status pengerjaan secara transparan.
- Menyediakan sarana komunikasi yang terintegrasi (chat) antara klien dan admin.

---

## 2. Arsitektur Sistem & Stack Teknologi

Aplikasi ini bertindak sebagai frontend mobile yang berkomunikasi secara eksklusif dengan backend Laravel via REST API.

### Stack Teknologi
- **Framework:** Flutter
- **Bahasa:** Dart
- **Networking:** HTTP / Dio (komunikasi REST API dengan Sanctum Auth)
- **Local Storage:** Shared Preferences / Flutter Secure Storage (untuk token & preferensi)
- **Arsitektur Kode:** Clean Architecture / MVVM

---

## 3. Persona Pengguna

### Client
- Melakukan registrasi akun baru dan login menggunakan email & password.
- Mengisi formulir detail pemesanan aplikasi (Web/Mobile/Android/iOS) dengan informasi spesifikasi, budget, dan file referensi.
- Memantau status pemesanan (dari pending hingga done).
- Berkirim pesan dan file dengan admin terkait spesifikasi aplikasi.
- Mengunggah bukti pembayaran dan melihat invoice.

---

## 4. Fitur Fungsional Mobile (MVP)

Aplikasi mobile harus mengimplementasikan fitur-fitur yang mendukung endpoint API backend:

| # | Fitur Utama | Deskripsi | Integrasi API |
|---|---|---|---|
| M1 | Autentikasi | Klien dapat mendaftar, login, dan logout dengan aman (menyimpan Bearer token). | `/api/register`, `/api/login`, `/api/logout`, `/api/user` |
| M2 | Daftar Pemesanan (Orders) | Klien dapat melihat daftar semua pesanan yang pernah dibuat beserta ringkasan statusnya. | `/api/orders` (GET) |
| M3 | Buat Pesanan Baru | Form untuk memasukkan detail pesanan: tipe aplikasi, platform, budget, deadline, fitur, dll. | `/api/orders` (POST) |
| M4 | Detail & Tracking Pesanan | Melihat detail pesanan spesifik, riwayat perubahan status (pending → in_progress → done), dan estimasi harga dari admin. | `/api/orders/{order_code}` |
| M5 | Pembayaran | Mengunggah bukti transfer untuk pesanan yang disetujui, melihat status pembayaran. | `/api/payments/{payment}` (GET & POST proof) |
| M6 | Obrolan (Chat) | Klien dapat mengirim dan menerima pesan terkait suatu pesanan spesifik kepada admin. | `/api/orders/{order_code}/messages` (GET & POST) |
| M7 | Notifikasi | Melihat daftar notifikasi dari sistem terkait perubahan pesanan atau pesan baru. | `/api/notifications` (GET & POST) |

---

## 5. Struktur Layar (Screen Flow)

1. **Splash Screen:** Memuat inisialisasi aplikasi dan mengecek status login.
2. **Auth Flow:**
   - Login Screen
   - Register Screen
3. **Main Dashboard (Bottom Navigation):**
   - **Home:** Ringkasan pesanan aktif, menu cepat buat pesanan.
   - **Orders:** Daftar semua pesanan (history & active).
   - **Notifications:** Pusat pemberitahuan.
   - **Profile:** Informasi user & tombol logout.
4. **Order Flow:**
   - **Create Order Form:** Input multi-step untuk judul, spesifikasi, budget, upload file.
   - **Order Detail:** Tabbed view untuk (Info Utama, Status/Timeline, Chat, Payment).
5. **Chat Screen:** Tampilan antarmuka obrolan real-time (atau polling/refresh) per pesanan.

---

## 6. Non-Functional Requirements

- **Keamanan:** Penyimpanan token Sanctum menggunakan penyimpanan yang aman (Secure Storage).
- **Performa:** Respons UI yang mulus (60fps), penanganan state loading/error pada setiap pemanggilan API.
- **Desain UI/UX:** Menggunakan desain modern yang responsif untuk berbagai ukuran layar.
- **Offline Handling:** Menampilkan pesan error yang ramah jika tidak ada koneksi internet saat memanggil API.

---

## 7. Fase Pengembangan (Roadmap)

| Fase | Modul | Status |
|---|---|---|
| Fase 1 | Setup Proyek, Arsitektur, & Tema Dasar | ⏳ Belum dimulai |
| Fase 2 | Modul Autentikasi (Login, Register, Profil) | ⏳ Belum dimulai |
| Fase 3 | Modul Dashboard & Daftar Order | ⏳ Belum dimulai |
| Fase 4 | Modul Form Pembuatan Order & Upload | ⏳ Belum dimulai |
| Fase 5 | Modul Detail Order & Pembayaran | ⏳ Belum dimulai |
| Fase 6 | Modul Pesan (Chat) & Notifikasi | ⏳ Belum dimulai |
