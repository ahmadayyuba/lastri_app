enum UserRole {
  superAdmin,
  pelapor;

  String get label => switch (this) {
        UserRole.superAdmin => 'Super Admin',
        UserRole.pelapor => 'Pelapor',
      };

  String get dbValue => switch (this) {
        UserRole.superAdmin => 'super_admin',
        UserRole.pelapor => 'pelapor',
      };
}

class AppConstants {
  AppConstants._();

  static const String appName = 'Lastri';
  static const String appSubtitle = 'Sistem Laporan Pondok Teknologi';

  // Nama tabel & bucket Supabase (disiapkan sejak awal)
  static const String tableProfiles = 'profiles';
  static const String tableCategories = 'report_categories';
  static const String tableAssets = 'asset_units';
  static const String tableReports = 'reports';
  static const String bucketReportPhotos = 'bukti-laporan';
}