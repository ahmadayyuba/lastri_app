import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_constants.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/features/auth/presentation/widgets/role_shell_page.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/features/auth/domain/auth_repository.dart';
import 'package:lastri_app/features/auth/presentation/widgets/login_form_card.dart';
import 'package:lastri_app/features/auth/presentation/widgets/login_welcome_header.dart';
import 'package:lastri_app/features/monitoring/domain/monitoring_repository.dart';
import 'package:lastri_app/features/reports/domain/report_repository.dart';

class LoginPage extends StatelessWidget {
  final AuthRepository authRepository;
  final MonitoringRepository monitoringRepository;
  final ReportRepository reportRepository;

  const LoginPage({
    super.key,
    required this.authRepository,
    required this.monitoringRepository,
    required this.reportRepository,
  });

  Future<void> _handleLogin(
    BuildContext context,
    String email,
    String password,
    UserRole role,
  ) async {
    final user = await authRepository.signIn(
      email: email,
      password: password,
      previewRole: role,
    );

    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => RoleShellPage(
          currentUser: user,
          authRepository: authRepository,
          monitoringRepository: monitoringRepository,
          reportRepository: reportRepository,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppDimensions.spaceXl,
            AppDimensions.spaceLg,
            AppDimensions.spaceXl,
            AppDimensions.space2xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const LoginWelcomeHeader(),
              const SizedBox(height: AppDimensions.spaceXl),
              LoginFormCard(
                onSubmit: (email, password, role) =>
                    _handleLogin(context, email, password, role),
              ),
              const SizedBox(height: AppDimensions.spaceMd),
              Text(
                AppStrings.roleAutoHint,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
