# Time Tracking App

Aplikasi pelacakan waktu berbasis Flutter untuk mencatat, mengelompokkan, dan mengelola waktu yang dihabiskan pada berbagai proyek dan tugas. Data disimpan secara lokal sehingga tetap tersimpan meskipun aplikasi ditutup dan dibuka kembali.

## Fitur Utama

- **Daftar Entri Waktu (`All Entries`)**: Melihat seluruh catatan waktu lengkap dengan proyek, tugas, durasi (jam), tanggal, dan catatan.
- **Pengelompokan Proyek (`Grouped by Projects`)**: Melihat ringkasan dan total jam per proyek.
- **Tambah & Hapus Entri (`AddTimeEntryScreen`)**: Mencatat entri waktu baru menggunakan form validasi dan menghapus entri yang tidak diperlukan.
- **Kelola Proyek & Tugas**: Mengakses menu **Projects** (`ProjectManagementScreen`) dan **Tasks** (`TaskManagementScreen`) melalui Drawer untuk menambah atau menghapus proyek dan tugas.
- **Penyimpanan Lokal Fleksibel**: Mendukung **SQFLite** (`sqflite`) dan **LocalStorage** (`localstorage`) yang dapat diganti melalui file `.env`.

## Dependensi Utama

- `provider` — State management (`TimeEntryProvider` dengan `ChangeNotifier`).
- `intl` — Pemformatan tanggal pada tampilan daftar dan form input.
- `collection` — Utilitas `groupBy` dan `firstWhereOrNull` untuk pengelompokan entri berdasarkan proyek.
- `sqflite` & `path` — Penyimpanan database SQLite lokal (`time_tracker.db`) untuk Android/iOS/macOS.
- `localstorage` — Penyimpanan berbasis JSON key-value (cocok untuk Web/Chrome maupun fallback).
- `flutter_dotenv` — Memuat konfigurasi dari file `.env`.

## Konfigurasi (`.env`)

Pastikan file `.env` berada di root folder proyek (`timer_app/.env`) dan sudah terdaftar di `pubspec.yaml` pada bagian `assets`:

```yaml
flutter:
  assets:
    - .env
```

Atur mode penyimpanan pada file `.env`:

```env
# Pilihan: sqflite | localstorage
STORAGE_TYPE=sqflite
```

- **`STORAGE_TYPE=sqflite`**: Menggunakan database SQLite lokal (`SqfliteStorageService`) saat dijalankan di Android/iOS/macOS.
- **`STORAGE_TYPE=localstorage`**: Menggunakan `LocalStorageService` dengan key `projects`, `tasks`, dan `timeEntries`.
- **Catatan Web**: Saat dijalankan di browser (`kIsWeb`), aplikasi melalui `lib/services/storage_factory.dart` otomatis menggunakan `LocalStorageService` agar tetap berjalan tanpa error.

## Cara Menjalankan Aplikasi

1. **Masuk ke direktori proyek dan unduh dependensi:**
   ```bash
   flutter pub get
   ```

2. **Jalankan di Android (Emulator / Perangkat Fisik):**
   Pastikan `.env` berisi `STORAGE_TYPE=sqflite`, lalu jalankan:
   ```bash
   flutter run
   ```

3. **Jalankan di Web (Chrome):**
   ```bash
   flutter run -d chrome
   ```

4. **Verifikasi kode dan unit/widget test:**
   ```bash
   flutter analyze
   flutter test
   ```

## Cara Melihat Data Penyimpanan Lokal

### 1. SQFLite (Android Studio)
- **Database Inspector**: Jalankan aplikasi di emulator/HP, lalu buka menu **View → Tool Windows → App Inspection → Database Inspector** dan pilih proses `com.example.timer_app` untuk melihat database `time_tracker.db` (`projects`, `tasks`, `time_entries`).
- **Device Explorer**: Ambil file database dari path `data/data/com.example.timer_app/databases/time_tracker.db`, lalu buka menggunakan aplikasi seperti **DB Browser for SQLite**.

### 2. LocalStorage (Chrome / Web)
- Buka aplikasi di Chrome, tekan **`F12`** (Inspect), masuk ke tab **Application → Local Storage → `http://localhost:<port>`**.
- Data tersimpan pada key `projects`, `tasks`, dan `timeEntries`.

## Struktur Proyek (`lib/`)

```text
lib/
├── main.dart
├── models/
│   ├── project.dart
│   ├── task.dart
│   └── time_entry.dart
├── providers/
│   └── time_entry_provider.dart
├── screens/
│   ├── add_time_entry_screen.dart
│   ├── home_screen.dart
│   └── project_task_management_screen.dart
└── services/
    ├── local_storage_service.dart
    ├── sqflite_storage_service.dart
    ├── storage_factory.dart
    └── storage_service.dart
```
