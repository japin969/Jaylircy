# CHANGELOG — Jaylircy

## [1.0.0+1] — 2025-12-21
### Added
- Inisialisasi project Jaylircy (Fase 0)
- Flutter 3.24.x, Dart SDK >=3.5.0 <4.0.0
- Package / applicationId: com.jaylircy.app, minSdk 24 (Android 7), targetSdk 34
- pubspec.yaml dengan dependencies terpin (flutter_riverpod, dio, cached_network_image, path_provider, cupertino_icons)
- lib/main.dart: runApp(ProviderScope(child: JaylircyApp()))
- lib/app.dart: MaterialApp + MainScaffold (BottomNavigationBar 4 tab + IndexedStack)
- lib/core/theme/app_theme.dart: tema gelap, seed ungu 0xFF7C3AED, background 0xFF0D0D12, surface 0xFF1A1A24, Material 3
- lib/core/constants/app_constants.dart: APP_NAME, APP_VERSION
- Placeholder layar: Home, Search, Library, Profile
- Stub: mini_player, full_player, audio_channel, performance_config
- Android: build.gradle (release signing, minifyEnabled, shrinkResources), proguard-rules.pro, AndroidManifest.xml, network_security_config.xml, MainActivity.kt
- key.properties.example (template, tidak di-commit ke repo)
- GitHub Actions: ci.yml (push dev / PR main), build.yml (push main + workflow_dispatch, APK release + debug-info, GitHub Release)
- Test: test/widget_test.dart, test/fixtures/.gitkeep
- Konteks repo: KILO.md, ROADMAP.md, STATUS.md, TEST_REPORT.md, CHANGELOG.md, README.md, .gitignore

### Catatan Verifikasi Fase 0
- `flutter analyze` dan `flutter test` lulus via CI (`ci.yml` success).
- Build APK + GitHub Release via `build.yml` **tidak dapat diverifikasi** (workflow menghasilkan 0 job, tidak ada job yang dijadwalkan). APK belum terbentuk.
