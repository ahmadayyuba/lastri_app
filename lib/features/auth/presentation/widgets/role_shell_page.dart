import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_constants.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/widgets/app_state_view.dart';
import 'package:lastri_app/core/widgets/floating_nav_dock.dart';
import 'package:lastri_app/core/widgets/lastri_app_bar.dart';
import 'package:lastri_app/features/auth/domain/auth_repository.dart';
import 'package:lastri_app/features/auth/domain/user_entity.dart';

import 'package:lastri_app/features/auth/presentation/widgets/login_page.dart';
import 'package:lastri_app/features/monitoring/domain/asset_unit_entity.dart';
import 'package:lastri_app/features/monitoring/domain/monitoring_repository.dart';
import 'package:lastri_app/features/monitoring/presentation/pages/monitoring_page.dart';
import 'package:lastri_app/features/recap/presentation/pages/recap_page.dart';
import 'package:lastri_app/features/reports/domain/report_entity.dart';
import 'package:lastri_app/features/reports/domain/report_repository.dart';
import 'package:lastri_app/features/reports/presentation/pages/create_report_page.dart';
import 'package:lastri_app/features/reports/presentation/pages/report_list_page.dart';

class RoleShellPage extends StatefulWidget {
  final UserEntity currentUser;
  final AuthRepository authRepository;
  final MonitoringRepository monitoringRepository;
  final ReportRepository reportRepository;

  const RoleShellPage({
    super.key,
    required this.currentUser,
    required this.authRepository,
    required this.monitoringRepository,
    required this.reportRepository,
  });

  @override
  State<RoleShellPage> createState() => _RoleShellPageState();
}

class _RoleShellPageState extends State<RoleShellPage> {
  int _selectedIndex = 0;
  int _reportsRefreshTick = 0;
  late Future<List<AssetUnitEntity>> _assetsFuture;
  late Future<List<ReportEntity>> _reportsFuture;

  bool get _isAdmin => widget.currentUser.role == UserRole.superAdmin;

  @override
  void initState() {
    super.initState();
    _assetsFuture = widget.monitoringRepository.getAssetUnits();
    _reportsFuture = _loadReports();
  }

  Future<List<ReportEntity>> _loadReports() {
    return _isAdmin
        ? widget.reportRepository.getAllReports()
        : widget.reportRepository.getReportsByReporter(widget.currentUser.id);
  }

  void _reloadAssets() {
    setState(() {
      _assetsFuture = widget.monitoringRepository.getAssetUnits();
    });
  }

  void _reloadReports() {
    setState(() {
      _reportsRefreshTick++;
      _reportsFuture = _loadReports();
    });
  }

