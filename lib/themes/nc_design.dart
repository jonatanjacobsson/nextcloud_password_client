// Flutter imports:
import 'package:flutter/material.dart';

/// Nextcloud design system tokens and theme builder.
///
/// Values follow the Nextcloud server design guidelines
/// (https://docs.nextcloud.com/server/latest/developer_manual/design/)
/// and the exact CSS custom properties computed by
/// nextcloud/server apps/theming (DefaultTheme/DarkTheme) and
/// nextcloud-libraries/nextcloud-vue.
class NcDimens {
  NcDimens._();

  /// --header-height
  static const double headerHeight = 50;

  /// --navigation-width
  static const double navigationWidth = 300;

  /// --default-clickable-area: standard element height (buttons, inputs,
  /// nav rows) since NC28.
  static const double elementHeight = 34;

  /// --clickable-area-large
  static const double elementHeightLarge = 48;

  /// Two line content list rows.
  static const double listRowHeight = 52;

  /// --border-radius-small (chips, small elements)
  static const double radiusSmall = 4;

  /// --border-radius-element (buttons, inputs, nav and list items)
  static const double radiusElement = 8;

  /// --border-radius-container (action menus, popovers, dialogs)
  static const double radiusContainer = 12;

  /// --border-radius-container-large (body container, big modals)
  static const double radiusContainerLarge = 16;

  /// --border-radius-pill
  static const double radiusPill = 100;

  /// --default-grid-baseline: all spacing is a multiple of this.
  static const double baseline = 4;

  /// Margin of the floating body container below the header.
  static const double bodyContainerMargin = 8;

  /// --sidebar-min-width / --sidebar-max-width
  static const double sidebarMinWidth = 300;
  static const double sidebarMaxWidth = 500;

  /// --default-font-size / --font-size-small
  static const double fontSize = 15;
  static const double fontSizeSmall = 13;
}

/// A resolved set of Nextcloud color tokens for one brightness.
class NcColors {
  final Brightness brightness;

  /// --color-background-plain: the theming color behind the floating body
  /// container and the header bar.
  final Color backgroundPlain;

  /// Text/icons placed on [backgroundPlain] (header content).
  final Color backgroundPlainText;

  /// --color-primary-element: interactive primary (buttons, active states).
  final Color primaryElement;

  /// --color-primary-element-hover
  final Color primaryElementHover;

  /// --color-primary-element-text
  final Color primaryElementText;

  /// --color-primary-element-light
  final Color primaryLight;

  /// --color-primary-element-light-hover
  final Color primaryLightHover;

  /// --color-primary-element-light-text
  final Color primaryLightText;

  /// --color-main-background
  final Color mainBackground;

  /// --color-background-hover
  final Color backgroundHover;

  /// --color-background-dark
  final Color backgroundDark;

  /// --color-background-darker
  final Color backgroundDarker;

  /// --color-main-text
  final Color mainText;

  /// --color-text-maxcontrast (secondary text)
  final Color textMaxcontrast;

  /// --color-border
  final Color border;

  /// --color-border-maxcontrast (input borders)
  final Color borderMaxcontrast;

  /// --color-element-error
  final Color error;

  /// --color-element-success
  final Color success;

  /// --color-element-warning
  final Color warning;

  /// --color-favorite
  final Color favorite;

  const NcColors({
    required this.brightness,
    required this.backgroundPlain,
    required this.backgroundPlainText,
    required this.primaryElement,
    required this.primaryElementHover,
    required this.primaryElementText,
    required this.primaryLight,
    required this.primaryLightHover,
    required this.primaryLightText,
    required this.mainBackground,
    required this.backgroundHover,
    required this.backgroundDark,
    required this.backgroundDarker,
    required this.mainText,
    required this.textMaxcontrast,
    required this.border,
    required this.borderMaxcontrast,
    required this.error,
    required this.success,
    required this.warning,
    required this.favorite,
  });

