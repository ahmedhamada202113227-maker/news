import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/core/extensions/app_padding.dart';

class CustomRow extends StatelessWidget {
  const CustomRow({
    super.key,
    required this.txt,
    required this.img,
    this.ontap,
  });
  final String txt;
  final String img;
  final Function()? ontap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Row(
        spacing: 20,
        children: [
          ImageIcon(
            AssetImage(img),
            color: context.appThemeProvider.themeMode.isDark
                ? context.colorScheme.shadow
                : context.colorScheme.scrim,
          ),
          Text(
            txt,
            style: context.textTheme.titleMedium!.copyWith(
              color: context.appThemeProvider.themeMode.isDark
                  ? context.colorScheme.shadow
                  : context.colorScheme.scrim,
            ),
          ),
        ],
      ).horizontalPadding(12),
    );
  }
}
