import 'package:flutter_test/flutter_test.dart';
import 'package:lastri_app/core/constants/app_constants.dart';
import 'package:lastri_app/features/auth/data/local_auth_repository.dart';
import 'package:lastri_app/features/monitoring/data/local_monitoring_repository.dart';
import 'package:lastri_app/features/reports/data/local_report_repository.dart';
import 'package:lastri_app/main.dart';

void main() {
  testWidgets('Menampilkan halaman login Lastri', (WidgetTester tester) async {
    await tester.pumpWidget(
      LastriApp(
        authRepository: LocalAuthRepository(),
        monitoringRepository: LocalMonitoringRepository(),
        reportRepository: LocalReportRepository(),
      ),
    );

    expect(find.text(AppConstants.appName), findsOneWidget);
  });
}