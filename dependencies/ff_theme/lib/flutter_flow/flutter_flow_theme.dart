// ignore_for_file: overridden_fields, annotate_overrides

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:shared_preferences/shared_preferences.dart';

const kThemeModeKey = '__theme_mode__';

SharedPreferences? _prefs;

abstract class FlutterFlowTheme {
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();

  static ThemeMode get themeMode {
    final darkMode = _prefs?.getBool(kThemeModeKey);
    return darkMode == null
        ? ThemeMode.system
        : darkMode
            ? ThemeMode.dark
            : ThemeMode.light;
  }

  static void saveThemeMode(ThemeMode mode) => mode == ThemeMode.system
      ? _prefs?.remove(kThemeModeKey)
      : _prefs?.setBool(kThemeModeKey, mode == ThemeMode.dark);

  static FlutterFlowTheme of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkModeTheme()
        : LightModeTheme();
  }

  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary;
  late Color secondary;
  late Color tertiary;
  late Color alternate;
  late Color primaryText;
  late Color secondaryText;
  late Color primaryBackground;
  late Color secondaryBackground;
  late Color accent1;
  late Color accent2;
  late Color accent3;
  late Color accent4;
  late Color success;
  late Color warning;
  late Color error;
  late Color info;

  late Color icon;
  late Color iconSecondary;
  late Color gray300;
  late Color textPrimary;
  late Color iconPrimary;
  late Color gray400;
  late Color colorsBlue;
  late Color labelsPrimary;
  late Color labelsTertiary;
  late Color textSecondary;
  late Color cardBg;
  late Color gray50;
  late Color badgeGreen;
  late Color grey200;
  late Color iconInactive;
  late Color buttonPrimary1;
  late Color buttonPrimary2;
  late Color infoSecondary;
  late Color successText;
  late Color warningText;
  late Color errorText;
  late Color buttonColorBorderDisabled;
  late Color buttonColorBorderEnabled;
  late Color buttonPrimaryColorEnabled;
  late Color buttonSecondaryColorEnabled;
  late Color buttonPrimaryDisabled;
  late Color buttonSecondaryDisabled;
  late Color strokeSecondary;
  late Color strokeTertiary;
  late Color buttonTertiaryColor;
  late Color buttonTextSecondary;
  late Color iconTertiaryColor;
  late Color iconSecondaryColor;
  late Color progressAvoid;
  late Color progressAvoidLight;
  late Color progressLightOrange;
  late Color iconDisabled;
  late Color gray800;
  late Color barBg;
  late Color textColorGray;
  late Color iconColorDarkGray;
  late Color bGGradientTop2;
  late Color bGGradientBottom2;
  late Color infoPrimary;
  late Color accentPrimary;
  late Color bGCardPrimary1;
  late Color bGCardPrimary2;
  late Color bGSubcardPrimary;
  late Color strokePrimary;
  late Color bGFrameGradientTop;
  late Color bGFrameGradientBottom;
  late Color bGPopupGradientTop;
  late Color bGPopupGradientBottom;
  late Color bGPrimary;
  late Color buttonSecondary;
  late Color bGGradientTop1;
  late Color dropShadowS2;
  late Color dropShadowM;
  late Color bGBlur;
  late Color stoneIconColor;
  late Color strokeWhite;
  late Color textTertiary;
  late Color gray100;
  late Color bGBlur1;
  late Color bGBlur2;
  late Color archiveOrange;
  late Color strokeErrorPrimary;
  late Color textDisabled;
  late Color gray500;
  late Color pageGradientTop;
  late Color pageGradientBottom;
  late Color iconButtonBG;
  late Color iconButtonOutline;
  late Color popupBGTop;
  late Color popupBGBottom;
  late Color cardGradient1;
  late Color cardGradient2;
  late Color buttonSecondaryDefault;
  late Color streakIconContainer;
  late Color streakicon;
  late Color inactiveProgressbar;
  late Color iconPlaceholder;
  late Color dropShadowXs;
  late Color bgGradientframeTop100;
  late Color bgGradientframeBottom100;
  late Color strokeButtonSecondary;
  late Color buttonPrimaryDefault;
  late Color buttonPrimaryDefault2;
  late Color checkboxStroke;
  late Color bGGradientTop;
  late Color bGGradientBottom;
  late Color strokeCardPrimary;
  late Color statCardTop;
  late Color statCardBottom;
  late Color subcard;
  late Color aITextGradientLeft;
  late Color aITextGradientRight;
  late Color bGCardSubcard1;
  late Color weekItemSelected;
  late Color primaryIcon;
  late Color bGTop;
  late Color bGBottom;
  late Color customColor1;
  late Color customColor2;
  late Color iconTertiary;
  late Color checkboxTest;
  late Color testTextColor;
  late Color trackDashboardCardGradient1;
  late Color trackDashboardCardGradient2;
  late Color lWBGTop;
  late Color lWBGBottom;
  late Color lWPrimaryText;
  late Color lWSecondaryText;
  late Color lWCardGradient1;
  late Color lWCardGradient2;
  late Color gradientAI0;
  late Color gradientAI100;
  late Color progressBarNotActive;
  late Color gray200;
  late Color bGCardDark;
  late Color strokePrimarySolid;
  late Color dropShadowS1;
  late Color grayWhite;
  late Color red500;
  late Color gray950;
  late Color graphGreen200;
  late Color graphGreen400;
  late Color linearGradient0;
  late Color graphsPurple0;
  late Color graphsPurple100;
  late Color green350;
  late Color orange350;
  late Color badgeOrange;
  late Color green300;
  late Color red400;
  late Color amber300;
  late Color foodBgGradientPopupTop;
  late Color foodBgGradientPopupBottom;
  late Color bgWeekItemIcon;
  late Color grayBlack;
  late Color textWhite;
  late Color iconDarkColor;
  late Color graphDarkBlue0;
  late Color graphDarkBlue100;
  late Color dividerColor;
  late Color iconWhite;
  late Color red350;
  late Color graphBlueLinearGradient0;
  late Color graphBlueLinearGradient100;
  late Color foodGraphsDarkBlue100;
  late Color buttonTertiaryDefault;
  late Color iconDisabledAlt;
  late Color blue100;
  late Color graphsWhite0;
  late Color graphsWhite70;
  late Color graphsWhite100;
  late Color graphsEmptyState100;
  late Color graphGreenLinear700;
  late Color shadowInnerXs;

  FFDesignTokens get designToken => FFDesignTokens(this);

  @Deprecated('Use displaySmallFamily instead')
  String get title1Family => displaySmallFamily;
  @Deprecated('Use displaySmall instead')
  TextStyle get title1 => typography.displaySmall;
  @Deprecated('Use headlineMediumFamily instead')
  String get title2Family => typography.headlineMediumFamily;
  @Deprecated('Use headlineMedium instead')
  TextStyle get title2 => typography.headlineMedium;
  @Deprecated('Use headlineSmallFamily instead')
  String get title3Family => typography.headlineSmallFamily;
  @Deprecated('Use headlineSmall instead')
  TextStyle get title3 => typography.headlineSmall;
  @Deprecated('Use titleMediumFamily instead')
  String get subtitle1Family => typography.titleMediumFamily;
  @Deprecated('Use titleMedium instead')
  TextStyle get subtitle1 => typography.titleMedium;
  @Deprecated('Use titleSmallFamily instead')
  String get subtitle2Family => typography.titleSmallFamily;
  @Deprecated('Use titleSmall instead')
  TextStyle get subtitle2 => typography.titleSmall;
  @Deprecated('Use bodyMediumFamily instead')
  String get bodyText1Family => typography.bodyMediumFamily;
  @Deprecated('Use bodyMedium instead')
  TextStyle get bodyText1 => typography.bodyMedium;
  @Deprecated('Use bodySmallFamily instead')
  String get bodyText2Family => typography.bodySmallFamily;
  @Deprecated('Use bodySmall instead')
  TextStyle get bodyText2 => typography.bodySmall;

  String get displayLargeFamily => typography.displayLargeFamily;
  bool get displayLargeIsCustom => typography.displayLargeIsCustom;
  TextStyle get displayLarge => typography.displayLarge;
  String get displayMediumFamily => typography.displayMediumFamily;
  bool get displayMediumIsCustom => typography.displayMediumIsCustom;
  TextStyle get displayMedium => typography.displayMedium;
  String get displaySmallFamily => typography.displaySmallFamily;
  bool get displaySmallIsCustom => typography.displaySmallIsCustom;
  TextStyle get displaySmall => typography.displaySmall;
  String get headlineLargeFamily => typography.headlineLargeFamily;
  bool get headlineLargeIsCustom => typography.headlineLargeIsCustom;
  TextStyle get headlineLarge => typography.headlineLarge;
  String get headlineMediumFamily => typography.headlineMediumFamily;
  bool get headlineMediumIsCustom => typography.headlineMediumIsCustom;
  TextStyle get headlineMedium => typography.headlineMedium;
  String get headlineSmallFamily => typography.headlineSmallFamily;
  bool get headlineSmallIsCustom => typography.headlineSmallIsCustom;
  TextStyle get headlineSmall => typography.headlineSmall;
  String get titleLargeFamily => typography.titleLargeFamily;
  bool get titleLargeIsCustom => typography.titleLargeIsCustom;
  TextStyle get titleLarge => typography.titleLarge;
  String get titleMediumFamily => typography.titleMediumFamily;
  bool get titleMediumIsCustom => typography.titleMediumIsCustom;
  TextStyle get titleMedium => typography.titleMedium;
  String get titleSmallFamily => typography.titleSmallFamily;
  bool get titleSmallIsCustom => typography.titleSmallIsCustom;
  TextStyle get titleSmall => typography.titleSmall;
  String get labelLargeFamily => typography.labelLargeFamily;
  bool get labelLargeIsCustom => typography.labelLargeIsCustom;
  TextStyle get labelLarge => typography.labelLarge;
  String get labelMediumFamily => typography.labelMediumFamily;
  bool get labelMediumIsCustom => typography.labelMediumIsCustom;
  TextStyle get labelMedium => typography.labelMedium;
  String get labelSmallFamily => typography.labelSmallFamily;
  bool get labelSmallIsCustom => typography.labelSmallIsCustom;
  TextStyle get labelSmall => typography.labelSmall;
  String get bodyLargeFamily => typography.bodyLargeFamily;
  bool get bodyLargeIsCustom => typography.bodyLargeIsCustom;
  TextStyle get bodyLarge => typography.bodyLarge;
  String get bodyMediumFamily => typography.bodyMediumFamily;
  bool get bodyMediumIsCustom => typography.bodyMediumIsCustom;
  TextStyle get bodyMedium => typography.bodyMedium;
  String get bodySmallFamily => typography.bodySmallFamily;
  bool get bodySmallIsCustom => typography.bodySmallIsCustom;
  TextStyle get bodySmall => typography.bodySmall;
  String get customTextStyle1Family => typography.customTextStyle1Family;
  TextStyle get customTextStyle1 => typography.customTextStyle1;
  String get customTextStyle2Family => typography.customTextStyle2Family;
  TextStyle get customTextStyle2 => typography.customTextStyle2;
  String get customTextStyle3Family => typography.customTextStyle3Family;
  TextStyle get customTextStyle3 => typography.customTextStyle3;
  String get customTextStyle4Family => typography.customTextStyle4Family;
  TextStyle get customTextStyle4 => typography.customTextStyle4;

  Typography get typography => ThemeTypography(this);
}

