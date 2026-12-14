import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';

class RecapPeriodSelector extends StatelessWidget {
  final String periodLabel;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;

  const RecapPeriodSelector({
    super.key,
    required this.periodLabel,
    required this.onPreviousMonth,
    required this.onNextMonth,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spaceSm,
        vertical: AppDimensions.spaceXs,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        border: Border.all(color: semantic.border),
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: AppStrings.recapPeriodPreviousTooltip,
            constraints: const BoxConstraints(
              minWidth: AppDimensions.minTapTarget,
              minHeight: AppDimensions.minTapTarget,
            ),
            onPressed: onPreviousMonth,
            icon: Icon(Icons.chevron_left_rounded, color: colors.onSurface),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              transitionBuilder: (child, animation) =>
                  FadeTransition(opacity: animation, child: child),
              child: Text(
                periodLabel,
                key: ValueKey(periodLabel),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
          IconButton(
            tooltip: AppStrings.recapPeriodNextTooltip,
            constraints: const BoxConstraints(
              minWidth: AppDimensions.minTapTarget,
              minHeight: AppDimensions.minTapTarget,
            ),
            onPressed: onNextMonth,
            icon: Icon(Icons.chevron_right_rounded, color: colors.onSurface),
          ),
        ],
      ),
    );
  }
}
