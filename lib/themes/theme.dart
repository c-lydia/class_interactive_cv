import 'package:flutter/material.dart';

class DarkCvColors {
  static const background = Color(0xFF14151F);
  static const cardSurface = Color(0xFF1A1B29);
  static const raisedSurface = Color(0xFF222438);
  static const primaryCyan = Color(0xFF7DCFFF);
  static const secondaryLavender = Color(0xFFBB9AF7);
  static const mainText = Color(0xFFC0CAF5);
  static const secondaryText = Color(0xFFA4AECF);
  static const buttonText = Color(0xFF14151F);
  static const secondaryButtonText = Color(0xFF14151F);
  static const border = Color(0xFF48566F);
  static const selectedNavBackground = Color(0xFF233847);
  static const selectedNavText = Color(0xFF7DCFFF);
  static const error = Color(0xFFF7768E);
}

class LightCvColors {
  static const background = Color(0xFFF5F7FC);
  static const cardSurface = Color(0xFFFFFFFF);
  static const raisedSurface = Color(0xFFEBEEF7);
  static const primaryCyan = Color(0xFF006B85);
  static const secondaryLavender = Color(0xFF7651A8);
  static const mainText = Color(0xFF202536);
  static const secondaryText = Color(0xFF566078);
  static const buttonText = Color(0xFFFFFFFF);
  static const secondaryButtonText = Color(0xFFFFFFFF);
  static const border = Color(0xFFCBD3E1);
  static const selectedNavBackground = Color(0xFFDEF3FA);
  static const selectedNavText = Color(0xFF006B85);
  static const error = Color(0xFFB4233D);
}

class CvTypography {
  static const mainFont = 'Ubuntu Sans';
  static const labelFont = 'Ubuntu Sans Mono';

  static const pageHeading = TextStyle(
    fontFamily: mainFont,
    fontSize: 32,
    fontWeight: FontWeight.w600,
  );

  static const sectionHeading = TextStyle(
    fontFamily: mainFont,
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static const cardTitle = TextStyle(
    fontFamily: mainFont,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const body = TextStyle(
    fontFamily: mainFont,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const supportingText = TextStyle(
    fontFamily: mainFont,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static const smallLabels = TextStyle(
    fontFamily: labelFont,
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );
}

enum CvLayoutMode { mobile, laptop, wide }

class CvLayout {
  static const pagePaddingMobile = 20.0;
  static const pagePaddingWide = 32.0;
  static const cardPadding = 20.0;
  static const sectionSpacing = 32.0;
  static const cardSpacing = 16.0;
  static const cardCornerCut = 8.0;
  static const buttonCornerCut = 6.0;
  static const portraitRadius = 8.0;
  static const chipRadius = 4.0;
  static const borderWidth = 1.0;
  static const buttonMinHeight = 48.0;
  static const contentMaxWidth = 1120.0;
}

class CvTheme {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: LightCvColors.background,
    fontFamily: CvTypography.mainFont,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      onError: Colors.white,
      primary: LightCvColors.primaryCyan,
      onPrimary: LightCvColors.buttonText,
      secondary: LightCvColors.secondaryLavender,
      onSecondary: LightCvColors.secondaryButtonText,
      surface: LightCvColors.cardSurface,
      onSurface: LightCvColors.mainText,
      onSurfaceVariant: LightCvColors.secondaryText,
      outline: LightCvColors.border,
      error: LightCvColors.error,
    ),
    textTheme:
        TextTheme(
          headlineLarge: CvTypography.pageHeading,
          headlineMedium: CvTypography.sectionHeading,
          titleMedium: CvTypography.cardTitle,
          bodyLarge: CvTypography.body,
          bodyMedium: CvTypography.supportingText,
          labelSmall: CvTypography.smallLabels,
        ).apply(
          bodyColor: LightCvColors.mainText,
          displayColor: LightCvColors.mainText,
        ),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: DarkCvColors.background,
    fontFamily: CvTypography.mainFont,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      onError: Colors.white,
      primary: DarkCvColors.primaryCyan,
      onPrimary: DarkCvColors.buttonText,
      secondary: DarkCvColors.secondaryLavender,
      onSecondary: DarkCvColors.secondaryButtonText,
      surface: DarkCvColors.cardSurface,
      onSurface: DarkCvColors.mainText,
      onSurfaceVariant: DarkCvColors.secondaryText,
      outline: DarkCvColors.border,
      error: DarkCvColors.error,
    ),
    textTheme:
        TextTheme(
          headlineLarge: CvTypography.pageHeading,
          headlineMedium: CvTypography.sectionHeading,
          titleMedium: CvTypography.cardTitle,
          bodyLarge: CvTypography.body,
          bodyMedium: CvTypography.supportingText,
          labelSmall: CvTypography.smallLabels,
        ).apply(
          bodyColor: DarkCvColors.mainText,
          displayColor: DarkCvColors.mainText,
        ),
  );
}
