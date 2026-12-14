import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/soft_icon_box.dart';
import 'package:lastri_app/core/widgets/status_pill.dart';
import 'package:lastri_app/features/auth/domain/user_entity.dart';

class ReporterAccountTile extends StatelessWidget {
  final UserEntity reporter;

  const ReporterAccountTile({
    super.key,
    required this.reporter,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceLg),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      ),
      child: Row(
        children: [
          SoftIconBox(
            icon: Icons.person_outline_rounded,
            iconColor: colors.primary,
            backgroundColor: semantic.onPrimaryMuted,
          ),
          const SizedBox(width: AppDimensions.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reporter.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppDimensions.spaceXs),
                Text(
                  reporter.email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          StatusPill(
            label: reporter.role.label,
            type: AssetStatusType.scheduled,
          ),
        ],
      ),
    );
  }
}