  /// Convenience alias used by branded surfaces.
  Color get primary => primaryElement;
  Color get primaryText => primaryElementText;

  /// The Nextcloud server default theming color (NC30+).
  static const Color nextcloudBlue = Color(0xFF00679E);

  factory NcColors.light({Color plain = nextcloudBlue}) {
    bool customPlain = plain != nextcloudBlue;

    return NcColors(
      brightness: Brightness.light,
      backgroundPlain: plain,
      backgroundPlainText: _contrastText(plain),
      primaryElement: plain,
      primaryElementHover:
          customPlain ? _shiftLightness(plain, 0.75) : const Color(0xFF00507A),
      primaryElementText: _contrastText(plain),
      primaryLight: customPlain
          ? _blend(plain, Colors.white, 0.90)
          : const Color(0xFFE6F0F5),
      primaryLightHover: customPlain
          ? _blend(plain, Colors.white, 0.82)
          : const Color(0xFFDAE4E9),
      primaryLightText: customPlain
          ? _shiftLightness(plain, 0.35)
          : const Color(0xFF00293F),
      mainBackground: const Color(0xFFFFFFFF),
      backgroundHover: const Color(0xFFF5F5F5),
      backgroundDark: const Color(0xFFEDEDED),
      backgroundDarker: const Color(0xFFDBDBDB),
      mainText: const Color(0xFF222222),
      textMaxcontrast: const Color(0xFF6B6B6B),
      border: const Color(0xFFEDEDED),
      borderMaxcontrast: const Color(0xFF7D7D7D),
      error: const Color(0xFFC90000),
      success: const Color(0xFF099F05),
      warning: const Color(0xFFBF7900),
      favorite: const Color(0xFFA37200),
    );
  }

  factory NcColors.dark({Color plain = nextcloudBlue}) {
    bool customPlain = plain != nextcloudBlue;

    // In the dark theme Nextcloud contrast-boosts the interactive primary
    // (#00679E -> #0091F2) which then needs black text.
    Color element =
        customPlain ? _boostForDark(plain) : const Color(0xFF0091F2);

    return NcColors(
      brightness: Brightness.dark,
      backgroundPlain: plain,
      backgroundPlainText: _contrastText(plain),
      primaryElement: element,
      primaryElementHover: customPlain
          ? _shiftLightness(element, 1.15)
          : const Color(0xFF17A2FF),
      primaryElementText: _contrastText(element),
      primaryLight: customPlain
          ? _blend(plain, const Color(0xFF171717), 0.85)
          : const Color(0xFF15232D),
      primaryLightHover: customPlain
          ? _blend(plain, const Color(0xFF171717), 0.75)
          : const Color(0xFF212E38),
      primaryLightText: customPlain
          ? _blend(element, Colors.white, 0.45)
          : const Color(0xFF99C2D8),
      mainBackground: const Color(0xFF171717),
      backgroundHover: const Color(0xFF212121),
      backgroundDark: const Color(0xFF292929),
      backgroundDarker: const Color(0xFF3B3B3B),
      mainText: const Color(0xFFEBEBEB),
      textMaxcontrast: const Color(0xFF999999),
      border: const Color(0xFF292929),
      borderMaxcontrast: const Color(0xFF7D7D7D),
      error: const Color(0xFFFF5050),
      success: const Color(0xFF40A330),
      warning: const Color(0xFFFFCC00),
      favorite: const Color(0xFFFFDE00),
    );
  }

  /// White or black, whichever contrasts better with [background].
  static Color _contrastText(Color background) {
    return ThemeData.estimateBrightnessForColor(background) == Brightness.dark
        ? Colors.white
        : Colors.black;
  }

