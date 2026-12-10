import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_constants.dart';
import 'package:lastri_app/core/theme/app_theme.dart';
import 'package:lastri_app/features/auth/data/local_auth_repository.dart';
import 'package:lastri_app/features/auth/domain/auth_repository.dart';
import 'package:lastri_app/features/auth/presentation/widgets/login_page.dart';
import 'package:lastri_app/features/monitoring/data/local_monitoring_repository.dart';
import 'package:lastri_app/features/monitoring/domain/monitoring_repository.dart';
import 'package:lastri_app/features/reports/data/local_report_repository.dart';
import 'package:lastri_app/features/reports/domain/report_repository.dart';

void main() {
  final AuthRepository authRepository = LocalAuthRepository();
  final MonitoringRepository monitoringRepository = LocalMonitoringRepository();
  final ReportRepository reportRepository = LocalReportRepository();

  runApp(
    LastriApp(
      authRepository: authRepository,
      monitoringRepository: monitoringRepository,
      reportRepository: reportRepository,
    ),
  );
}

class LastriApp extends StatelessWidget {
  final AuthRepository authRepository;
  final MonitoringRepository monitoringRepository;
  final ReportRepository reportRepository;

  const LastriApp({
    super.key,
    required this.authRepository,
    required this.monitoringRepository,
    required this.reportRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: LoginPage(
        authRepository: authRepository,
        monitoringRepository: monitoringRepository,
        reportRepository: reportRepository,
      ),
    );
  }
}