class LightModeTheme extends FlutterFlowTheme {
  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary = const Color(0xFF4B39EF);
  late Color secondary = const Color(0xFF39D2C0);
  late Color tertiary = const Color(0xFFEE8B60);
  late Color alternate = const Color(0xFFE0E3E7);
  late Color primaryText = const Color(0xFF182248);
  late Color secondaryText = const Color(0xFF607495);
  late Color primaryBackground = const Color(0xFFF1F4F8);
  late Color secondaryBackground = const Color(0xFFFFFFFF);
  late Color accent1 = const Color(0x4C4B39EF);
  late Color accent2 = const Color(0x4D39D2C0);
  late Color accent3 = const Color(0x4DEE8B60);
  late Color accent4 = const Color(0xCCFFFFFF);
  late Color success = const Color(0xFF0E8345);
  late Color warning = const Color(0xFFF9CF58);
  late Color error = const Color(0xFFFF5963);
  late Color info = const Color(0xFFFFFFFF);

  late Color icon = const Color(0xFFAFC7D9);
  late Color iconSecondary = const Color(0xFF6C85A4);
  late Color gray300 = const Color(0xFFC5D6E1);
  late Color textPrimary = const Color(0xFF182248);
  late Color iconPrimary = const Color(0xFF455163);
  late Color gray400 = const Color(0xFFAFC7D9);
  late Color colorsBlue = const Color(0xFF007AFF);
  late Color labelsPrimary = const Color(0xFF000000);
  late Color labelsTertiary = const Color(0x4C3C3C43);
  late Color textSecondary = const Color(0xFF6C85A4);
  late Color cardBg = const Color(0x9AFFFFFF);
  late Color gray50 = const Color(0xFFF5F7F9);
  late Color badgeGreen = const Color(0xFF4DB54E);
  late Color grey200 = const Color(0xFFDAE5ED);
  late Color iconInactive = const Color(0xFFAFC7D9);
  late Color buttonPrimary1 = const Color(0xFF068BEE);
  late Color buttonPrimary2 = const Color(0xFF6DAAFB);
  late Color infoSecondary = const Color(0xFF276EF1);
  late Color successText = const Color(0xFF0E8345);
  late Color warningText = const Color(0xFFFC823A);
  late Color errorText = const Color(0xFFDE1135);
  late Color buttonColorBorderDisabled = const Color(0xFFDAE5ED);
  late Color buttonColorBorderEnabled = const Color(0xFFC5D6E1);
  late Color buttonPrimaryColorEnabled = const Color(0xFF13A8DE);
  late Color buttonSecondaryColorEnabled = const Color(0xFF5380CC);
  late Color buttonPrimaryDisabled = const Color(0xFF6DAAFB);
  late Color buttonSecondaryDisabled = const Color(0xFF068BEE);
  late Color strokeSecondary = const Color(0x1AFFFFFF);
  late Color strokeTertiary = const Color(0xFFE8EDF1);
  late Color buttonTertiaryColor = const Color(0xFFF3F7FF);
  late Color buttonTextSecondary = const Color(0xFF607495);
  late Color iconTertiaryColor = const Color(0xFFAFC7D9);
  late Color iconSecondaryColor = const Color(0xFF6C85A4);
  late Color progressAvoid = const Color(0xFFED5165);
  late Color progressAvoidLight = const Color(0xFFFFA3AF);
  late Color progressLightOrange = const Color(0xFFFFC5A3);
  late Color iconDisabled = const Color(0xFFC5D6E1);
  late Color gray800 = const Color(0xFF52617B);
  late Color barBg = const Color(0xFFDAE5ED);
  late Color textColorGray = const Color(0xFF7F828B);
  late Color iconColorDarkGray = const Color(0xFF383A41);
  late Color bGGradientTop2 = const Color(0xFFDEE9FE);
  late Color bGGradientBottom2 = const Color(0xFFCDEEF3);
  late Color infoPrimary = const Color(0xFF276EF1);
  late Color accentPrimary = const Color(0xFFA964F7);
  late Color bGCardPrimary1 = const Color(0xFFFFFFFF);
  late Color bGCardPrimary2 = const Color(0xFFFFFFFF);
  late Color bGSubcardPrimary = const Color(0x33FFFFFF);
  late Color strokePrimary = const Color(0x4CFFFFFF);
  late Color bGFrameGradientTop = const Color(0x7FFFFFFF);
  late Color bGFrameGradientBottom = const Color(0x00FFFFFF);
  late Color bGPopupGradientTop = const Color(0xFFFFFFFF);
  late Color bGPopupGradientBottom = const Color(0xFFF3F7FF);
  late Color bGPrimary = const Color(0xFFFFFFFF);
  late Color buttonSecondary = const Color(0xFFFFFFFF);
  late Color bGGradientTop1 = const Color(0x00F5F7F9);
  late Color dropShadowS2 = const Color(0xB3DAE5ED);
  late Color dropShadowM = const Color(0x0E000000);
  late Color bGBlur = const Color(0x66DADDE2);
  late Color stoneIconColor = const Color(0xFF343330);
  late Color strokeWhite = const Color(0xFFFFFFFF);
  late Color textTertiary = const Color(0xFFAFC7D9);
  late Color gray100 = const Color(0xFFE8EDF1);
  late Color bGBlur1 = const Color(0x00C5D6E1);
  late Color bGBlur2 = const Color(0x67C5D6E1);
  late Color archiveOrange = const Color(0xFFFF7E33);
  late Color strokeErrorPrimary = const Color(0xFFF83446);
  late Color textDisabled = const Color(0xFFAFC7D9);
  late Color gray500 = const Color(0xFF7E98B3);
  late Color pageGradientTop = const Color(0xFFDEE9FE);
  late Color pageGradientBottom = const Color(0xFFCDEEF3);
  late Color iconButtonBG = const Color(0xFFFFFFFF);
  late Color iconButtonOutline = const Color(0x1E8AA1BF);
  late Color popupBGTop = const Color(0xFFFFFFFF);
  late Color popupBGBottom = const Color(0x00FFFFFF);
  late Color cardGradient1 = const Color(0xFFFFFFFF);
  late Color cardGradient2 = const Color(0xFFFFFFFF);
  late Color buttonSecondaryDefault = const Color(0xFFFFFFFF);
  late Color streakIconContainer = const Color(0xFFA9C9FF);
  late Color streakicon = const Color(0xFF175BCC);
  late Color inactiveProgressbar = const Color(0xFFDAE5ED);
  late Color iconPlaceholder = const Color(0xFFAFC7D9);
  late Color dropShadowXs = const Color(0x40FFFFFF);
  late Color bgGradientframeTop100 = const Color(0x80FFFFFF);
  late Color bgGradientframeBottom100 = const Color(0x00FFFFFF);
  late Color strokeButtonSecondary = const Color(0x1F8AA1BF);
  late Color buttonPrimaryDefault = const Color(0xFF068BEE);
  late Color buttonPrimaryDefault2 = const Color(0xFF6DAAFB);
  late Color checkboxStroke = const Color(0xFFC5D6E1);
  late Color bGGradientTop = const Color(0xFFDEE9FE);
  late Color bGGradientBottom = const Color(0xFFCDEEF3);
  late Color strokeCardPrimary = const Color(0x1AFFFFFF);
  late Color statCardTop = const Color(0xFFFFFFFF);
  late Color statCardBottom = const Color(0x00FFFFFF);
  late Color subcard = const Color(0x34FFFFFF);
  late Color aITextGradientLeft = const Color(0xFFAF4DBC);
  late Color aITextGradientRight = const Color(0xFFFFD182);
  late Color bGCardSubcard1 = const Color(0xFFE4F0FA);
  late Color weekItemSelected = const Color(0xFFC5D6E1);
  late Color primaryIcon = const Color(0xFF455163);
  late Color bGTop = const Color(0xFFDEE9FE);
  late Color bGBottom = const Color(0xFFCDEEF3);
  late Color customColor1 = const Color(0xFFA980A7);
  late Color customColor2 = const Color(0xFF0A93F1);
  late Color iconTertiary = const Color(0xFFAFC7D9);
  late Color checkboxTest = const Color(0xFF6B6238);
  late Color testTextColor = const Color(0xFFF3F7FF);
  late Color trackDashboardCardGradient1 = const Color(0xFFFFFFFF);
  late Color trackDashboardCardGradient2 = const Color(0xFFFFFFFF);
  late Color lWBGTop = const Color(0xFF030303);
  late Color lWBGBottom = const Color(0x277D6252);
  late Color lWPrimaryText = const Color(0xFFFFFFFF);
  late Color lWSecondaryText = const Color(0x99FFFFFF);
  late Color lWCardGradient1 = const Color(0xFF3F2B27);
  late Color lWCardGradient2 = const Color(0xFF282522);
  late Color gradientAI0 = const Color(0xFFAF4DBC);
  late Color gradientAI100 = const Color(0xFFFFD182);
  late Color progressBarNotActive = const Color(0x1AFFFFFF);
  late Color gray200 = const Color(0xFFDAE5ED);
  late Color bGCardDark = const Color(0x98000000);
  late Color strokePrimarySolid = const Color(0xFF455163);
  late Color dropShadowS1 = const Color(0x4DFFFFFF);
  late Color grayWhite = const Color(0xFFFFFFFF);
  late Color red500 = const Color(0xFFF83446);
  late Color gray950 = const Color(0xFF2D333E);
  late Color graphGreen200 = const Color(0xFFB1EAC2);
  late Color graphGreen400 = const Color(0xFF06C167);
  late Color linearGradient0 = const Color(0xFFEBCE87);
  late Color graphsPurple0 = const Color(0xFF8353BE);
  late Color graphsPurple100 = const Color(0xFF551F97);
  late Color green350 = const Color(0xFFDAE5ED);
  late Color orange350 = const Color(0xFFDAE5ED);
  late Color badgeOrange = const Color(0xFFFC823A);
  late Color green300 = const Color(0xFF7FD99A);
  late Color red400 = const Color(0xFFFC7F79);
  late Color amber300 = const Color(0xFFFFB749);
  late Color foodBgGradientPopupTop = const Color(0xFFFFFFFF);
  late Color foodBgGradientPopupBottom = const Color(0xFFF3F7FF);
  late Color bgWeekItemIcon = const Color(0xFFF5F7F9);
  late Color grayBlack = const Color(0x33FFFFFF);
  late Color textWhite = const Color(0xFFFFFFFF);
  late Color iconDarkColor = const Color(0xFFFFFFFF);
  late Color graphDarkBlue0 = const Color(0x9A0D2155);
  late Color graphDarkBlue100 = const Color(0xFF0D2155);
  late Color dividerColor = const Color(0xFFDAE5ED);
  late Color iconWhite = const Color(0xFFFFFFFF);
  late Color red350 = const Color(0xFFDAE5ED);
  late Color graphBlueLinearGradient0 = const Color(0xFF068BEE);
  late Color graphBlueLinearGradient100 = const Color(0xFF175BCC);
  late Color foodGraphsDarkBlue100 = const Color(0xFF182248);
  late Color buttonTertiaryDefault = const Color(0xFFF3F7FF);
  late Color iconDisabledAlt = const Color(0xFFC5D6E1);
  late Color blue100 = const Color(0xFFDEE9FE);
  late Color graphsWhite0 = const Color(0x00FFFFFF);
  late Color graphsWhite70 = const Color(0x40FFFFFF);
  late Color graphsWhite100 = const Color(0x1AFFFFFF);
  late Color graphsEmptyState100 = const Color(0xFFE8EDF1);
  late Color graphGreenLinear700 = const Color(0xFF166C3B);
  late Color shadowInnerXs = const Color(0x336C85A4);
}

