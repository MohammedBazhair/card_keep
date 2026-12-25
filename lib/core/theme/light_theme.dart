import 'package:material_ui/material_ui.dart';

/// Single font family across the entire CardKeep light theme
const String kCardKeepFontFamily = 'IBM Plex Sans Arabic';

/// Official light mode color tokens for CardKeep
abstract final class AppLightColors {
  static const Color accent = Color(0xFFB45309);

  static const Color primary = Color(0xFF0037B0);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFF1D4ED8);
  static const Color onPrimaryContainer = Color(0xFFFFFFFF);

  static const Color secondary = Color(0xFF9B4500);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFFFDBCA);
  static const Color onSecondaryContainer = Color(0xFF532200);

  static const Color tertiary = Color(0xFF7F2500);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFFFDBCF);
  static const Color onTertiaryContainer = Color(0xFF5C1900);

  static const Color success = Color(0xFF146C43);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFD1FAE5);
  static const Color onSuccessContainer = Color(0xFF064E3B);

  static const Color warning = Color(0xFFB45309);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFEF3C7);
  static const Color onWarningContainer = Color(0xFF78350F);

  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  static const Color background = Color(0xFFF8F9FB);
  static const Color onBackground = Color(0xFF191C1E);

  static const Color surface = Color(0xFFF8F9FB);
  static const Color surfaceDim = Color(0xFFD8DADC);
  static const Color surfaceBright = Color(0xFFFFFFFF);

  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF2F4F6);
  static const Color surfaceContainer = Color(0xFFECEEF0);
  static const Color surfaceContainerHigh = Color(0xFFE6E8EA);
  static const Color surfaceContainerHighest = Color(0xFFE0E3E5);

  static const Color onSurface = Color(0xFF191C1E);
  static const Color surfaceVariant = Color(0xFFE0E1F4);
  static const Color onSurfaceVariant = Color(0xFF434655);

  static const Color outline = Color(0xFF747686);
  static const Color outlineVariant = Color(0xFFC4C5D7);

  static const Color inverseSurface = Color(0xFF2D3133);
  static const Color inverseOnSurface = Color(0xFFEFF1F3);
  static const Color inversePrimary = Color(0xFFB7C4FF);

  static const Color scrim = Color(0x73101415); // rgba(16, 20, 21, 0.45)
}

/// Spacing, radius, and motion tokens
abstract final class CardKeepTokens {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  static const double radiusSm = 6;
  static const double radiusDefault = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radiusFull = 9999;

  static const Duration stateChangeDuration = Duration(milliseconds: 100);
  static const Curve stateChangeCurve = Curves.easeOut;

  static const Duration surfaceEnterDuration = Duration(milliseconds: 220);
  static const Curve surfaceEnterCurve = Cubic(0.2, 0, 0, 1);

  static const Duration surfaceExitDuration = Duration(milliseconds: 150);
  static const Curve surfaceExitCurve = Cubic(0.3, 0, 1, 1);
}

/// Styles for voucher codes, prices, dates, and tabular figures using IBM Plex Sans Arabic
abstract final class CardKeepVoucherStyles {
  static const TextStyle codeLg = TextStyle(
    fontFamily: kCardKeepFontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 28 / 20,
    letterSpacing: 1.4,
    color: AppLightColors.onSurface,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle codeMd = TextStyle(
    fontFamily: kCardKeepFontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w500,
    height: 22 / 15,
    letterSpacing: 1.0,
    color: AppLightColors.onSurface,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle codeSm = TextStyle(
    fontFamily: kCardKeepFontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 18 / 13,
    letterSpacing: 0.6,
    color: AppLightColors.onSurfaceVariant,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}

/// Custom semantic and surface container colors for CardKeep
@immutable
class CardKeepSemanticColors extends ThemeExtension<CardKeepSemanticColors> {
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;

  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;

  final Color accent;
  final Color surfaceContainerLowest;
  final Color surfaceContainerLow;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;

  const CardKeepSemanticColors({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.accent,
    required this.surfaceContainerLowest,
    required this.surfaceContainerLow,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
  });

  static const CardKeepSemanticColors light = CardKeepSemanticColors(
    success: AppLightColors.success,
    onSuccess: AppLightColors.onSuccess,
    successContainer: AppLightColors.successContainer,
    onSuccessContainer: AppLightColors.onSuccessContainer,
    warning: AppLightColors.warning,
    onWarning: AppLightColors.onWarning,
    warningContainer: AppLightColors.warningContainer,
    onWarningContainer: AppLightColors.onWarningContainer,
    accent: AppLightColors.accent,
    surfaceContainerLowest: AppLightColors.surfaceContainerLowest,
    surfaceContainerLow: AppLightColors.surfaceContainerLow,
    surfaceContainerHigh: AppLightColors.surfaceContainerHigh,
    surfaceContainerHighest: AppLightColors.surfaceContainerHighest,
  );

  @override
  CardKeepSemanticColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? accent,
    Color? surfaceContainerLowest,
    Color? surfaceContainerLow,
    Color? surfaceContainerHigh,
    Color? surfaceContainerHighest,
  }) {
    return CardKeepSemanticColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      accent: accent ?? this.accent,
      surfaceContainerLowest:
          surfaceContainerLowest ?? this.surfaceContainerLowest,
      surfaceContainerLow: surfaceContainerLow ?? this.surfaceContainerLow,
      surfaceContainerHigh: surfaceContainerHigh ?? this.surfaceContainerHigh,
      surfaceContainerHighest:
          surfaceContainerHighest ?? this.surfaceContainerHighest,
    );
  }

