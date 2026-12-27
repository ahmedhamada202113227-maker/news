import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:news_app/features/home/presentation/pages/home_page_view.dart';
import 'package:news_app/features/splash/presentation/pages/splash_page_view.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/providers/app_config_provider.dart';
import 'package:news_app/providers/app_localization_provider.dart';
import 'package:news_app/core/theme/theme.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/core/utils/app_routes.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppThemeProvider>(
          create: (context) => AppThemeProvider(),
        ),
        ChangeNotifierProvider<AppLocalizationProvider>(
          create: (context) => AppLocalizationProvider(),
        ),
        // ChangeNotifierProvider(create: (context) => AppProvider()),
      ],
      child: Consumer2<AppThemeProvider, AppLocalizationProvider>(
        builder: (context, themeProvider, localizationProvider, child) =>
            MaterialApp(
              title: 'News App',
              debugShowCheckedModeBanner: false,
              localizationsDelegates: [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              locale: Locale(localizationProvider.defultAppLaguage),
              themeMode: themeProvider.themeMode,
              theme: Apptheme(appColorsTheme: LightColors()).themeData,
              darkTheme: Apptheme(appColorsTheme: DarkColors()).themeData,
              routes: {
                AppRoutes.splash: (context) => SplashPageView(),
                AppRoutes.home: (context) => HomePageView(),
              },
              initialRoute: AppRoutes.splash,
            ),
      ),
    );
  }
}
