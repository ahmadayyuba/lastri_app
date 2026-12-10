import 'package:material_ui/material_ui.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_theme_extension.dart';

class NavDockItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;

  const NavDockItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });
}

class FloatingNavDock extends StatelessWidget {
  final List<NavDockItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const FloatingNavDock({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.spaceXl,
          0,
          AppDimensions.spaceXl,
          AppDimensions.radiusMd,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceSm,
            vertical: AppDimensions.spaceSm,
          ),
          decoration: BoxDecoration(
            color: colors.secondary,
            borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
            boxShadow: [
              BoxShadow(
                color: semantic.shadowDock,
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = index == currentIndex;

              return Expanded(
                child: Semantics(
                  button: true,
                  selected: isSelected,
                  label: item.label,
                  child: InkWell(
                    onTap: () => onTap(index),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
                    child: Container(
                      constraints: const BoxConstraints(
                        minHeight: AppDimensions.minTapTarget,
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: AppDimensions.spaceXs,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? colors.primary
                                  : colors.secondary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isSelected ? item.activeIcon : item.icon,
                              size: 20,
                              color: isSelected
                                  ? colors.onPrimary
                                  : semantic.textMutedOnDark,
                            ),
                          ),
                          const SizedBox(height: AppDimensions.spaceXs),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isSelected
                                  ? colors.onSecondary
                                  : semantic.textMutedOnDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}