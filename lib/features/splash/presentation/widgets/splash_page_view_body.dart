import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/app_routes.dart';

class SplashPageViewBody extends StatelessWidget {
  const SplashPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: ZoomIn(
              duration: Duration(seconds: 4),
              child: Image.asset(
                context.appThemeProvider.themeMode.isLight
                    ? Assets.assetsImagesSplashSplashLight
                    : Assets.assetsImagesSplashSplashDark,
                width: context.width * 0.9,
                height: context.height * 0.9,
              ),
            ),
          ),
        ),
        ShakeY(
          delay: Duration(seconds: 4),
          onFinish: (direction) {
            Navigator.pushNamed(context, AppRoutes.home);
          },
          child: ImageIcon(
            AssetImage(Assets.assetsImagesSplashNewsBranding),
            size: 200,
            color: context.appThemeProvider.themeMode.isLight
                ? Colors.black
                : Colors.white,
          ),
        ),
      ],
    );
  }
}
