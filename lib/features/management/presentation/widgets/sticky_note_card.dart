import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/soft_icon_box.dart';

class StickyNoteCard extends StatelessWidget {
  final String title;
  final String content;

  const StickyNoteCard({
    super.key,
    this.title = AppStrings.stickyNoteTitle,
    this.content = AppStrings.stickyNoteContent,
  });

  @override
  Widget build(BuildContext context) {
    final semantic = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.spaceLg),
      decoration: BoxDecoration(
        color: semantic.noteBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        border: Border.all(color: semantic.noteBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SoftIconBox(
            icon: Icons.sticky_note_2_rounded,
            iconColor: semantic.amberText,
            backgroundColor: semantic.amberSoft,
          ),
          const SizedBox(width: AppDimensions.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: semantic.amberText,
                      ),
                ),
                const SizedBox(height: AppDimensions.spaceXs),
                Text(
                  content,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: semantic.amberText,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
