# Lastri App - Project Context & AI Agent Handoff (`point.md`)

## 1. Gambaran Proyek
- **Nama Aplikasi:** Lastri (`lastri_app`)
- **Tujuan:** Aplikasi mobile pemantauan perawatan aset dan pelaporan operasional untuk Pondok Teknologi.
- **Target Backend:** Supabase (Auth, PostgreSQL + RLS, Storage bucket `bukti-laporan`) serta fitur Export PDF untuk laporan bulanan ke atasan.
- **Peran Pengguna (Role-Based Access):**
  - **Super Admin (4 tab):** `Pantau`, `Laporan`, `Rekap`, `Kelola` (memantau unit, memverifikasi laporan masuk, menyusun rekap PDF bulanan, mengelola kategori fleksibel & akun pelapor).
  - **Pelapor / Santri (3 tab):** `Status`, `Lapor`, `Riwayat` (melihat jadwal servis unit, mengirim laporan lapangan + foto bukti, dan melihat riwayat laporannya sendiri).

## 2. Environment & Tech Stack
- **Flutter SDK:** `3.50.1` (channel `stable`)
- **Dart SDK:** `3.14.0`
- **Dependencies Aktif (`pubspec.yaml`):**
  - `material_ui: ^1.1.0`
  - `google_fonts: ^9.0.0`
  - `intl: ^0.20.3`
  - `pdf: ^3.13.1`
  - `printing: ^5.15.1`
- **Catatan Penting SDK:** Pada Flutter 3.50+, `package:flutter/material.dart` berstatus *deprecated*. **Selalu gunakan `import 'package:material_ui/material_ui.dart';`** di file UI dan tema (kecuali file murni `Color` yang cukup pakai `import 'dart:ui';`).

## 3. Aturan Wajib (Strict Clean Code & Arsitektur)
AI agent wajib mematuhi seluruh aturan berikut saat menambah atau mengubah kode:
1. **Folder by Feature:** Setiap fitur terisolasi di `lib/features/<fitur>/{data,domain,presentation/{pages,widgets}}`. Komponen bersama berada di `lib/core/`.
2. **Package Import:** Selalu gunakan `import 'package:lastri_app/...';` (hindari import relatif panjang seperti `../../../`).
3. **Zero Hardcode Warna:** Hanya `app_colors.dart` dan `app_theme.dart` yang boleh menulis `Color(0x...)` atau `Colors.*`. Semua widget wajib mengambil warna lewat `context.colorScheme` dan `context.appColors` (`AppSemanticColors` via `ThemeExtension`).
4. **Zero Magic Numbers:** Seluruh spacing, radius, dan ukuran minimum tombol wajib memakai `AppDimensions` (`lib/core/theme/app_dimensions.dart`).
5. **Zero Hardcode Teks UI:** Label, hint, dan pesan validasi ditaruh di `AppStrings`; konstanta aplikasi, role, dan nama tabel Supabase di `AppConstants`.
6. **Komponen Modular Kecil:** Pecah setiap bagian UI fitur ke widget terpisah di `presentation/widgets/` (target 50-110 baris per file). File di `presentation/pages/` hanya menyusun komponen.
7. **Dependency Inversion (DIP):** Layer UI hanya bergantung pada `abstract class` repository (`AuthRepository`, `MonitoringRepository`, `ReportRepository`, dst.) yang disuntikkan dari `lib/main.dart`, agar migrasi ke Supabase nanti tidak mengubah kode UI.
8. **Data-Driven & Tanpa Data Fiktif:** Jumlah unit/metrik harus dihitung otomatis dari data repository. Jangan membuat nama santri atau nominal biaya fiktif.
9. **Sintaks Dart 3.14:** Gunakan *null-aware elements* di dalam list widget (contoh: `?trailingWidget`, bukan `if (trailingWidget != null) trailingWidget!`).
10. **Micro-Interactions & Motion:** Gunakan Flutter Implicit Animations (`AnimatedContainer`, `AnimatedSwitcher`, `AnimatedSize`, `TweenAnimationBuilder`) pada transisi pilihan kategori, form dinamis, upload foto, dan kartu daftar agar antarmuka terasa responsif dan tidak statis.

## 4. Sistem Desain (Design System)
- **Arah Visual:** Clean, utilitarian, card-based (`ENERGY 3 / RHYTHM 3 / MOTION 2`).
- **Font:** `Poppins` (via `google_fonts`).
- **Palet Inti:** Latar `#F4F6FA`, Kartu Putih `#FFFFFF` (radius `22`), Aksen Utama Biru Kobalt `#2563EB`, Permukaan Gelap/Nav Dock Obsidian `#111318`, Status Semantik (Emerald, Amber, Danger) dengan kontras teks memenuhi WCAG AA.
- **Aksesibilitas:** Area ketuk minimal `48px` (`AppDimensions.minTapTarget`), `Semantics` dan `tooltip` pada tombol ikon, serta penanganan eksplisit state Loading/Empty/Error via `AppStateView`.