abstract class Typography {
  String get displayLargeFamily;
  bool get displayLargeIsCustom;
  TextStyle get displayLarge;
  String get displayMediumFamily;
  bool get displayMediumIsCustom;
  TextStyle get displayMedium;
  String get displaySmallFamily;
  bool get displaySmallIsCustom;
  TextStyle get displaySmall;
  String get headlineLargeFamily;
  bool get headlineLargeIsCustom;
  TextStyle get headlineLarge;
  String get headlineMediumFamily;
  bool get headlineMediumIsCustom;
  TextStyle get headlineMedium;
  String get headlineSmallFamily;
  bool get headlineSmallIsCustom;
  TextStyle get headlineSmall;
  String get titleLargeFamily;
  bool get titleLargeIsCustom;
  TextStyle get titleLarge;
  String get titleMediumFamily;
  bool get titleMediumIsCustom;
  TextStyle get titleMedium;
  String get titleSmallFamily;
  bool get titleSmallIsCustom;
  TextStyle get titleSmall;
  String get labelLargeFamily;
  bool get labelLargeIsCustom;
  TextStyle get labelLarge;
  String get labelMediumFamily;
  bool get labelMediumIsCustom;
  TextStyle get labelMedium;
  String get labelSmallFamily;
  bool get labelSmallIsCustom;
  TextStyle get labelSmall;
  String get bodyLargeFamily;
  bool get bodyLargeIsCustom;
  TextStyle get bodyLarge;
  String get bodyMediumFamily;
  bool get bodyMediumIsCustom;
  TextStyle get bodyMedium;
  String get bodySmallFamily;
  bool get bodySmallIsCustom;
  TextStyle get bodySmall;
  String get customTextStyle1Family;
  TextStyle get customTextStyle1;
  String get customTextStyle2Family;
  TextStyle get customTextStyle2;
  String get customTextStyle3Family;
  TextStyle get customTextStyle3;
  String get customTextStyle4Family;
  TextStyle get customTextStyle4;
}

