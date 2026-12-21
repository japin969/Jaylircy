# Changelog

## [1.0.0+2] — 2026-12-21
### Added
- Dokumentasi status build: CI sukses (analyze + test lulus), build APK diblokir (build.yml 0 job, masalah sisi GitHub Actions/repo)

## [1.0.0+1] — 2026-12-21
### Added
- Initial project setup (Fase 0)
- Flutter 3.24.x, Dart SDK >=3.5.0 <4.0.0
- Package / applicationId: com.jaylircy.app, minSdk 24 (Android 7), targetSdk 34
- pubspec.yaml dengan dependencies terpin (flutter_riverpod 2.6.1, dio 5.11.1, cached_network_image 3.4.1, path_provider 2.1.5, cupertino_icons 1.0.8)
- lib/main.dart: runApp(ProviderScope(child: JaylircyApp()))
- lib/app.dart: MaterialApp + MainScaffold (BottomNavigationBar 4 tab + IndexedStack)
- lib/core/theme/app_theme.dart: tema gelap, seed ungu 0xFF7C3AED, background 0xFF0D0D12, surface 0xFF1A1A24, Material 3
- lib/core/constants/app_constants.dart: APP_NAME, APP_VERSION
- Placeholder layar: Home, Search, Library, Profile
- Stub: mini_player, full_player, audio_channel, performance_config
- Android: build.gradle (release signing, minifyEnabled, shrinkResources), proguard-rules.pro, AndroidManifest.xml, network_security_config.xml, MainActivity.kt
- key.properties.example (template, tidak di-commit ke repo)
- GitHub Actions: ci.yml (push main + PR main), build.yml (push main + workflow_dispatch, APK release + debug-info, GitHub Release)
- Test: test/widget_test.dart, test/fixtures/.gitkeep
- Konteks repo: KILO.md, ROADMAP.md, STATUS.md, TEST_REPORT.md, CHANGELOG.md, README.md, .gitignore

### Catatan Verifikasi Fase 0
- `flutter analyze` dan `flutter test` harus lulus via CI (`ci.yml`).
- Build APK + GitHub Release via `build.yml` harus sukses pada push ke `main`.
- APK harus terbentuk dan terupload ke GitHub Release.
- GitHub signing secrets belum di-set → build pakai debug signing fallback.