  /// Multiplies the HSL lightness of [color].
  static Color _shiftLightness(Color color, double factor) {
    HSLColor hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness * factor).clamp(0.0, 1.0))
        .toColor();
  }

  /// Blends [color] into [background] ([amount] = share of background).
  static Color _blend(Color color, Color background, double amount) {
    return Color.lerp(color, background, amount)!;
  }

  /// Lightens a custom primary until it reads well on a dark background.
  static Color _boostForDark(Color color) {
    HSLColor hsl = HSLColor.fromColor(color);
    return hsl.withLightness(hsl.lightness.clamp(0.45, 1.0)).toColor();
  }
}

/// Exposes the Nextcloud color tokens through the [ThemeData] extension
/// mechanism so widgets can do `context.ncColors`.
class NcTheme extends ThemeExtension<NcTheme> {
  final NcColors colors;

  const NcTheme(this.colors);

  @override
  NcTheme copyWith({NcColors? colors}) => NcTheme(colors ?? this.colors);

  @override
  NcTheme lerp(ThemeExtension<NcTheme>? other, double t) =>
      t < 0.5 ? this : (other as NcTheme? ?? this);
}

extension NcThemeContext on BuildContext {
  NcColors get ncColors =>
      Theme.of(this).extension<NcTheme>()?.colors ?? NcColors.light();
}

