import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/core/extensions/app_radius.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:news_app/core/utils/app_assets.dart';

class CustomOneCategoryCard extends StatelessWidget {
  const CustomOneCategoryCard({
    super.key,
    required this.isLeft,
    required this.categoryModel,
  });

  final bool isLeft;
  final CategoryModel categoryModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.25,
      width: context.width,
      color: context.appThemeProvider.themeMode.isDark
          ? context.colorScheme.scrim
          : context.colorScheme.shadow,
      child: Stack(
        children: [
          Image.asset(
            context.appThemeProvider.themeMode.isLight
                ? categoryModel.categoryImgLight
                : categoryModel.categoryImgDark,
            height: context.height * 0.25,
            fit: .fill,
          ),
          Positioned(
            right: isLeft ? context.width * 0.05 : context.width * 0.45,
            top: context.height * 0.05,
            bottom: context.height * 0.07,
            child: Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  categoryModel.categoryName,
                  style: context.textTheme.titleLarge!.copyWith(
                    color: context.appThemeProvider.themeMode.isDark
                        ? context.colorScheme.shadow
                        : context.colorScheme.scrim,
                  ),
                ),
                Directionality(
                  textDirection: isLeft == true ? .ltr : .rtl,
                  child: Container(
                    height: context.height * 0.05,
                    color: context.colorScheme.onError,
                    child: Row(
                      spacing: 10,
                      children: [
                        Gap(0.05),
                        Text(
                          'View All',
                          style: context.textTheme.headlineSmall,
                          textAlign: .center,
                        ),
                        Container(
                          height: context.height * 0.05,
                          width: context.width * 0.12,
                          color: context.colorScheme.shadow,
                          child: FittedBox(
                            fit: .scaleDown,
                            child: Transform.flip(
                              flipX: isLeft == true ? false : true,
                              child: ImageIcon(
                                AssetImage(
                                  Assets.assetsImagesIconsArrowRightIcon,
                                ),
                                color: context.colorScheme.scrim,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).circularRadius(16),
                ),
              ],
            ),
          ),
        ],
      ),
    ).circularRadius(16);
  }
}