class ThemeTypography extends Typography {
  ThemeTypography(this.theme);

  final FlutterFlowTheme theme;

  String get displayLargeFamily => 'SF Pro Display';
  bool get displayLargeIsCustom => true;
  TextStyle get displayLarge => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 64.0,
      );
  String get displayMediumFamily => 'SF Pro Display';
  bool get displayMediumIsCustom => true;
  TextStyle get displayMedium => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 44.0,
      );
  String get displaySmallFamily => 'SF Pro Display';
  bool get displaySmallIsCustom => true;
  TextStyle get displaySmall => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 36.0,
      );
  String get headlineLargeFamily => 'SF Pro Display';
  bool get headlineLargeIsCustom => true;
  TextStyle get headlineLarge => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 32.0,
      );
  String get headlineMediumFamily => 'SF Pro Display';
  bool get headlineMediumIsCustom => true;
  TextStyle get headlineMedium => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 28.0,
      );
  String get headlineSmallFamily => 'SF Pro Display';
  bool get headlineSmallIsCustom => true;
  TextStyle get headlineSmall => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 24.0,
      );
  String get titleLargeFamily => 'SF Pro Display';
  bool get titleLargeIsCustom => true;
  TextStyle get titleLarge => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 20.0,
      );
  String get titleMediumFamily => 'SF Pro Display';
  bool get titleMediumIsCustom => true;
  TextStyle get titleMedium => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 18.0,
      );
  String get titleSmallFamily => 'SF Pro Display';
  bool get titleSmallIsCustom => true;
  TextStyle get titleSmall => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 16.0,
      );
  String get labelLargeFamily => 'SF Pro Display';
  bool get labelLargeIsCustom => true;
  TextStyle get labelLarge => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 16.0,
      );
  String get labelMediumFamily => 'SF Pro Display';
  bool get labelMediumIsCustom => true;
  TextStyle get labelMedium => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 14.0,
      );
  String get labelSmallFamily => 'SF Pro Display';
  bool get labelSmallIsCustom => true;
  TextStyle get labelSmall => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 12.0,
      );
  String get bodyLargeFamily => 'SF Pro Display';
  bool get bodyLargeIsCustom => true;
  TextStyle get bodyLarge => TextStyle(
        fontFamily: 'SF Pro Display',
        color: Color(0xFF182248),
        fontWeight: FontWeight.w500,
        fontSize: 16.0,
      );
  String get bodyMediumFamily => 'SF Pro Display';
  bool get bodyMediumIsCustom => true;
  TextStyle get bodyMedium => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.textPrimary,
        fontWeight: FontWeight.w300,
        fontSize: 14.0,
      );
  String get bodySmallFamily => 'SF Pro Display';
  bool get bodySmallIsCustom => true;
  TextStyle get bodySmall => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 12.0,
      );
  String get customTextStyle1Family => 'Primary Family';
  TextStyle get customTextStyle1 => GoogleFonts.roboto(
        color: Colors.white,
        fontSize: 16.0,
      );
  String get customTextStyle2Family => 'Primary Family';
  TextStyle get customTextStyle2 => GoogleFonts.roboto(
        color: Colors.white,
        fontSize: 16.0,
      );
  String get customTextStyle3Family => 'Primary Family';
  TextStyle get customTextStyle3 => GoogleFonts.roboto(
        color: Colors.white,
        fontSize: 16.0,
      );
  String get customTextStyle4Family => 'SF Pro Display';
  TextStyle get customTextStyle4 => TextStyle(
        fontFamily: 'SF Pro Display',
        color: theme.textSecondary,
        fontWeight: FontWeight.normal,
        fontSize: 12.0,
      );
}