/// Builds the complete Nextcloud [ThemeData] for one brightness.
ThemeData buildNcTheme(Brightness brightness, {Color? serverPrimary}) {
  final NcColors nc = brightness == Brightness.light
      ? NcColors.light(plain: serverPrimary ?? NcColors.nextcloudBlue)
      : NcColors.dark(plain: serverPrimary ?? NcColors.nextcloudBlue);

  final ColorScheme colorScheme = ColorScheme(
    brightness: brightness,
    primary: nc.primaryElement,
    onPrimary: nc.primaryElementText,
    secondary: nc.primaryElement,
    onSecondary: nc.primaryElementText,
    error: nc.error,
    onError: Colors.white,
    surface: nc.mainBackground,
    onSurface: nc.mainText,
    surfaceContainerHighest: nc.backgroundDark,
    outline: nc.borderMaxcontrast,
    outlineVariant: nc.border,
  );

  final TextTheme textTheme = TextTheme(
    headlineMedium: TextStyle(
        fontSize: 21, fontWeight: FontWeight.w600, color: nc.mainText),
    titleLarge: TextStyle(
        fontSize: 20, fontWeight: FontWeight.w600, color: nc.mainText),
    titleMedium: TextStyle(
        fontSize: NcDimens.fontSize,
        fontWeight: FontWeight.w600,
        color: nc.mainText),
    bodyLarge: TextStyle(fontSize: NcDimens.fontSize, color: nc.mainText),
    bodyMedium: TextStyle(fontSize: NcDimens.fontSize, color: nc.mainText),
    bodySmall: TextStyle(
        fontSize: NcDimens.fontSizeSmall, color: nc.textMaxcontrast),
    labelLarge: TextStyle(
        fontSize: NcDimens.fontSize,
        fontWeight: FontWeight.w500,
        color: nc.mainText),
  );

  OutlineInputBorder inputBorder(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(NcDimens.radiusElement),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  final RoundedRectangleBorder elementShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(NcDimens.radiusElement),
  );

  const TextStyle buttonTextStyle =
      TextStyle(fontSize: NcDimens.fontSize, fontWeight: FontWeight.w500);

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: nc.mainBackground,
    canvasColor: nc.mainBackground,
    cardColor: nc.mainBackground,
    dividerColor: nc.border,
    hoverColor: nc.backgroundHover,
    focusColor: nc.primaryLight,
    highlightColor: nc.backgroundHover,
    splashFactory: NoSplash.splashFactory,
    fontFamily: 'Segoe UI',
    textTheme: textTheme,
    iconTheme: IconThemeData(color: nc.mainText, size: 20),
    extensions: <ThemeExtension<dynamic>>[NcTheme(nc)],
    appBarTheme: AppBarTheme(
      backgroundColor: nc.backgroundPlain,
      foregroundColor: nc.backgroundPlainText,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: nc.primaryElement,
        foregroundColor: nc.primaryElementText,
        disabledBackgroundColor: nc.backgroundDark,
        disabledForegroundColor: nc.textMaxcontrast,
        elevation: 0,
        minimumSize: const Size(NcDimens.elementHeight, NcDimens.elementHeight),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: elementShape,
        textStyle: buttonTextStyle,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: nc.primaryElement,
        foregroundColor: nc.primaryElementText,
        minimumSize: const Size(NcDimens.elementHeight, NcDimens.elementHeight),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: elementShape,
        textStyle: buttonTextStyle,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      // Nextcloud "secondary" button: primary-light background, no border.
      style: OutlinedButton.styleFrom(
        backgroundColor: nc.primaryLight,
        foregroundColor: nc.primaryLightText,
        side: BorderSide.none,
        minimumSize: const Size(NcDimens.elementHeight, NcDimens.elementHeight),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: elementShape,
        textStyle: buttonTextStyle,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      // Nextcloud "tertiary" button.
      style: TextButton.styleFrom(
        foregroundColor: nc.mainText,
        minimumSize: const Size(NcDimens.elementHeight, NcDimens.elementHeight),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: elementShape,
        textStyle: buttonTextStyle,
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: nc.mainText,
        hoverColor: nc.backgroundHover,
        shape: elementShape,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      border: inputBorder(nc.borderMaxcontrast, 1),
      enabledBorder: inputBorder(nc.borderMaxcontrast, 1),
      // Nextcloud focuses inputs with the main text color, not the primary.
      focusedBorder: inputBorder(nc.mainText, 2),
      errorBorder: inputBorder(nc.error, 1),
      focusedErrorBorder: inputBorder(nc.error, 2),
      labelStyle:
          TextStyle(color: nc.textMaxcontrast, fontSize: NcDimens.fontSize),
      hintStyle:
          TextStyle(color: nc.textMaxcontrast, fontSize: NcDimens.fontSize),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: nc.mainBackground,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(NcDimens.radiusContainer),
      ),
      titleTextStyle: textTheme.headlineMedium,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: nc.mainBackground,
      surfaceTintColor: Colors.transparent,
      elevation: 6,
      shadowColor: Colors.black.withValues(alpha: 0.4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(NcDimens.radiusContainer),
      ),
      textStyle: textTheme.bodyMedium,
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? nc.primaryElement
              : Colors.transparent),
      checkColor: WidgetStateProperty.all(nc.primaryElementText),
      side: BorderSide(color: nc.borderMaxcontrast, width: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(NcDimens.radiusSmall),
      ),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: nc.primaryElement,
      inactiveTrackColor: nc.backgroundDark,
      thumbColor: nc.primaryElement,
      overlayColor: nc.primaryLight,
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: nc.mainText,
      unselectedLabelColor: nc.textMaxcontrast,
      indicatorColor: nc.primaryElement,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: nc.border,
      labelStyle: const TextStyle(
          fontSize: NcDimens.fontSize, fontWeight: FontWeight.w500),
      unselectedLabelStyle: const TextStyle(fontSize: NcDimens.fontSize),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: brightness == Brightness.light
            ? const Color(0xFF222222)
            : const Color(0xFFEBEBEB),
        borderRadius: BorderRadius.circular(NcDimens.radiusSmall),
      ),
      textStyle: TextStyle(
        color: brightness == Brightness.light ? Colors.white : Colors.black,
        fontSize: 12,
      ),
    ),
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(
          nc.borderMaxcontrast.withValues(alpha: 0.6)),
      radius: const Radius.circular(NcDimens.radiusPill),
      thickness: WidgetStateProperty.all(6),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: nc.primaryElement,
      linearTrackColor: nc.backgroundDark,
      circularTrackColor: nc.backgroundDark,
    ),
    listTileTheme: ListTileThemeData(
      shape: elementShape,
      iconColor: nc.mainText,
      textColor: nc.mainText,
      dense: true,
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: textTheme.bodyMedium,
    ),
  );
}
