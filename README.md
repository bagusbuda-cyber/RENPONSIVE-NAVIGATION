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

## Dokumentasi REST Endpoint (Pertemuan 7 - Tahap 1)
- **Mahasiswa:** 2415051064 - Made Bagus Buda Ariawan
- **Base URL:** `https://jsonplaceholder.typicode.com`
- **Endpoint GET:** `https://jsonplaceholder.typicode.com/posts`
- **HTTP Method:** `GET`
- **Status Code:** `200 OK`
- **Resource:** `posts` (API latihan dummy; operasi write seperti POST/PUT/DELETE bersifat simulasi dan tidak persisten)

### Struktur Field JSON yang Ditemukan
1. `id` (`int`) — Identifier unik resource
2. `userId` (`int`) — Identifier pemilik/pembuat data
3. `title` (`String`) — Judul item
4. `body` (`String`) — Isi/deskripsi item

*(Catatan: Untuk kebutuhan model `Course`, nantinya field JSON akan dipetakan ke model Dart `Course` dengan field `id`, `code`, `title`, `credits`, dan `status`.)*

## Skema Database Supabase (Pertemuan 7 - Tahap 11)
- **Mahasiswa:** 2415051064 - Made Bagus Buda Ariawan
- **Project Supabase:** `course-data-manager`
- **Tabel:** `public.courses`
- **Kolom:** `id` (`bigint`, PK identity), `code` (`text`), `title` (`text`), `credits` (`integer > 0`), `status` (`planned` | `active` | `done`), `created_at` (`timestamptz`)
- **Keamanan (RLS):** Row Level Security diaktifkan dengan policy latihan `Allow anon CRUD for lab practice` (untuk tahap latihan CRUD tanpa autentikasi; pada aplikasi produksi policy wajib dibatasi berdasarkan `auth.uid()`).
- **File Skrip:** `supabase/courses_schema.sql`

## Ringkasan Final Aplikasi — Course Data Manager
- **Mahasiswa:** Made Bagus Buda Ariawan (`2415051064`)
- **Arsitektur:** Repository Pattern (`CourseDataSource` -> `CourseApiService` / `CourseSupabaseService` -> `CourseRepository` -> `CourseProvider` -> UI Screens)
- **Fitur Utama:**
  - Navigasi responsif (`Home`, `Courses`, `Favorites`, `Profile`)
  - Penanganan state eksplisit: *loading*, *success*, *empty*, dan *error* (`ErrorView` + *Retry*)
  - CRUD penuh (`SELECT`, `INSERT`, `UPDATE`, `DELETE`) terhubung ke database PostgreSQL Supabase (`public.courses`) dengan RLS aktif
  - Validasi form, proteksi *double submit* (`_isSaving`), konfirmasi hapus (`AlertDialog`), `SnackBar`, pemeriksaan `context.mounted`, serta pembersihan otomatis *favorites* saat data dihapus
  - Unit test otomatis untuk state management & alur CRUD di `test/course_provider_test.dart`
- **Cara Menjalankan:**
  1. Jalankan `flutter pub get`
  2. Pastikan `supabaseUrl` & `supabaseAnonKey` (publishable key) terisi pada `lib/core/supabase_config.dart`
  3. Jalankan skema & policy pada `supabase/courses_schema.sql` di Supabase SQL Editor
  4. Jalankan `flutter test` dan `flutter run`
  