class DarkModeTheme extends FlutterFlowTheme {
  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary = const Color(0xFF4B39EF);
  late Color secondary = const Color(0xFF39D2C0);
  late Color tertiary = const Color(0xFFEE8B60);
  late Color alternate = const Color(0xFF262D34);
  late Color primaryText = const Color(0xFFFFFFFF);
  late Color secondaryText = const Color(0x98FFFFFF);
  late Color primaryBackground = const Color(0xFF1D2428);
  late Color secondaryBackground = const Color(0xFF14181B);
  late Color accent1 = const Color(0x4C4B39EF);
  late Color accent2 = const Color(0x4D39D2C0);
  late Color accent3 = const Color(0x4DEE8B60);
  late Color accent4 = const Color(0xB2262D34);
  late Color success = const Color(0xFF0E8345);
  late Color warning = const Color(0xFFF9CF58);
  late Color error = const Color(0xFFFF5963);
  late Color info = const Color(0xFFFFFFFF);

  late Color icon = const Color(0xFFAFC7D9);
  late Color iconSecondary = const Color(0x9AFFFFFF);
  late Color gray300 = const Color(0xFFC5D6E1);
  late Color textPrimary = const Color(0xFFFFFFFF);
  late Color iconPrimary = const Color(0xFFFFFFFF);
  late Color gray400 = const Color(0xFFB55BD6);
  late Color colorsBlue = const Color(0xFF021FFF);
  late Color labelsPrimary = const Color(0xFFCB7A1A);
  late Color labelsTertiary = const Color(0xFF9C1F35);
  late Color textSecondary = const Color(0x98FFFFFF);
  late Color cardBg = const Color(0x9AFFFFFF);
  late Color gray50 = const Color(0xFFF5F7F9);
  late Color badgeGreen = const Color(0xFF4DB54E);
  late Color grey200 = const Color(0xFFCF2FD4);
  late Color iconInactive = const Color(0xFF97C535);
  late Color buttonPrimary1 = const Color(0xFFD79900);
  late Color buttonPrimary2 = const Color(0xFFDF9500);
  late Color infoSecondary = const Color(0xFF276EF1);
  late Color successText = const Color(0xFFFFFFFF);
  late Color warningText = const Color(0xFFFC823A);
  late Color errorText = const Color(0xFFDE1135);
  late Color buttonColorBorderDisabled = const Color(0xFF66C38C);
  late Color buttonColorBorderEnabled = const Color(0xFF7ADD4C);
  late Color buttonPrimaryColorEnabled = const Color(0xFF90DEDF);
  late Color buttonSecondaryColorEnabled = const Color(0xFFC81EFA);
  late Color buttonPrimaryDisabled = const Color(0xFF2170B0);
  late Color buttonSecondaryDisabled = const Color(0xFF5E1923);
  late Color strokeSecondary = const Color(0x1AFFFFFF);
  late Color strokeTertiary = const Color(0x19FFFFFF);
  late Color buttonTertiaryColor = const Color(0xFF11CB30);
  late Color buttonTextSecondary = const Color(0xFFB547D8);
  late Color iconTertiaryColor = const Color(0x65FFFFFF);
  late Color iconSecondaryColor = const Color(0xFF22E04A);
  late Color progressAvoid = const Color(0xFFED5165);
  late Color progressAvoidLight = const Color(0xFF685DFC);
  late Color progressLightOrange = const Color(0xFFB017CD);
  late Color iconDisabled = const Color(0xFFC5D6E1);
  late Color gray800 = const Color(0xFF1190A3);
  late Color barBg = const Color(0x19CF9D0A);
  late Color textColorGray = const Color(0xFF19DECE);
  late Color iconColorDarkGray = const Color(0xFF69CE4A);
  late Color bGGradientTop2 = const Color(0xFF030303);
  late Color bGGradientBottom2 = const Color(0xE6030303);
  late Color infoPrimary = const Color(0xFF2C3489);
  late Color accentPrimary = const Color(0xFF47830D);
  late Color bGCardPrimary1 = const Color(0xFF3F2B27);
  late Color bGCardPrimary2 = const Color(0xFF282522);
  late Color bGSubcardPrimary = const Color(0x34000000);
  late Color strokePrimary = const Color(0x08FFFFFF);
  late Color bGFrameGradientTop = const Color(0x80392923);
  late Color bGFrameGradientBottom = const Color(0x00392923);
  late Color bGPopupGradientTop = const Color(0xFF382B25);
  late Color bGPopupGradientBottom = const Color(0xFF2C251C);
  late Color bGPrimary = const Color(0x0DFFFFFF);
  late Color buttonSecondary = const Color(0xFF47362F);
  late Color bGGradientTop1 = const Color(0x267D6252);
  late Color dropShadowS2 = const Color(0xB3000000);
  late Color dropShadowM = const Color(0x0E000000);
  late Color bGBlur = const Color(0x661C1C1D);
  late Color stoneIconColor = const Color(0xFFF2EB5E);
  late Color strokeWhite = const Color(0x4DFFFFFF);
  late Color textTertiary = const Color(0x67FFFFFF);
  late Color gray100 = const Color(0xFFB102A9);
  late Color bGBlur1 = const Color(0x65000000);
  late Color bGBlur2 = const Color(0xB3171616);
  late Color archiveOrange = const Color(0xFFB84466);
  late Color strokeErrorPrimary = const Color(0xFF842216);
  late Color textDisabled = const Color(0x4DFFFFFF);
  late Color gray500 = const Color(0xFF7E98B3);
  late Color pageGradientTop = const Color(0xFFCF9D0A);
  late Color pageGradientBottom = const Color(0xFF030303);
  late Color iconButtonBG = const Color(0xFF47362F);
  late Color iconButtonOutline = const Color(0x1A9EA5DA);
  late Color popupBGTop = const Color(0x4C3F2B27);
  late Color popupBGBottom = const Color(0x003F2B27);
  late Color cardGradient1 = const Color(0xFF3F2B27);
  late Color cardGradient2 = const Color(0xFF282522);
  late Color buttonSecondaryDefault = const Color(0xFF47362F);
  late Color streakIconContainer = const Color(0xFF763A00);
  late Color streakicon = const Color(0xFFFFB749);
  late Color inactiveProgressbar = const Color(0x1AFFFFFF);
  late Color iconPlaceholder = const Color(0x65FFFFFF);
  late Color dropShadowXs = const Color(0xFF1F1513);
  late Color bgGradientframeTop100 = const Color(0x7F392923);
  late Color bgGradientframeBottom100 = const Color(0x00392923);
  late Color strokeButtonSecondary = const Color(0x1AFFFFFF);
  late Color buttonPrimaryDefault = const Color(0xFFD79900);
  late Color buttonPrimaryDefault2 = const Color(0xFFDF9500);
  late Color checkboxStroke = const Color(0x80FFFFFF);
  late Color bGGradientTop = const Color(0xFF030303);
  late Color bGGradientBottom = const Color(0xE6030303);
  late Color strokeCardPrimary = const Color(0x0EFFFFFF);
  late Color statCardTop = const Color(0x80392923);
  late Color statCardBottom = const Color(0x00392923);
  late Color subcard = const Color(0x32000000);
  late Color aITextGradientLeft = const Color(0xFFF6BC2F);
  late Color aITextGradientRight = const Color(0xFFF6BC2F);
  late Color bGCardSubcard1 = const Color(0x33000000);
  late Color weekItemSelected = const Color(0x65382B25);
  late Color primaryIcon = const Color(0xFFFFFFFF);
  late Color bGTop = const Color(0xFF030303);
  late Color bGBottom = const Color(0x277D6252);
  late Color customColor1 = const Color(0xFFA980A7);
  late Color customColor2 = const Color(0xFF0A93F1);
  late Color iconTertiary = const Color(0x66FFFFFF);
  late Color checkboxTest = const Color(0x666F4E07);
  late Color testTextColor = const Color(0xFFFFAA3A);
  late Color trackDashboardCardGradient1 = const Color(0xFF60463A);
  late Color trackDashboardCardGradient2 = const Color(0xFF33180C);
  late Color lWBGTop = const Color(0xFF030303);
  late Color lWBGBottom = const Color(0x277D6252);
  late Color lWPrimaryText = const Color(0xFFFFFFFF);
  late Color lWSecondaryText = const Color(0x99FFFFFF);
  late Color lWCardGradient1 = const Color(0xFF3F2B27);
  late Color lWCardGradient2 = const Color(0xFF282522);
  late Color gradientAI0 = const Color(0xFFFCC462);
  late Color gradientAI100 = const Color(0xFFD79900);
  late Color progressBarNotActive = const Color(0x1AFFFFFF);
  late Color gray200 = const Color(0xFFDAE5ED);
  late Color bGCardDark = const Color(0x98000000);
  late Color strokePrimarySolid = const Color(0xFF455163);
  late Color dropShadowS1 = const Color(0x19FFFFFF);
  late Color grayWhite = const Color(0xFFFFFFFF);
  late Color red500 = const Color(0xFFF83446);
  late Color gray950 = const Color(0xFF2D333E);
  late Color graphGreen200 = const Color(0xFFB1EAC2);
  late Color graphGreen400 = const Color(0xFF06C167);
  late Color linearGradient0 = const Color(0xFFEBCE87);
  late Color graphsPurple0 = const Color(0xFFCCCCCC);
  late Color graphsPurple100 = const Color(0xFF636262);
  late Color green350 = const Color(0xFF92A893);
  late Color orange350 = const Color(0xFFB28A72);
  late Color badgeOrange = const Color(0xFFFC823A);
  late Color green300 = const Color(0xFF7FD99A);
  late Color red400 = const Color(0xFFFC7F79);
  late Color amber300 = const Color(0xFFFFB749);
  late Color foodBgGradientPopupTop = const Color(0x33BA875A);
  late Color foodBgGradientPopupBottom = const Color(0x33BA875A);
  late Color bgWeekItemIcon = const Color(0xFF41312A);
  late Color grayBlack = const Color(0xFF000000);
  late Color textWhite = const Color(0xFFFFFFFF);
  late Color iconDarkColor = const Color(0xFFFFFFFF);
  late Color graphDarkBlue0 = const Color(0xFF874627);
  late Color graphDarkBlue100 = const Color(0xFF874627);
  late Color dividerColor = const Color(0x1AFFFFFF);
  late Color iconWhite = const Color(0xFFFFFFFF);
  late Color red350 = const Color(0xFFB2727B);
  late Color graphBlueLinearGradient0 = const Color(0xFFEBCE87);
  late Color graphBlueLinearGradient100 = const Color(0xFFD79900);
  late Color foodGraphsDarkBlue100 = const Color(0xFF874627);
  late Color buttonTertiaryDefault = const Color(0x0DFFFFFF);
  late Color iconDisabledAlt = const Color(0x4DFFFFFF);
  late Color blue100 = const Color(0xFFDEE9FE);
  late Color graphsWhite0 = const Color(0x00FFFFFF);
  late Color graphsWhite70 = const Color(0x40FFFFFF);
  late Color graphsWhite100 = const Color(0x1AFFFFFF);
  late Color graphsEmptyState100 = const Color(0x33FFFFFF);
  late Color graphGreenLinear700 = const Color(0xFF166C3B);
  late Color shadowInnerXs = const Color(0x336C85A4);
}

