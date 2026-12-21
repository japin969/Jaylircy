# ROADMAP — Project Jaylircy

Total 13 fase (Fase 0 s.d. Fase 13).

## Fase 0 — Setup Project dari Nol
- Inisialisasi repo Flutter, pubspec.yaml, Android config, GitHub Actions (CI + build APK).
- Placeholder UI 4 tab (Home, Search, Library, Profile) + tema gelap (Material 3).
- Verifikasi: semua file Fase 0 ada, `flutter analyze` lulus, `flutter test` lulus, CI & build APK sukses, APK terupload ke GitHub Release, APK bisa di-install di Android 7 (API 24).

## Fase 1 — YTMusic Client + Parser
- HTTP client (Dio) ke music.youtube.com, parser hasil pencarian & detail lagu.
- Verifikasi: bisa fetch data dari endpoint dan parse tanpa error.

## Fase 2 — Model Data
- Model lagu, album, artis, playlist (json serialisasi).
- Verifikasi: model bisa encode/decode JSON.

## Fase 3 — Local Store (Hive/SharedPreferences)
- Penyimpanan lokal cache dan preferensi pengguna.
- Verifikasi: baca/tulis data lokal berhasil.

## Fase 4 — Repository Layer
- Abstraksi data (remote + local), implementasi repository.
- Verifikasi: repository mengembalikan data sesuai layer yang benar.

## Fase 5 — State Management (Riverpod)
- Provider untuk state pencarian, putaran lagu, dan favorit.
- Verifikasi: state update terpantau di UI.

## Fase 6 — Spotify Metadata
- Integrasi ambil metadata dari Spotify (open.spotify.com).
- Verifikasi: metadata Spotify berhasil diambil.

## Fase 7 — Pencarian & Library UI
- Halaman pencarian dan library yang fungsional.
- Verifikasi: UI menampilkan hasil pencarian dan library.

## Fase 8 — Native Audio (MethodChannel)
- Kotlin MethodChannel + audio player native, audio_channel.dart diimplementasi.
- Verifikasi: audio bisa diputar lewat native channel.

## Fase 9 — Player UI (Mini & Full)
- Mini player dan full player UI, gaya Cupertino-style.
- Verifikasi: player tampil dan responsif.

## Fase 10 — Favorit & Playlist
- Manajemen favorit dan playlist secara lokal.
- Verifikasi: tambah/hapus favorit dan playlist berhasil.

## Fase 11 — Local Store Lengkap
- local_store diimplementasi sepenuhnya.
- Verifikasi: penyimpanan lokal lengkap berjalan.

## Fase 12 — Optimisasi & Performa
- performance_config, obfuscasi, shrinkResources, ukuran APK dikecilkan.
- Verifikasi: APK ringan dan performa baik di device RAM 3 GB.

## Fase 13 — Release & Signing
- Setup signing secrets, final release APK yang ter-signed, siap Google Play Store.
- Verifikasi: APK ter-signed dengan benar, release di Play Store.
