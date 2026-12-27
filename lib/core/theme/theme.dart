import 'package:flutter/material.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/core/utils/app_styles.dart';

class Apptheme {
  AppColorsTheme appColorsTheme;
  Apptheme({required this.appColorsTheme});

  // scaffold 👍
  // bottom nav bar 👍
  // app bar 👎
  // containers 👎
  // selection choices 👎
  // text Fields 👍
  // buttons (primary 👍 & secondary 👎)

  ThemeData get themeData => ThemeData(
    brightness: appColorsTheme.brightness,
    primaryColor: appColorsTheme.mainColor,
    scaffoldBackgroundColor: appColorsTheme.background,
    // --------------------------------------------------------------------------
    // ---------------------------- ((Color Scheme)) ----------------------------
    // --------------------------------------------------------------------------
    colorScheme: ColorScheme(
      brightness: appColorsTheme.brightness,
      primary: appColorsTheme.mainColor,
      surface: appColorsTheme.background,
      secondary: appColorsTheme.mainTxt,
      onSecondary: appColorsTheme.secTxt,
      onSurface: appColorsTheme.inputs,
      onPrimary: appColorsTheme.stroke,
      onError: appColorsTheme.disable,
      error: appColorsTheme.error,
      shadow: appColorsTheme.black,
      scrim: appColorsTheme.withe,
      tertiary: appColorsTheme.transparent,
    ),
    // --------------------------------------------------------------------------
    // ----------------------------- ((Text Theme)) -----------------------------
    // --------------------------------------------------------------------------
    primaryTextTheme: TextTheme(),
    textTheme: TextTheme(
      titleLarge: AppStyles.semiBold24.copyWith(color: appColorsTheme.mainTxt),
      titleMedium: AppStyles.semiBold22.copyWith(color: appColorsTheme.mainTxt),
      titleSmall: AppStyles.semiBold20.copyWith(color: appColorsTheme.mainTxt),

      headlineLarge: AppStyles.semiBold16.copyWith(
        color: appColorsTheme.mainTxt,
      ),
      headlineMedium: AppStyles.semiBold14.copyWith(
        color: appColorsTheme.mainTxt,
      ),
      headlineSmall: AppStyles.medium20.copyWith(color: appColorsTheme.mainTxt),

      displayLarge: AppStyles.medium18.copyWith(color: appColorsTheme.mainTxt),
      displayMedium: AppStyles.medium16.copyWith(color: appColorsTheme.mainTxt),
      displaySmall: AppStyles.medium14.copyWith(color: appColorsTheme.mainTxt),

      bodyLarge: AppStyles.medium12.copyWith(color: appColorsTheme.mainTxt),
      // bodyMedium: AppStyles.semiBold24.copyWith(color: appColorsGemini.mainTxt),
      // bodySmall: AppStyles.semiBold24.copyWith(color: appColorsGemini.mainTxt),

      // labelLarge: AppStyles.semiBold24.copyWith(color: appColorsGemini.mainTxt),
      // labelMedium: AppStyles.semiBold24.copyWith(
      //   color: appColorsGemini.mainTxt,
      // ),
      // labelSmall: AppStyles.semiBold24.copyWith(color: appColorsGemini.mainTxt),
    ),
    // --------------------------------------------------------------------------
    // ---------------------------- ((App Bar)) ---------------------------------
    // --------------------------------------------------------------------------
    appBarTheme: AppBarThemeData(
      centerTitle: true,
      backgroundColor: appColorsTheme.transparent,
      actionsIconTheme: IconThemeData(color: appColorsTheme.mainTxt),
      //  actionsPadding:  EdgeInsets.only(right: 16) ,
      surfaceTintColor: appColorsTheme.transparent,
    ),
    // --------------------------------------------------------------------------
    // ----------------------------- ((Drawer)) ---------------------------------
    // --------------------------------------------------------------------------
    drawerTheme: DrawerThemeData(
      backgroundColor: appColorsTheme.mainTxt,
      clipBehavior: .none,
      elevation: 10,
      endShape: BeveledRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(100),
        side: BorderSide(),
      ),
      shape: BeveledRectangleBorder(
        borderRadius: BorderRadiusGeometry.only(
          topRight: Radius.circular(50),
          bottomRight: Radius.circular(50),
        ),
        side: BorderSide(),
      ),
    ),
    // --------------------------------------------------------------------------
    // --------------------- ((Floating Action Button)) -------------------------
    // --------------------------------------------------------------------------
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      elevation: 10,
      iconSize: 30,
      backgroundColor: appColorsTheme.mainColor,
      foregroundColor: appColorsTheme.withe,
      focusColor: appColorsTheme.mainColor.withAlpha(100),
      highlightElevation: 10,
      hoverColor: appColorsTheme.inputs,
      shape: Border.all(color: appColorsTheme.stroke, width: 1.3),
      extendedSizeConstraints: BoxConstraints(),
      sizeConstraints: BoxConstraints(),
    ),
    // --------------------------------------------------------------------------
    // -------------------- ((bottom Navigation Bar)) ---------------------------
    // --------------------------------------------------------------------------
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: appColorsTheme.background,
      selectedItemColor: appColorsTheme.mainColor,
      unselectedItemColor: appColorsTheme.disable,
      selectedIconTheme: IconThemeData(color: appColorsTheme.mainColor),
      unselectedIconTheme: IconThemeData(color: appColorsTheme.disable),
      selectedLabelStyle: TextStyle(
        color: appColorsTheme.mainColor,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(color: appColorsTheme.disable),

      type: .fixed,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      enableFeedback: true,
      // // elevation: 10,
    ),
    // --------------------------------------------------------------------------
    // --------------------------- ((Icons)) ------------------------------------
    // --------------------------------------------------------------------------
    iconTheme: IconThemeData(color: appColorsTheme.mainTxt, size: 30),
    // --------------------------------------------------------------------------
    // ------------------------ ((text buttons)) --------------------------------
    // --------------------------------------------------------------------------
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(appColorsTheme.mainColor),
        foregroundColor: WidgetStatePropertyAll(appColorsTheme.mainColor),
        side: WidgetStatePropertyAll(BorderSide(color: appColorsTheme.stroke)),
        shape: WidgetStatePropertyAll(
          ContinuousRectangleBorder(
            side: BorderSide(color: appColorsTheme.stroke, width: 1.7),
            borderRadius: BorderRadiusGeometry.circular(16),
          ),
        ),
        iconColor: WidgetStatePropertyAll(appColorsTheme.mainTxt),
        textStyle: WidgetStatePropertyAll(
          TextStyle(fontSize: 20, fontWeight: .w500),
        ),
        iconSize: WidgetStatePropertyAll(20),
        fixedSize: WidgetStatePropertyAll(Size(100, 40)),
        elevation: WidgetStatePropertyAll(1),
        overlayColor: WidgetStatePropertyAll(
          appColorsTheme.mainColor.withValues(alpha: 0.5, blue: 0.8),
        ),
        // shadowColor: WidgetStatePropertyAll(appColorsGemini.disable)
      ),
    ),
    // --------------------------------------------------------------------------
    // ------------------------ ((Icon buttons)) --------------------------------
    // --------------------------------------------------------------------------
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(Colors.transparent),
        foregroundColor: WidgetStatePropertyAll(appColorsTheme.mainColor),
        // side: WidgetStatePropertyAll(BorderSide(color: appColorsGemini.stroke)),
        shape: WidgetStatePropertyAll(
          CircleBorder(eccentricity: BorderSide.strokeAlignCenter),
        ),
        iconColor: WidgetStatePropertyAll(appColorsTheme.mainTxt),
        textStyle: WidgetStatePropertyAll(
          TextStyle(fontSize: 20, fontWeight: .w500),
        ),
        iconSize: WidgetStatePropertyAll(20),
        fixedSize: WidgetStatePropertyAll(Size(40, 40)),
        // elevation: WidgetStatePropertyAll(1),
        overlayColor: WidgetStatePropertyAll(
          appColorsTheme.mainColor.withValues(alpha: 0.5, blue: 0.8),
        ),
        // shadowColor: WidgetStatePropertyAll(appColorsGemini.disable)
      ),
    ),
    // --------------------------------------------------------------------------
    // ----------------------- ((outlined Button)) ------------------------------
    // --------------------------------------------------------------------------
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: appColorsTheme.background,
        foregroundColor: appColorsTheme.mainColor,
        fixedSize: Size(.infinity, 54),
        iconSize: 20,
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        side: BorderSide(color: appColorsTheme.mainColor),
      ),
    ),
    // --------------------------------------------------------------------------
    // ------------------------- ((text Fields)) --------------------------------
    // --------------------------------------------------------------------------
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: appColorsTheme.inputs,
      hintStyle: TextStyle(
        color: appColorsTheme.secTxt,
        fontSize: 16,
        fontWeight: .w300,
      ),
      contentPadding: EdgeInsets.zero,
      prefixIconColor: appColorsTheme.disable,
      suffixIconColor: appColorsTheme.disable,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: appColorsTheme.stroke, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: appColorsTheme.stroke, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: appColorsTheme.stroke, width: 2),
      ),
    ),
    // --------------------------------------------------------------------------
    // ------------------------- ((Dividers)) -----------------------------------
    // --------------------------------------------------------------------------
    dividerTheme: DividerThemeData(
      color: appColorsTheme.mainColor,
      endIndent: 10,
      indent: 10,
      thickness: 2,
    ),
    // --------------------------------------------------------------------------
    // -------------------------- ((cards)) -------------------------------------
    // --------------------------------------------------------------------------
    cardTheme: CardThemeData(color: appColorsTheme.mainColor),
    // --------------------------------------------------------------------------
    // ----------------------- ((Date Picker)) ----------------------------------
    // --------------------------------------------------------------------------
    datePickerTheme: DatePickerThemeData(
      backgroundColor: const Color(0xFF000F30),
      headerBackgroundColor: appColorsTheme.mainColor,
      headerForegroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: appColorsTheme.stroke),
      ),
      dayForegroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return Colors.white;
        if (states.contains(WidgetState.disabled)) return Colors.white38;
        return Colors.white;
      }),
      dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return appColorsTheme.mainColor;
        }
        return null;
      }),
      todayForegroundColor: WidgetStatePropertyAll(appColorsTheme.mainColor),
      todayBorder: BorderSide(color: appColorsTheme.mainColor),
      yearForegroundColor: const WidgetStatePropertyAll(Colors.white),
      weekdayStyle: const TextStyle(color: Colors.white70),
      confirmButtonStyle: TextButton.styleFrom(
        foregroundColor: appColorsTheme.mainColor,
      ),
      cancelButtonStyle: TextButton.styleFrom(foregroundColor: Colors.white70),
    ),
    // --------------------------------------------------------------------------
    // --------------------- ((Time Picker)) ------------------------------------
    // --------------------------------------------------------------------------
    timePickerTheme: TimePickerThemeData(
      backgroundColor: const Color(0xFF000F30),
      dialBackgroundColor: const Color(0xFF091A42),
      dialHandColor: appColorsTheme.mainColor,
      dialTextColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return Colors.white;
        return Colors.white70;
      }),
      hourMinuteColor: const Color(0xFF091A42),
      hourMinuteTextColor: Colors.white,
      dayPeriodColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return appColorsTheme.background;
        }
        return const Color(0xFF091A42);
      }),
      dayPeriodTextColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: appColorsTheme.stroke),
      ),
      confirmButtonStyle: TextButton.styleFrom(
        foregroundColor: appColorsTheme.mainColor,
      ),
      cancelButtonStyle: TextButton.styleFrom(foregroundColor: Colors.white70),
    ),
  );
}
