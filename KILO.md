# KILO — Instruksi Loop Developer (Jaylircy)

## Tujuan File Ini
Petunjuk untuk diri sendiri (agent Kilo) dalam melakukan loop pengembangan Fase 0 dan seterusnya.

## Alur Kerja Loop
1. Baca kondisi repo saat ini.
2. Buat/ubah file sesuai rencana fase yang sedang dikerjakan.
3. Commit dengan pesan yang deskriptif.
4. Push ke branch target (`main` untuk build, `dev` untuk CI).
5. Tunggu GitHub Actions selesai (maksimal 15 menit). Baca log run terbaru.
6. Jika gagal: baca error → patch → push ulang. Maksimal 3x loop. Jika masih gagal, tulis error di `STATUS.md` dan lapor ke user.
7. Jika sukses: update `STATUS.md`, `CHANGELOG.md`, lapor ke user, tunggu laporan user sebelum lanjut fase berikutnya.

## Cara Baca File Konteks
- `STATUS.md` — status fase terkini, build terakhir, link artifact APK, fase berikutnya.
- `TEST_REPORT.md` — laporan test dari user (kosong hingga user mengisi).
- `CHANGELOG.md` — catatan rilis per versi.
- `ROADMAP.md` — daftar 13 fase (Fase 0–Fase 13) dengan kriteria verifikasi.

## Aturan WAJIB
- Satu fase per iterasi. Fase ini = Fase 0 saja. Jangan lanjut ke Fase 1.
- Jangan commit file rahasia (`key.properties`, `keystore.jks`, `*.keystore`). Masukkan ke `.gitignore`.
- Pin versi dependencies (tanpa `^` atau `latest`) untuk package kritis.
- Setiap push = naikkan build number di `pubspec.yaml` (`1.0.0+1` → `1.0.0+2` → dst).
- Tidak ada build lokal. Semua verifikasi lewat GitHub Actions.

## Fase Sekarang
Fase 0 — Setup Project dari Nol (in progress)