  @override
  CardKeepSemanticColors lerp(
    covariant ThemeExtension<CardKeepSemanticColors>? other,
    double t,
  ) {
    if (other is! CardKeepSemanticColors) return this;
    return CardKeepSemanticColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
      accent: Color.lerp(accent, other.accent, t)!,
      surfaceContainerLowest: Color.lerp(
        surfaceContainerLowest,
        other.surfaceContainerLowest,
        t,
      )!,
      surfaceContainerLow: Color.lerp(
        surfaceContainerLow,
        other.surfaceContainerLow,
        t,
      )!,
      surfaceContainerHigh: Color.lerp(
        surfaceContainerHigh,
        other.surfaceContainerHigh,
        t,
      )!,
      surfaceContainerHighest: Color.lerp(
        surfaceContainerHighest,
        other.surfaceContainerHighest,
        t,
      )!,
    );
  }
}

/// Complete Flutter light ThemeData for CardKeep using IBM Plex Sans Arabic
ThemeData buildCardKeepLightTheme() {
  const ColorScheme colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppLightColors.primary,
    onPrimary: AppLightColors.onPrimary,
    primaryContainer: AppLightColors.primaryContainer,
    onPrimaryContainer: AppLightColors.onPrimaryContainer,
    secondary: AppLightColors.secondary,
    onSecondary: AppLightColors.onSecondary,
    secondaryContainer: AppLightColors.secondaryContainer,
    onSecondaryContainer: AppLightColors.onSecondaryContainer,
    tertiary: AppLightColors.tertiary,
    onTertiary: AppLightColors.onTertiary,
    tertiaryContainer: AppLightColors.tertiaryContainer,
    onTertiaryContainer: AppLightColors.onTertiaryContainer,
    error: AppLightColors.error,
    onError: AppLightColors.onError,
    errorContainer: AppLightColors.errorContainer,
    onErrorContainer: AppLightColors.onErrorContainer,
    surface: AppLightColors.surface,
    onSurface: AppLightColors.onSurface,
    surfaceContainerLowest: AppLightColors.surfaceContainerLowest,
    surfaceContainerLow: AppLightColors.surfaceContainerLow,
    surfaceContainer: AppLightColors.surfaceContainer,
    surfaceContainerHigh: AppLightColors.surfaceContainerHigh,
    surfaceContainerHighest: AppLightColors.surfaceContainerHighest,
    onSurfaceVariant: AppLightColors.onSurfaceVariant,
    outline: AppLightColors.outline,
    outlineVariant: AppLightColors.outlineVariant,
    shadow: Color(0x00000000),
    scrim: AppLightColors.scrim,
    inverseSurface: AppLightColors.inverseSurface,
    onInverseSurface: AppLightColors.inverseOnSurface,
    inversePrimary: AppLightColors.inversePrimary,
  );

  const TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 36,
      fontWeight: FontWeight.w700,
      height: 44 / 36,
      letterSpacing: -0.5,
      color: AppLightColors.onSurface,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    headlineLarge: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 32 / 24,
      letterSpacing: -0.25,
      color: AppLightColors.onSurface,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    headlineMedium: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 20,
      fontWeight: FontWeight.w600,
      height: 28 / 20,
      letterSpacing: -0.15,
      color: AppLightColors.onSurface,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    titleLarge: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 24 / 18,
      color: AppLightColors.onSurface,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    titleMedium: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 22 / 16,
      color: AppLightColors.onSurface,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    bodyLarge: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w400,
      height: 22 / 15,
      color: AppLightColors.onSurface,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    bodyMedium: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 20 / 14,
      color: AppLightColors.onSurface,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    bodySmall: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 18 / 12,
      color: AppLightColors.onSurfaceVariant,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    labelLarge: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 20 / 14,
      color: AppLightColors.onSurface,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    labelMedium: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 12,
      fontWeight: FontWeight.w600,
      height: 16 / 12,
      letterSpacing: 0.1,
      color: AppLightColors.onSurfaceVariant,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    labelSmall: TextStyle(
      fontFamily: kCardKeepFontFamily,
      fontSize: 11,
      fontWeight: FontWeight.w600,
      height: 14 / 11,
      letterSpacing: 0.2,
      color: AppLightColors.onSurfaceVariant,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: AppLightColors.surface,
    canvasColor: AppLightColors.surface,
    fontFamily: kCardKeepFontFamily,
    textTheme: textTheme,
    extensions: const <ThemeExtension<dynamic>>[CardKeepSemanticColors.light],
    appBarTheme: const AppBarTheme(
      backgroundColor: AppLightColors.surface,
      foregroundColor: AppLightColors.onSurface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: kCardKeepFontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 24 / 18,
        color: AppLightColors.onSurface,
      ),
      shape: Border(
        bottom: BorderSide(color: AppLightColors.outlineVariant, width: 1),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppLightColors.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(CardKeepTokens.radiusMd),
        side: const BorderSide(color: AppLightColors.outlineVariant, width: 1),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppLightColors.primary,
        foregroundColor: AppLightColors.onPrimary,
        disabledBackgroundColor: AppLightColors.surfaceContainerHigh,
        disabledForegroundColor: AppLightColors.outline,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        minimumSize: const Size(0, 44),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(CardKeepTokens.radiusDefault),
        ),
        textStyle: const TextStyle(
          fontFamily: kCardKeepFontFamily,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 20 / 14,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppLightColors.onSurface,
        backgroundColor: AppLightColors.surfaceContainerLowest,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        minimumSize: const Size(0, 44),
        side: const BorderSide(color: AppLightColors.outlineVariant, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(CardKeepTokens.radiusDefault),
        ),
        textStyle: const TextStyle(
          fontFamily: kCardKeepFontFamily,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 20 / 14,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppLightColors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(CardKeepTokens.radiusDefault),
        ),
        textStyle: const TextStyle(
          fontFamily: kCardKeepFontFamily,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 20 / 14,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppLightColors.surfaceContainerLowest,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      hintStyle: const TextStyle(
        fontFamily: kCardKeepFontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppLightColors.outline,
      ),
      labelStyle: const TextStyle(
        fontFamily: kCardKeepFontFamily,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppLightColors.onSurfaceVariant,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(CardKeepTokens.radiusDefault),
        borderSide: const BorderSide(
          color: AppLightColors.outlineVariant,
          width: 1,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(CardKeepTokens.radiusDefault),
        borderSide: const BorderSide(
          color: AppLightColors.outlineVariant,
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(CardKeepTokens.radiusDefault),
        borderSide: const BorderSide(color: AppLightColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(CardKeepTokens.radiusDefault),
        borderSide: const BorderSide(color: AppLightColors.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(CardKeepTokens.radiusDefault),
        borderSide: const BorderSide(color: AppLightColors.error, width: 1.5),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppLightColors.surfaceContainerLow,
      selectedColor: AppLightColors.primaryContainer,
      disabledColor: AppLightColors.surfaceContainer,
      labelStyle: const TextStyle(
        fontFamily: kCardKeepFontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppLightColors.onSurfaceVariant,
      ),
      secondaryLabelStyle: const TextStyle(
        fontFamily: kCardKeepFontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppLightColors.onPrimaryContainer,
      ),
      side: const BorderSide(color: AppLightColors.outlineVariant, width: 1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(CardKeepTokens.radiusFull),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppLightColors.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      indicatorColor: AppLightColors.primary.withValues(alpha: 0.12),
      elevation: 0,
      height: 64,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final isSelected = states.contains(WidgetState.selected);
        return TextStyle(
          fontFamily: kCardKeepFontFamily,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          height: 14 / 11,
          letterSpacing: 0.2,
          color: isSelected
              ? AppLightColors.primary
              : AppLightColors.onSurfaceVariant,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final isSelected = states.contains(WidgetState.selected);
        return IconThemeData(
          size: 22,
          color: isSelected
              ? AppLightColors.primary
              : AppLightColors.onSurfaceVariant,
        );
      }),
    ),
    navigationRailTheme: const NavigationRailThemeData(
      backgroundColor: AppLightColors.surfaceContainerLow,
      indicatorColor: Color(0x1F0037B0),
      selectedIconTheme: IconThemeData(color: AppLightColors.primary, size: 22),
      unselectedIconTheme: IconThemeData(
        color: AppLightColors.onSurfaceVariant,
        size: 22,
      ),
      selectedLabelTextStyle: TextStyle(
        fontFamily: kCardKeepFontFamily,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppLightColors.primary,
      ),
      unselectedLabelTextStyle: TextStyle(
        fontFamily: kCardKeepFontFamily,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppLightColors.onSurfaceVariant,
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: AppLightColors.outlineVariant,
      thickness: 1,
      space: 1,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppLightColors.inverseSurface,
      contentTextStyle: const TextStyle(
        fontFamily: kCardKeepFontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppLightColors.inverseOnSurface,
      ),
      behavior: SnackBarBehavior.floating,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(CardKeepTokens.radiusDefault),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppLightColors.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      barrierColor: AppLightColors.scrim,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(CardKeepTokens.radiusLg),
        side: const BorderSide(color: AppLightColors.outlineVariant, width: 1),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppLightColors.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      modalBarrierColor: AppLightColors.scrim,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(CardKeepTokens.radiusLg),
        ),
      ),
    ),
  );
}


