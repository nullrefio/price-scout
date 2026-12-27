import 'package:flutter/material.dart';

/// The only place colours are chosen. Widgets read them from the theme.
///
/// The look is "Night Shelf": a deep green-black canvas, cards one step
/// lighter, and a single warm amber that means "you can tap this". Depth comes
/// from surface value, not shadow. Light mode keeps the same structure with a
/// deeper amber so text on white stays readable (contrast checked: every
/// text pair below is at least 4.5:1).
class AppTheme {
  AppTheme._();

  /// Corner radii. One scale for every screen.
  static const double radiusSmall = 8;
  static const double radiusMedium = 14;
  static const double radiusLarge = 18;
  static const double radiusSheet = 28;

  /// Spacing. One scale for every screen.
  static const double space1 = 4;
  static const double space2 = 8;
  static const double space3 = 12;
  static const double space4 = 16;
  static const double space5 = 24;
  static const double space6 = 32;

  /// Smallest tappable height, and the height of every button in a bar.
  static const double touchMin = 48;

  /// A button inside a list card. Its touch target stays [touchMin].
  static const double buttonCompact = 40;

  /// The outline of a button that is not filled.
  static const double buttonBorder = 1.5;

  /// A button inside a list card: 40 tall to look at. Its touch target stays
  /// the Material 48.
  static final ButtonStyle compactButton = FilledButton.styleFrom(
    minimumSize: const Size(64, buttonCompact),
    padding: const EdgeInsets.symmetric(horizontal: space4),
  );

  static const List<Color> _awardsOnLight = [
    Color(0xFF0F6B42),
    Color(0xFFB45309),
    Color(0xFF1D4ED8),
    Color(0xFF7C3AED),
    Color(0xFFBE185D),
  ];
  static const List<Color> _awardsOnDark = [
    Color(0xFF5FD29A),
    Color(0xFFF5B73D),
    Color(0xFF7CC4FF),
    Color(0xFFB79BFF),
    Color(0xFFFF8FB1),
  ];

  /// The accent of the award level at [index] of the ladder. A ladder longer
  /// than the list of colours starts over.
  static Color award(Brightness brightness, int index) {
    final colors = brightness == Brightness.dark
        ? _awardsOnDark
        : _awardsOnLight;
    return colors[index % colors.length];
  }

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFF5B73D),
    onPrimary: Color(0xFF1A1305),
    primaryContainer: Color(0xFF12352A),
    onPrimaryContainer: Color(0xFF8EE6B8),
    secondary: Color(0xFF9DB0A5),
    onSecondary: Color(0xFF0D1411),
    secondaryContainer: Color(0xFF1F2E3D),
    onSecondaryContainer: Color(0xFFA9D3FF),
    tertiary: Color(0xFF7CC4FF),
    onTertiary: Color(0xFF06223A),
    tertiaryContainer: Color(0xFF3A2F12),
    onTertiaryContainer: Color(0xFFF8CF78),
    error: Color(0xFFFF9A8A),
    onError: Color(0xFF3B0904),
    errorContainer: Color(0xFF4A1F1B),
    onErrorContainer: Color(0xFFFFB4A8),
    surface: Color(0xFF0D1411),
    onSurface: Color(0xFFEEF3EE),
    onSurfaceVariant: Color(0xFF9DB0A5),
    outline: Color(0xFF6E8277),
    outlineVariant: Color(0xFF25332C),
    surfaceContainerLowest: Color(0xFF0A100E),
    surfaceContainerLow: Color(0xFF111A16),
    surfaceContainer: Color(0xFF17211C),
    surfaceContainerHigh: Color(0xFF1E2B24),
    surfaceContainerHighest: Color(0xFF26352D),
    inverseSurface: Color(0xFFEEF3EE),
    onInverseSurface: Color(0xFF13201A),
    inversePrimary: Color(0xFF8A5A00),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
  );

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF8A5A00),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD7F0E2),
    onPrimaryContainer: Color(0xFF0B5133),
    secondary: Color(0xFF5B6A61),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFDCEBFA),
    onSecondaryContainer: Color(0xFF123B63),
    tertiary: Color(0xFF1D4ED8),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFFBE9BF),
    onTertiaryContainer: Color(0xFF6B4500),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFADAD5),
    onErrorContainer: Color(0xFF7A1812),
    surface: Color(0xFFEEF2EC),
    onSurface: Color(0xFF13201A),
    onSurfaceVariant: Color(0xFF5B6A61),
    outline: Color(0xFF7A8A80),
    outlineVariant: Color(0xFFD9E1D6),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF7F9F5),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerHigh: Color(0xFFF4F7F2),
    surfaceContainerHighest: Color(0xFFE6ECE3),
    inverseSurface: Color(0xFF13201A),
    onInverseSurface: Color(0xFFEEF3EE),
    inversePrimary: Color(0xFFF5B73D),
    shadow: Color(0xFF14281E),
    scrim: Color(0xFF000000),
  );

  static ThemeData light() => _build(_lightScheme);
  static ThemeData dark() => _build(_darkScheme);

  static ThemeData _build(ColorScheme s) {
    final dark = s.brightness == Brightness.dark;
    final cardShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radiusLarge),
      side: BorderSide(color: s.outlineVariant),
    );
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: s,
      scaffoldBackgroundColor: s.surface,
    );
    final text = base.textTheme.copyWith(
      headlineSmall: base.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
    return base.copyWith(
      textTheme: text,
      dividerTheme: DividerThemeData(color: s.outlineVariant, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: s.surface,
        foregroundColor: s.onSurface,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge?.copyWith(color: s.onSurface),
      ),
      cardTheme: CardThemeData(
        color: s.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: dark ? 0 : 1,
        shadowColor: s.shadow.withValues(alpha: 0.12),
        shape: cardShape,
        margin: EdgeInsets.zero,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: s.onSurfaceVariant,
        minVerticalPadding: space2,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: s.surfaceContainer,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: space4,
          vertical: space3,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          borderSide: BorderSide(color: s.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          borderSide: BorderSide(color: s.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          borderSide: BorderSide(color: s.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          borderSide: BorderSide(color: s.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          borderSide: BorderSide(color: s.error, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, touchMin),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
          textStyle: text.titleMedium,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(64, touchMin),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, touchMin),
          side: BorderSide(color: s.outline, width: buttonBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(64, touchMin),
          foregroundColor: s.primary,
          // Every text button is an action, so each shows its shape.
          side: BorderSide(color: s.outline, width: buttonBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: s.primary,
        foregroundColor: s.onPrimary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
        ),
      ),
      chipTheme: ChipThemeData(
        side: BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSmall + 2),
        ),
        labelStyle: text.labelLarge,
        selectedColor: s.primary.withValues(alpha: 0.18),
        checkmarkColor: s.primary,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 68,
        backgroundColor: dark ? s.surfaceContainerLow : s.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: dark
            ? const Color(0xFF3A2F12)
            : const Color(0xFFFBE9BF),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? (dark ? s.primary : const Color(0xFF6B4500))
                : s.onSurfaceVariant,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => text.labelMedium?.copyWith(
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? (dark ? s.primary : const Color(0xFF6B4500))
                : s.onSurfaceVariant,
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: s.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSheet),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: s.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radiusSheet),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: s.primary,
        linearTrackColor: s.surfaceContainerHighest,
        circularTrackColor: s.surfaceContainerHighest,
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          minimumSize: const Size(0, touchMin),
          selectedBackgroundColor: s.primary.withValues(alpha: 0.18),
          selectedForegroundColor: s.primary,
        ),
      ),
    );
  }
}
