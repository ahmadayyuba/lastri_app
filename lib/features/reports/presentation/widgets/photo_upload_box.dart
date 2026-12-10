import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/soft_icon_box.dart';

class PhotoUploadBox extends StatelessWidget {
  final String? selectedPhotoLabel;
  final VoidCallback onPickPhoto;
  final VoidCallback onClearPhoto;

  const PhotoUploadBox({
    super.key,
    required this.selectedPhotoLabel,
    required this.onPickPhoto,
    required this.onClearPhoto,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;
    final hasPhoto = selectedPhotoLabel != null;
    final Widget? clearButton = hasPhoto
        ? IconButton(
            tooltip: AppStrings.photoClearTooltip,
            onPressed: onClearPhoto,
            icon: Icon(Icons.close_rounded, color: semantic.emeraldText),
          )
        : null;

    return InkWell(
      onTap: onPickPhoto,
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        decoration: BoxDecoration(
          color: hasPhoto ? semantic.emeraldSoft : colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
          border: Border.all(
            color: hasPhoto ? semantic.emerald : semantic.border,
          ),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: Row(
            key: ValueKey(hasPhoto),
            children: [
              SoftIconBox(
                icon: hasPhoto
                    ? Icons.check_circle_rounded
                    : Icons.add_a_photo_outlined,
                iconColor: hasPhoto ? semantic.emeraldText : colors.primary,
                backgroundColor:
                    hasPhoto ? colors.surface : semantic.onPrimaryMuted,
              ),
              const SizedBox(width: AppDimensions.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hasPhoto
                          ? AppStrings.photoReadyTitle
                          : AppStrings.photoUploadTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppDimensions.spaceXs),
                    Text(
                      selectedPhotoLabel ?? AppStrings.photoUploadHint,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              ?clearButton,
            ],
          ),
        ),
      ),
    );
  }
}