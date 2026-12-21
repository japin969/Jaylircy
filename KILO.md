# KILO — Instruksi Loop Developer (Jaylircy)

## Tujuan File Ini
Petunjuk untuk diri sendiri (agent Kilo) dalam melakukan loop pengembangan Fase 0 dan seterusnya.

## Alur Kerja Loop
1. Baca STATUS.md → baca TEST_REPORT.md → baca CHANGELOG.md → kerjakan fase → update CHANGELOG.md → commit → push → tunggu Actions → baca hasil → update STATUS.md → lapor user → tunggu feedback → loop.

## Aturan Branch (KRITIS)
- Branch tunggal: main. Tidak ada dev, tidak ada feature/*.
- Setiap push ke main trigger build otomatis (build.yml → build APK → GitHub Release).
- Sebelum push: `git branch --show-current` harus output `main`.
- Kalau tidak di main: `git checkout main` dulu.
- Alur push: `git checkout main && git pull origin main && (edit) && git add . && git commit -m "feat: <deskripsi> (Fase X)" && git push origin main`.
- Kenapa: build.yml hanya trigger di main. Push ke branch lain = tidak ada build = tidak ada APK = tidak ada yang bisa dites.

## Aturan Kontak
Lapor ke user setelah build sukses, tunggu feedback sebelum lanjut ke fase berikutnya.

## Aturan Commit
Pesan jelas, format `feat:` / `fix:` / `chore:` + deskripsi + `(Fase X)`.

## Aturan WAJIB Lainnya
- Satu fase per iterasi. Fase ini = Fase 0 saja. Jangan lanjut ke Fase 1.
- Jangan commit file rahasia (`key.properties`, `keystore.jks`, `*.keystore`). Masukkan ke `.gitignore`.
- Pin versi dependencies (tanpa `^` atau `latest`) untuk package kritis.
- Setiap push = naikkan build number di `pubspec.yaml` (`1.0.0+1` → `1.0.0+2` → dst).
- Tidak ada build lokal. Semua verifikasi lewat GitHub Actions.

## Fase Sekarang
Fase 0 — Setup Project dari Nol (in progress)
