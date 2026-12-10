import 'package:material_ui/material_ui.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_theme_extension.dart';

class LoginWelcomeHeader extends StatelessWidget {
  const LoginWelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              alignment: Alignment.center,
              child: Text(
                'L',
                style: TextStyle(
                  color: colors.onPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMd),
            Text(
              AppConstants.appName,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.space2xl),
        SizedBox(
          width: 240,
          height: 150,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                left: 14,
                top: 10,
                child: Transform.rotate(
                  angle: -0.18,
                  child: _FloatingBadgeTile(
                    icon: Icons.water_drop_rounded,
                    iconColor: semantic.amber,
                    badgeColor: semantic.amberSoft,
                  ),
                ),
              ),
              Positioned(
                left: 10,
                bottom: 18,
                child: Transform.rotate(
                  angle: 0.14,
                  child: _FloatingBadgeTile(
                    icon: Icons.calendar_today_rounded,
                    iconColor: semantic.emeraldText,
                    badgeColor: semantic.emeraldSoft,
                  ),
                ),
              ),
              Positioned(
                right: 16,
                top: 14,
                child: Transform.rotate(
                  angle: 0.18,
                  child: _FloatingBadgeTile(
                    icon: Icons.two_wheeler_rounded,
                    iconColor: colors.primary,
                    badgeColor: semantic.onPrimaryMuted,
                  ),
                ),
              ),
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
                  boxShadow: [
                    BoxShadow(
                      color: semantic.shadowPrimary,
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.assignment_turned_in_rounded,
                  color: colors.onPrimary,
                  size: 42,
                ),
              ),
              Positioned(
                right: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.spaceMd,
                    vertical: AppDimensions.spaceXs,
                  ),
                  decoration: BoxDecoration(
                    color: colors.secondary,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
                  ),
                  child: Text(
                    AppStrings.readyToReportBadge,
                    style: TextStyle(
                      color: colors.onSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimensions.spaceLg),
        Text(
          AppStrings.welcomeTitle,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: AppDimensions.spaceSm),
        Text(
          AppStrings.welcomeSubtitle,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _FloatingBadgeTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color badgeColor;

  const _FloatingBadgeTile({
    required this.icon,
    required this.iconColor,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return Container(
      width: AppDimensions.iconBoxSize,
      height: AppDimensions.iconBoxSize,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        boxShadow: [
          BoxShadow(
            color: semantic.shadow,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
          ),
          child: Icon(icon, size: 18, color: iconColor),
        ),
      ),
    );
  }
}