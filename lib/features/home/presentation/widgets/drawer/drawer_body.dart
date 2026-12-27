import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/features/home/presentation/widgets/drawer/custom_row.dart';
import 'package:news_app/core/utils/app_assets.dart';

class DrawerBody extends StatelessWidget {
  const DrawerBody({super.key, required this.onGoHome, required this.changeTheme, required this.changeLanguage});

  final VoidCallback onGoHome;
  final VoidCallback changeTheme;
  final VoidCallback changeLanguage;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        Container(
          height: context.height * 0.25,
          width: context.width,
          color: context.appThemeProvider.themeMode.isDark
              ? context.colorScheme.shadow
              : context.colorScheme.scrim,
          child: Center(
            child: Text('News', style: context.textTheme.titleLarge),
          ),
        ),
        CustomRow(
          ontap: onGoHome,
          txt: 'Go To Home',
          img: Assets.assetsImagesIconsThemeIcon,
        ),
        CustomRow(
          ontap: changeTheme, 
          txt: 'Theme',
          img: Assets.assetsImagesIconsThemeIcon,
        ),
        CustomRow(
          ontap: changeLanguage,
          txt: 'Language',
          img: Assets.assetsImagesIconsLocalizationIcon,
        ),
      ],
    );
  }
}