## 5. Data Domain Awal (Papan Monitoring Pondok)
Data awal di `LocalMonitoringRepository` terdiri dari 7 unit kendaraan:
- **Mobil Carry:** Belum diatur (`Belum Tercatat`)
- **Mobil Panther:** Basis KM | Terakhir: `26 Okt` (KM `334021`) | Berikutnya: KM `339021` | Catatan: `336342 : +oli 1L` (`Pantauan`)
- **Motor Revo, Motor Supra, Motor Mx, Motor Supra Fit:** Basis tanggal | Terakhir: `17 Nov` | Berikutnya: `16 Jan` (`Terjadwal`)
- **Motor Beat:** Belum diatur (`Belum Tercatat`)

## 6. Progres Saat Ini

### `lib/core/`
- `constants/app_constants.dart` (enum `UserRole`, `AppConstants`, nama tabel/bucket Supabase)
- `constants/app_strings.dart` (teks UI & validasi terpusat)
- `theme/app_colors.dart`, `app_dimensions.dart`, `app_theme_extension.dart`, `app_theme.dart`
- `widgets/`: `soft_icon_box.dart`, `status_pill.dart`, `hero_watermark_card.dart`, `metric_tile_card.dart`, `dark_action_card.dart`, `lastri_app_bar.dart`, `floating_nav_dock.dart`, `app_state_view.dart`
- `navigation/role_shell_page.dart` (kerangka 4 tab Admin / 3 tab Pelapor + `FutureBuilder` dari `MonitoringRepository`)

### `lib/features/auth/`
- `domain/user_entity.dart`, `domain/auth_repository.dart`
- `data/local_auth_repository.dart`
- `presentation/widgets/login_welcome_header.dart`, `login_form_card.dart`
- `presentation/pages/login_page.dart`

### `lib/features/monitoring/` (Selesai)
- `domain/asset_unit_entity.dart`, `domain/monitoring_repository.dart`
- `data/local_monitoring_repository.dart`
- `presentation/widgets/asset_alert_banner.dart`, `asset_filter_chips.dart`, `asset_unit_tile.dart`
- `presentation/pages/monitoring_page.dart`, `asset_detail_page.dart` (terhubung ke tab indeks `0` di `RoleShellPage`)

### `lib/features/reports/` (Selesai)
- `domain/report_category_entity.dart`, `domain/report_entity.dart`, `domain/report_repository.dart`
- `data/local_report_repository.dart` (4 kategori awal: Servis & Ganti Oli, BBM Operasional, Fasilitas Pondok, Inventaris Umum)
- `presentation/widgets/`: `category_chip_row.dart`, `unit_selector_grid.dart`, `photo_upload_box.dart`, `report_item_card.dart`
- `presentation/pages/`: `create_report_page.dart`, `report_list_page.dart` (terhubung ke tab `Laporan` Admin, serta `Lapor` & `Riwayat` Pelapor di `RoleShellPage`)

### `lib/features/recap/` (Selesai)
- `data/`: `recap_pdf_generator.dart` (generator PDF A4 dengan kop Pondok Teknologi, ringkasan periode, tabel kategori & daftar laporan)
- `domain/`: `category_recap_summary.dart`, `monthly_recap_entity.dart`
- `presentation/widgets/`: `recap_period_selector.dart`, `recap_summary_hero.dart`, `category_breakdown_tile.dart`
- `presentation/pages/`: `recap_page.dart` (terhubung ke tab indeks `2` `Rekap` Super Admin di `RoleShellPage`, lengkap dengan pratinjau, Export & Bagikan PDF via `Printing.sharePdf`, serta salin ringkasan)

### `lib/features/management/` (Selesai)
- `presentation/widgets/`: `sticky_note_card.dart`, `category_management_tile.dart`, `add_category_sheet.dart`, `reporter_account_tile.dart`, `add_reporter_sheet.dart`
- `presentation/pages/`: `management_page.dart` (terhubung ke tab indeks `3` `Kelola` Super Admin di `RoleShellPage`)

### Entry & Test
- `lib/main.dart`, `test/widget_test.dart` (terintegrasi DI `AuthRepository`, `MonitoringRepository`, `ReportRepository`)

## 7. Langkah Selanjutnya (Roadmap Pengerjaan)

### Prioritas 1 (Kerjakan Sekarang): Integrasi Supabase
- Skema tabel SQL + Row Level Security (RLS) sesuai `AppConstants`.
- Implementasi `SupabaseAuthRepository`, `SupabaseMonitoringRepository`, `SupabaseReportRepository`, dan `SupabaseManagementRepository`, lalu tukar injeksi di `lib/main.dart`.
- Upload foto bukti ke bucket `bukti-laporan`.