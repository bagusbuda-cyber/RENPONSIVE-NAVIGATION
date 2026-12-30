// 2415051064 - Made Bagus Buda Ariawan
import 'dart:async';
import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

class ErrorHandler {
  static String format(Object error) {
    // Kasus B: Tidak ada koneksi internet / DNS gagal
    if (error is SocketException) {
      return 'Tidak ada koneksi internet. Periksa jaringan Anda lalu tekan Coba Lagi.';
    }

    if (error is TimeoutException) {
      return 'Koneksi ke server melebihi batas waktu (timeout). Silakan coba lagi.';
    }

    // Kasus C: Kesalahan parsing / tipe data JSON mapping
    if (error is TypeError || error is FormatException) {
      return 'Terjadi kesalahan pembacaan format data (JSON Mapping Error). Periksa kecocokan key & tipe data.';
    }

    // Kasus D & E: Error spesifik dari PostgreSQL / Supabase
    if (error is PostgrestException) {
      switch (error.code) {
        case '42501':
          return 'Akses ditolak oleh RLS / Permission Supabase (42501). Periksa policy atau hak akses tabel.';
        case '23505':
          return 'Data duplikat: kode course sudah terdaftar (Unique Constraint 23505).';
        case '23514':
          return 'Data tidak valid dan melanggar aturan database (Check Constraint 23514).';
        case '42P01':
        case 'PGRST205':
          return 'Endpoint atau tabel database tidak ditemukan (HTTP 404 / ${error.code}).';
        default:
          return 'Kesalahan database (${error.code ?? 'unknown'}): ${error.message}';
      }
    }

    final raw = error.toString().replaceFirst('Exception: ', '');
    final lower = raw.toLowerCase();

    // Deteksi tambahan untuk client HTTP / offline di lapisan service
    if (lower.contains('socketexception') ||
        lower.contains('failed host lookup') ||
        lower.contains('clientexception')) {
      return 'Koneksi jaringan terputus. Pastikan internet aktif lalu coba lagi.';
    }

    // Kasus A: HTTP 404 endpoint salah
    if (lower.contains('404')) {
      return 'Resource atau endpoint tidak ditemukan (HTTP 404). Periksa URL/nama tabel.';
    }

    return raw;
  }
}