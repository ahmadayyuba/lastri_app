import 'package:material_ui/material_ui.dart';
import '../constants/app_strings.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_theme_extension.dart';

enum AppViewStateType { loading, empty, error }

class AppStateView extends StatelessWidget {
  final AppViewStateType stateType;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const AppStateView({
    super.key,
    required this.stateType,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  factory AppStateView.loading({
    String message = AppStrings.loadingDefault,
  }) {
    return AppStateView(
      stateType: AppViewStateType.loading,
      title: 'Sedang Memuat',
      message: message,
    );
  }

  factory AppStateView.empty({
    required String title,
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return AppStateView(
      stateType: AppViewStateType.empty,
      title: title,
      message: message,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }

  factory AppStateView.error({
    required String message,
    required VoidCallback onRetry,
  }) {
    return AppStateView(
      stateType: AppViewStateType.error,
      title: 'Gagal Memuat Data',
      message: message,
      actionLabel: AppStrings.retryLabel,
      onAction: onRetry,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    final (icon, iconColor, bgColor) = switch (stateType) {
      AppViewStateType.loading => (
          Icons.sync_rounded,
          colors.primary,
          semantic.onPrimaryMuted,
        ),
      AppViewStateType.empty => (
          Icons.inbox_rounded,
          colors.primary,
          semantic.onPrimaryMuted,
        ),
      AppViewStateType.error => (
          Icons.wifi_off_rounded,
          semantic.dangerText,
          semantic.dangerSoft,
        ),
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.space2xl),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppDimensions.space2xl),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: bgColor,
                  shape: BoxShape.circle,
                ),
                child: stateType == AppViewStateType.loading
                    ? Padding(
                        padding: const EdgeInsets.all(18),
                        child: CircularProgressIndicator(
                          strokeWidth: 2.8,
                          color: colors.primary,
                        ),
                      )
                    : Icon(icon, size: 30, color: iconColor),
              ),
              const SizedBox(height: AppDimensions.spaceLg),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppDimensions.spaceSm),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: AppDimensions.spaceXl),
                ElevatedButton(
                  onPressed: onAction,
                  child: Text(actionLabel!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}