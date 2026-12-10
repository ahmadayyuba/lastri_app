import 'package:material_ui/material_ui.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_theme_extension.dart';

class MetricTileCard extends StatelessWidget {
  final String value;
  final String label;
  final Color backgroundColor;
  final IconData watermarkIcon;
  final VoidCallback? onTap;

  const MetricTileCard({
    super.key,
    required this.value,
    required this.label,
    required this.backgroundColor,
    required this.watermarkIcon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final onAccent = context.colorScheme.onPrimary;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      child: Material(
        color: backgroundColor,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 124,
            child: Stack(
              children: [
                Positioned(
                  right: -10,
                  bottom: -12,
                  child: Transform.rotate(
                    angle: -0.2,
                    child: Icon(
                      watermarkIcon,
                      size: 76,
                      color: onAccent.withValues(alpha: 0.16),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppDimensions.spaceLg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        value,
                        style: TextStyle(
                          color: onAccent,
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: onAccent,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          height: 1.25,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}