  Future<void> _verifyReport(String reportId) async {
    await widget.reportRepository.verifyReport(reportId);
    if (!mounted) return;
    _reloadReports();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(AppStrings.reportVerifiedSuccess)),
    );
  }

  List<NavDockItem> get _navItems => _isAdmin
      ? const [
          NavDockItem(
            label: 'Pantau',
            icon: Icons.home_outlined,
            activeIcon: Icons.home_rounded,
          ),
          NavDockItem(
            label: 'Laporan',
            icon: Icons.description_outlined,
            activeIcon: Icons.description_rounded,
          ),
          NavDockItem(
            label: 'Rekap',
            icon: Icons.bar_chart_outlined,
            activeIcon: Icons.bar_chart_rounded,
          ),
          NavDockItem(
            label: 'Kelola',
            icon: Icons.settings_outlined,
            activeIcon: Icons.settings_rounded,
          ),
        ]
      : const [
          NavDockItem(
            label: 'Status',
            icon: Icons.directions_car_outlined,
            activeIcon: Icons.directions_car_rounded,
          ),
          NavDockItem(
            label: 'Lapor',
            icon: Icons.add_circle_outline_rounded,
            activeIcon: Icons.add_circle_rounded,
          ),
          NavDockItem(
            label: 'Riwayat',
            icon: Icons.history_outlined,
            activeIcon: Icons.history_rounded,
          ),
        ];

  Future<void> _logout() async {
    await widget.authRepository.signOut();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => LoginPage(
          authRepository: widget.authRepository,
          monitoringRepository: widget.monitoringRepository,
          reportRepository: widget.reportRepository,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: LastriAppBar(
        greeting: 'Halo',
        title: _isAdmin ? 'Pantau aset pondok' : 'Status operasional',
        role: widget.currentUser.role,
        onLogout: _logout,
      ),
      body: FutureBuilder<List<AssetUnitEntity>>(
        future: _assetsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return AppStateView.loading();
          }
          if (snapshot.hasError) {
            return AppStateView.error(
              message: 'Gagal memuat daftar unit dari penyimpanan.',
              onRetry: _reloadAssets,
            );
          }

          final assets = snapshot.data ?? [];
          if (assets.isEmpty) {
            return AppStateView.empty(
              title: 'Belum Ada Unit Terdaftar',
              message:
                  'Tambahkan unit kendaraan atau aset pondok terlebih dahulu.',
              actionLabel: AppStrings.retryLabel,
              onAction: _reloadAssets,
            );
          }

          final pages = _isAdmin
              ? [
                  MonitoringPage(
                    assets: assets,
                    isAdmin: true,
                    onPrimaryActionTap: () =>
                        setState(() => _selectedIndex = 2),
                  ),
                  _buildReportListTab(
                    isAdmin: true,
                    emptyTitle: AppStrings.emptyIncomingReportsTitle,
                    emptyMessage: AppStrings.emptyIncomingReportsMessage,
                    emptyActionLabel: AppStrings.viewMonitoringAction,
                    onEmptyAction: () => setState(() => _selectedIndex = 0),
                    onVerifyReport: _verifyReport,
                  ),
                  RecapPage(
                    reportRepository: widget.reportRepository,
                    refreshTick: _reportsRefreshTick,
                    onViewReportsTap: () => setState(() => _selectedIndex = 1),
                  ),
                  AppStateView.empty(
                    title: 'Kelola Kategori & Pelapor',
                    message: 'Halaman pengaturan kategori fleksibel dan akun santri akan dirakit berikutnya.',
                    actionLabel: 'Kembali ke Pantau',
                    onAction: () => setState(() => _selectedIndex = 0),
                  ),
                ]
              : [
                  MonitoringPage(
                    assets: assets,
                    isAdmin: false,
                    onPrimaryActionTap: () =>
                        setState(() => _selectedIndex = 1),
                  ),
                  CreateReportPage(
                    currentUser: widget.currentUser,
                    assets: assets,
                    reportRepository: widget.reportRepository,
                    onReportSubmitted: () {
                      _reloadReports();
                      setState(() => _selectedIndex = 2);
                    },
                  ),
                  _buildReportListTab(
                    isAdmin: false,
                    emptyTitle: AppStrings.emptyMyReportsTitle,
                    emptyMessage: AppStrings.emptyMyReportsMessage,
                    emptyActionLabel: AppStrings.createFirstReportAction,
                    onEmptyAction: () => setState(() => _selectedIndex = 1),
                  ),
                ];

          return IndexedStack(index: _selectedIndex, children: pages);
        },
      ),
      bottomNavigationBar: FloatingNavDock(
        items: _navItems,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }

  Widget _buildReportListTab({
    required bool isAdmin,
    required String emptyTitle,
    required String emptyMessage,
    required String emptyActionLabel,
    required VoidCallback onEmptyAction,
    ValueChanged<String>? onVerifyReport,
  }) {
    return FutureBuilder<List<ReportEntity>>(
      future: _reportsFuture,
      builder: (context, reportSnapshot) {
        if (reportSnapshot.connectionState == ConnectionState.waiting) {
          return AppStateView.loading();
        }
        if (reportSnapshot.hasError) {
          return AppStateView.error(
            message: AppStrings.reportsLoadError,
            onRetry: _reloadReports,
          );
        }

        return ReportListPage(
          reports: reportSnapshot.data ?? [],
          isAdmin: isAdmin,
          emptyTitle: emptyTitle,
          emptyMessage: emptyMessage,
          emptyActionLabel: emptyActionLabel,
          onEmptyAction: onEmptyAction,
          onVerifyReport: onVerifyReport,
        );
      },
    );
  }
}
