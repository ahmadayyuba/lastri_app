import 'package:lastri_app/core/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';
import '../constants/app_strings.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_theme_extension.dart';

class LastriAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String greeting;
  final String title;
  final UserRole role;
  final VoidCallback onLogout;
  final Widget? trailingWidget;

  const LastriAppBar({
    super.key,
    required this.greeting,
    required this.title,
    required this.role,
    required this.onLogout,
    this.trailingWidget,
  });

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;
    final isAdmin = role == UserRole.superAdmin;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.spaceXl,
          AppDimensions.spaceSm,
          AppDimensions.spaceMd,
          AppDimensions.spaceSm,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              alignment: Alignment.center,
              child: Text(
                'L',
                style: TextStyle(
                  color: colors.onPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          greeting,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.spaceSm),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.spaceSm,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isAdmin
                              ? colors.secondary
                              : semantic.surfaceSubtle,
                          borderRadius:
                              BorderRadius.circular(AppDimensions.radiusSm),
                        ),
                        child: Text(
                          role.label,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: isAdmin
                                ? colors.onSecondary
                                : colors.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            ?trailingWidget,
            IconButton(
              tooltip: AppStrings.logoutTooltip,
              onPressed: onLogout,
              icon: Icon(
                Icons.logout_rounded,
                color: colors.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}