class FFDesignTokens {
  const FFDesignTokens(this.theme);
  final FlutterFlowTheme theme;
  FFSpacing get spacing => const FFSpacing();
  FFRadius get radius => const FFRadius();
  FFShadows get shadow => FFShadows(theme);
}

class FFSpacing {
  const FFSpacing();
  double get xs => 4.0;
  double get sm => 8.0;
  double get md => 16.0;
  double get lg => 24.0;
  double get xl => 32.0;
}

class FFRadius {
  const FFRadius();
  double get sm => 8.0;
  double get md => 16.0;
  double get lg => 24.0;
  double get full => 9999.0;
}

class FFShadows {
  const FFShadows(this.theme);
  final FlutterFlowTheme theme;
  BoxShadow get sm => const BoxShadow(
      blurRadius: 3.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 1.0),
      spreadRadius: 0.0);
  BoxShadow get md => const BoxShadow(
      blurRadius: 6.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 3.0),
      spreadRadius: 0.0);
  BoxShadow get lg => const BoxShadow(
      blurRadius: 15.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 8.0),
      spreadRadius: 0.0);
  BoxShadow get xl => const BoxShadow(
      blurRadius: 25.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 16.0),
      spreadRadius: 0.0);
}

extension TextStyleHelper on TextStyle {
  TextStyle override({
    TextStyle? font,
    String? fontFamily,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    FontStyle? fontStyle,
    bool useGoogleFonts = false,
    TextDecoration? decoration,
    double? lineHeight,
    List<Shadow>? shadows,
    String? package,
  }) {
    if (useGoogleFonts && fontFamily != null) {
      font = GoogleFonts.getFont(fontFamily,
          fontWeight: fontWeight ?? this.fontWeight,
          fontStyle: fontStyle ?? this.fontStyle);
    }

    return font != null
        ? font.copyWith(
            color: color ?? this.color,
            fontSize: fontSize ?? this.fontSize,
            letterSpacing: letterSpacing ?? this.letterSpacing,
            fontWeight: fontWeight ?? this.fontWeight,
            fontStyle: fontStyle ?? this.fontStyle,
            decoration: decoration,
            height: lineHeight,
            shadows: shadows,
          )
        : copyWith(
            fontFamily: fontFamily,
            package: package,
            color: color,
            fontSize: fontSize,
            letterSpacing: letterSpacing,
            fontWeight: fontWeight,
            fontStyle: fontStyle,
            decoration: decoration,
            height: lineHeight,
            shadows: shadows,
          );
  }
}
