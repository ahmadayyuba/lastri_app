class AppStrings {
  AppStrings._();

  // Login
  static const String welcomeTitle = 'Selamat datang di Lastri';
  static const String welcomeSubtitle =
      'Pantau perawatan aset dan kirim laporan operasional Pondok Teknologi.';
  static const String readyToReportBadge = 'Siap melapor?';
  static const String emailLabel = 'Email akun';
  static const String emailHint = 'email@pondok.id';
  static const String passwordLabel = 'Kata sandi';
  static const String passwordHint = 'Masukkan kata sandi';
  static const String loginButton = 'Masuk';
  static const String roleAutoHint = 'Tampilan otomatis menyesuaikan peran akun';

  // Validasi Form
  static const String emailRequiredError = 'Masukkan email akun terlebih dahulu';
  static const String emailInvalidError = 'Format email belum sesuai';
  static const String passwordRequiredError = 'Kata sandi wajib diisi';

  // State Umum
  static const String loadingDefault = 'Memuat data operasional pondok...';
  static const String retryLabel = 'Coba Lagi';
  static const String logoutTooltip = 'Keluar akun';

  // Monitoring Aset
  static const String monitoringEyebrowAdmin = 'Monitoring Aset';
  static const String monitoringEyebrowPelapor = 'Jadwal Servis Terdekat';
  static const String monitoringSubtitlePelapor =
      'Pantau jadwal perawatan sebelum menggunakan kendaraan pondok.';
  static const String unrecordedMetricLabel = 'Belum tercatat';
  static const String scheduledMetricLabel = 'Unit terjadwal';
  static const String monthlyReportCardTitle = 'Laporan Bulanan Atasan';
  static const String monthlyReportCardSubtitle =
      'Susun rekap kategori & export PDF';
  static const String openRecapAction = 'Buka Rekap Bulanan';
  static const String sendReportAction = 'Kirim Laporan Baru';
  static const String alertBannerTitle = 'Perlu Pantauan Khusus';
  static const String emptyFilterTitle = 'Tidak Ada Unit di Kategori Ini';
  static const String emptyFilterMessage =
      'Pilih kategori lain untuk melihat seluruh daftar aset pondok.';
  static const String assetDetailTitle = 'Detail Unit Aset';

  // Fitur Laporan
  static const String reportFormTitle = 'Kirim Laporan Baru';
  static const String reportFormSubtitle =
      'Catat aktivitas perawatan, pengeluaran, atau temuan lapangan.';
  static const String selectCategoryLabel = 'Kategori Laporan';
  static const String selectAssetLabel = 'Pilih Unit Terkait';
  static const String reportTitleLabel = 'Judul / Ringkasan Kegiatan';
  static const String reportTitleHint = 'Contoh: Ganti oli mesin & cek rem';
  static const String reportCostLabel = 'Nominal Biaya (Opsional)';
  static const String reportCostHint = '0';
  static const String reportNoteLabel = 'Keterangan Tambahan';
  static const String reportNoteHint = 'Tulis detail kondisi atau nomor nota...';
  static const String photoProofLabel = 'Foto Bukti / Nota';
  static const String submitReportButton = 'Kirim Laporan';
  static const String reportSubmittedSuccess = 'Laporan berhasil dikirim';
  static const String incomingReportsTitle = 'Laporan Masuk';
  static const String myReportHistoryTitle = 'Riwayat Laporan Saya';
  static const String reportTitleRequiredError =
      'Ringkasan kegiatan wajib diisi';
  static const String photoReadyTitle = 'Lampiran Siap Dikirim';
  static const String photoUploadTitle = 'Unggah Foto Bukti';
  static const String photoUploadHint =
      'Foto nota servis, struk BBM, atau kondisi aset';
  static const String photoClearTooltip = 'Hapus lampiran';
  static const String verifyReportButton = 'Verifikasi Laporan';
  static const String reportVerifiedSuccess = 'Laporan berhasil diverifikasi';
  static const String emptyIncomingReportsTitle = 'Belum Ada Laporan Masuk';
  static const String emptyIncomingReportsMessage =
      'Laporan yang dikirim santri dari lapangan akan tampil otomatis di sini.';
  static const String viewMonitoringAction = 'Lihat Pantauan Unit';
  static const String emptyMyReportsTitle = 'Belum Ada Riwayat Laporan';
  static const String emptyMyReportsMessage =
      'Laporan yang kamu kirim akan tersimpan di halaman ini.';
  static const String createFirstReportAction = 'Kirim Laporan';
  static const String reportsLoadError =
      'Gagal memuat daftar laporan dari penyimpanan.';

  // Fitur Rekap Bulanan
  static const String recapPageTitle = 'Rekap Bulanan';
  static const String recapPageSubtitle =
      'Ringkasan laporan & pengeluaran operasional per periode.';
  static const String recapPeriodPreviousTooltip = 'Bulan sebelumnya';
  static const String recapPeriodNextTooltip = 'Bulan berikutnya';
  static const String recapTotalCostEyebrow = 'Total Pengeluaran';
  static const String recapVerifiedCountLabel = 'Laporan terverifikasi';
  static const String recapTotalReportsLabel = 'Total laporan';
  static const String recapPreviewActionTitle = 'Pratinjau & Bagikan Rekap';
  static const String recapPreviewActionSubtitle =
      'Siapkan ringkasan laporan bulanan untuk atasan';
  static const String recapPreviewTooltip = 'Buka pratinjau rekap';
  static const String recapCategorySectionTitle = 'Rincian per Kategori';
  static const String recapReportCountSuffix = 'laporan';
  static const String recapEmptyTitle = 'Belum Ada Data Rekap';
  static const String recapEmptyMessage =
      'Belum ada laporan operasional pada periode bulan ini.';
  static const String recapEmptyAction = 'Lihat Laporan Masuk';
  static const String recapPreviewSheetTitle = 'Pratinjau Laporan Atasan';
  static const String recapCopySummaryButton = 'Salin Ringkasan';
  static const String recapExportPdfButton = 'Export & Bagikan PDF';
  static const String recapExportPdfError =
      'Gagal membuat dokumen PDF rekap bulanan.';
  static const String recapPdfHeaderTitle =
      'LAPORAN REKAP OPERASIONAL & PERAWATAN ASET';
  static const String recapPdfInstitutionName = 'Pondok Teknologi';
  static const String recapPdfDetailSectionTitle = 'Daftar Rincian Laporan';
  static const String recapCopiedSuccess =
      'Ringkasan rekap disalin ke clipboard';
  static const String recapCloseButton = 'Tutup';

  // Fitur Kelola Sistem
  static const String managementPageTitle = 'Kelola Sistem';
  static const String managementPageSubtitle =
      'Atur kategori laporan fleksibel, akun pelapor, dan catatan papan.';
  static const String stickyNoteTitle = 'Catatan Papan Monitoring';
  static const String stickyNoteContent =
      'Pantau rutin servis berkala unit kendaraan pondok dan pastikan setiap nota terlampir.';
  static const String categoryManagementSectionTitle =
      'Kelola Kategori Laporan';
  static const String addCategoryButton = 'Tambah Kategori';
  static const String requiresUnitBadge = 'Wajib pilih unit';
  static const String generalCategoryBadge = 'Umum / Tanpa unit';
  static const String categoryActiveLabel = 'Aktif';
  static const String categoryInactiveLabel = 'Nonaktif';
  static const String categoryAddedSuccess = 'Kategori baru berhasil ditambahkan';
  static const String categoryStatusUpdatedSuccess =
      'Status kategori diperbarui';
  static const String addCategorySheetTitle = 'Tambah Kategori Baru';
  static const String categoryNameLabel = 'Nama Kategori';
  static const String categoryNameHint = 'Contoh: Perawatan AC & Listrik';
  static const String categoryNameRequiredError = 'Nama kategori wajib diisi';
  static const String requiresAssetUnitTitle = 'Wajib Pilih Unit Aset';
  static const String requiresAssetUnitSubtitle =
      'Pelapor harus memilih kendaraan/unit saat melapor';
  static const String saveCategoryButton = 'Simpan Kategori';
  static const String reporterSectionTitle = 'Daftar Akun Pelapor';
  static const String addReporterButton = 'Tambah Pelapor';
  static const String emptyReportersTitle = 'Belum Ada Akun Pelapor';
  static const String emptyReportersMessage =
      'Tambahkan akun pelapor agar dapat mengirim laporan lapangan.';
  static const String addReporterSheetTitle = 'Tambah Akun Pelapor';
  static const String reporterNameLabel = 'Nama Lengkap';
  static const String reporterNameHint = 'Masukkan nama pelapor';
  static const String reporterNameRequiredError = 'Nama pelapor wajib diisi';
  static const String saveReporterButton = 'Simpan Pelapor';
  static const String reporterAddedSuccess = 'Akun pelapor berhasil ditambahkan';
  static const String managementLoadError = 'Gagal memuat data kelola sistem.';
}