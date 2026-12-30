# Course Explorer v2 — State Management & Clean Architecture

- **Nama:** Made Bagus Buda Ariawan
- **NIM:** 2415051064
- **Mata Kuliah:** Pemrograman Mobile (Flutter)

## Ringkasan Proyek
Aplikasi **Course Explorer v2** dibangun untuk menerapkan pola manajemen state (`Provider` / `ChangeNotifier`) dan pemisahan tanggung jawab (*Clean Architecture*) pada Flutter.

## Arsitektur Folder (`lib/`)
- `core/` — Konstanta identitas mahasiswa (`studentId`, `studentName`).
- `models/` — Model data `Course` beserta parsing `fromJson()`.
- `services/` — `CourseService` untuk membaca data JSON dari `assets/data/student_data.json`.
- `repositories/` — `CourseRepository` sebagai lapisan abstraksi antara `Provider` dan `Service`.
- `providers/` — `CourseProvider` (`ChangeNotifier`) untuk mengelola *async state* (`loading`, `error`, `success`), filter status, statistik SKS/course, dan *shared favorites*.
- `screens/` — Halaman utama (`ResponsiveShell`, `HomePage`, `CoursesPage`, `FavoritesPage`, `CourseDetailPage`, `ProfilePage`).
- `widgets/` — Komponen UI yang dapat digunakan ulang (`CourseCard`, dll.).

## Fitur Utama
1. **Async State Management** — Menangani status *loading*, *error* (dengan tombol *Coba Lagi*), dan *success* dari JSON lokal.
2. **Shared Favorites Lintas Screen** — Status favorit sinkron secara *real-time* antara `HomePage`, `CoursesPage`, `CourseDetailPage`, `FavoritesPage`, dan *badge* navigasi.
3. **Dashboard Statistik & Filter** — Ringkasan total course, total SKS, jumlah aktif/selesai, pencarian, filter status (`Semua`, `Active`, `Done`), serta *pull-to-refresh*.
4. **Responsive Navigation** — `NavigationBar` untuk layar sempit dan `NavigationRail` untuk layar lebar (`>= 840px`).
5. **Unit Testing** — Pengujian `CourseProvider` menggunakan `FakeCourseService` di `test/course_provider_test.dart`.

## Cara Menjalankan
```bash
flutter pub get
flutter run