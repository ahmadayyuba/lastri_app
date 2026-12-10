import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';

@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  final Color background;
  final Color surfaceSubtle;
  final Color onPrimaryMuted;
  final Color textSecondary;
  final Color textMutedOnDark;
  final Color border;
  final Color shadow;
  final Color shadowDock;
  final Color shadowPrimary;
  final Color emerald;
  final Color emeraldText;
  final Color emeraldSoft;
  final Color amber;
  final Color amberText;
  final Color amberSoft;
  final Color dangerText;
  final Color dangerSoft;
  final Color noteBackground;
  final Color noteBorder;

  const AppSemanticColors({
    required this.background,
    required this.surfaceSubtle,
    required this.onPrimaryMuted,
    required this.textSecondary,
    required this.textMutedOnDark,
    required this.border,
    required this.shadow,
    required this.shadowDock,
    required this.shadowPrimary,
    required this.emerald,
    required this.emeraldText,
    required this.emeraldSoft,
    required this.amber,
    required this.amberText,
    required this.amberSoft,
    required this.dangerText,
    required this.dangerSoft,
    required this.noteBackground,
    required this.noteBorder,
  });

  static const AppSemanticColors light = AppSemanticColors(
    background: AppColors.background,
    surfaceSubtle: AppColors.surfaceSubtle,
    onPrimaryMuted: AppColors.onPrimaryMuted,
    textSecondary: AppColors.textSecondary,
    textMutedOnDark: AppColors.textMutedOnDark,
    border: AppColors.border,
    shadow: AppColors.shadow,
    shadowDock: AppColors.shadowDock,
    shadowPrimary: AppColors.shadowPrimary,
    emerald: AppColors.emerald,
    emeraldText: AppColors.emeraldText,
    emeraldSoft: AppColors.emeraldSoft,
    amber: AppColors.amber,
    amberText: AppColors.amberText,
    amberSoft: AppColors.amberSoft,
    dangerText: AppColors.dangerText,
    dangerSoft: AppColors.dangerSoft,
    noteBackground: AppColors.noteBackground,
    noteBorder: AppColors.noteBorder,
  );

  @override
  AppSemanticColors copyWith({
    Color? background,
    Color? surfaceSubtle,
    Color? onPrimaryMuted,
    Color? textSecondary,
    Color? textMutedOnDark,
    Color? border,
    Color? shadow,
    Color? shadowDock,
    Color? shadowPrimary,
    Color? emerald,
    Color? emeraldText,
    Color? emeraldSoft,
    Color? amber,
    Color? amberText,
    Color? amberSoft,
    Color? dangerText,
    Color? dangerSoft,
    Color? noteBackground,
    Color? noteBorder,
  }) {
    return AppSemanticColors(
      background: background ?? this.background,
      surfaceSubtle: surfaceSubtle ?? this.surfaceSubtle,
      onPrimaryMuted: onPrimaryMuted ?? this.onPrimaryMuted,
      textSecondary: textSecondary ?? this.textSecondary,
      textMutedOnDark: textMutedOnDark ?? this.textMutedOnDark,
      border: border ?? this.border,
      shadow: shadow ?? this.shadow,
      shadowDock: shadowDock ?? this.shadowDock,
      shadowPrimary: shadowPrimary ?? this.shadowPrimary,
      emerald: emerald ?? this.emerald,
      emeraldText: emeraldText ?? this.emeraldText,
      emeraldSoft: emeraldSoft ?? this.emeraldSoft,
      amber: amber ?? this.amber,
      amberText: amberText ?? this.amberText,
      amberSoft: amberSoft ?? this.amberSoft,
      dangerText: dangerText ?? this.dangerText,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      noteBackground: noteBackground ?? this.noteBackground,
      noteBorder: noteBorder ?? this.noteBorder,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      background: Color.lerp(background, other.background, t)!,
      surfaceSubtle: Color.lerp(surfaceSubtle, other.surfaceSubtle, t)!,
      onPrimaryMuted: Color.lerp(onPrimaryMuted, other.onPrimaryMuted, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMutedOnDark: Color.lerp(textMutedOnDark, other.textMutedOnDark, t)!,
      border: Color.lerp(border, other.border, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      shadowDock: Color.lerp(shadowDock, other.shadowDock, t)!,
      shadowPrimary: Color.lerp(shadowPrimary, other.shadowPrimary, t)!,
      emerald: Color.lerp(emerald, other.emerald, t)!,
      emeraldText: Color.lerp(emeraldText, other.emeraldText, t)!,
      emeraldSoft: Color.lerp(emeraldSoft, other.emeraldSoft, t)!,
      amber: Color.lerp(amber, other.amber, t)!,
      amberText: Color.lerp(amberText, other.amberText, t)!,
      amberSoft: Color.lerp(amberSoft, other.amberSoft, t)!,
      dangerText: Color.lerp(dangerText, other.dangerText, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      noteBackground: Color.lerp(noteBackground, other.noteBackground, t)!,
      noteBorder: Color.lerp(noteBorder, other.noteBorder, t)!,
    );
  }
}

extension ThemeContextExtension on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  AppSemanticColors get appColors =>
      Theme.of(this).extension<AppSemanticColors>() ?? AppSemanticColors.light;
}