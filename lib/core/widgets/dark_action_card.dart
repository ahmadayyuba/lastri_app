import 'package:material_ui/material_ui.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_theme_extension.dart';

class DarkActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData actionIcon;
  final String actionTooltip;
  final VoidCallback onTap;

  const DarkActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.actionIcon = Icons.arrow_forward_rounded,
    this.actionTooltip = 'Buka menu',
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return Material(
      color: colors.secondary,
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceXl,
            vertical: AppDimensions.spaceLg,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: colors.onSecondary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spaceXs),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: semantic.textMutedOnDark,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppDimensions.spaceMd),
              Semantics(
                button: true,
                label: actionTooltip,
                child: Container(
                  width: AppDimensions.iconBoxSize,
                  height: AppDimensions.iconBoxSize,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    actionIcon,
                    color: colors.onPrimary,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}