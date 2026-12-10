import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

enum AssetStatusType { scheduled, warning, overdue, empty }

class StatusPill extends StatelessWidget {
  final String label;
  final AssetStatusType type;

  const StatusPill({
    super.key,
    required this.label,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final (bgColor, textColor) = switch (type) {
      AssetStatusType.scheduled => (AppColors.emeraldSoft, AppColors.emeraldText),
      AssetStatusType.warning => (AppColors.amberSoft, AppColors.amberText),
      AssetStatusType.overdue => (AppColors.dangerSoft, AppColors.dangerText),
      AssetStatusType.empty => (AppColors.surfaceSubtle, AppColors.textSecondary),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}