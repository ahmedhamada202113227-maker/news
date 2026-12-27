import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/core/utils/app_assets.dart';

class CategoryModel {
  final String categoryId;
  final String categoryName;
  final String categoryImgDark;
    final String categoryImgLight;


  CategoryModel({
    required this.categoryId,
    required this.categoryName,
    required this.categoryImgDark,
    required this.categoryImgLight
  });

  static List<CategoryModel> getCategoriesList(BuildContext context) {
    return [
      CategoryModel(
        categoryId: 'general',
        categoryName: context.appLocalizations!.category_general,
        categoryImgDark: Assets.assetsImagesCategoriesGeneralLight,
        categoryImgLight: Assets.assetsImagesCategoriesGeneralDark
      ),
      CategoryModel(
        categoryId: 'business',
        categoryName: context.appLocalizations!.category_business,
        categoryImgDark: Assets.assetsImagesCategoriesBussniesLight,
        categoryImgLight:Assets.assetsImagesCategoriesBussniesDark

      ),
      CategoryModel(
        categoryId: 'sports',
        categoryName: context.appLocalizations!.category_sports,
        categoryImgDark: Assets.assetsImagesCategoriesSportLight,
        categoryImgLight: Assets.assetsImagesCategoriesSportDark
      ),
      CategoryModel(
        categoryId: 'technology',
        categoryName: context.appLocalizations!.category_technology,
        categoryImgDark: Assets.assetsImagesCategoriesTechnologyLight,
        categoryImgLight:Assets.assetsImagesCategoriesTechnologyDark
      ),
      CategoryModel(
        categoryId: 'entertainment',
        categoryName: context.appLocalizations!.category_entertainment,
        categoryImgDark: Assets.assetsImagesCategoriesEntertainmentLight,
        categoryImgLight:Assets.assetsImagesCategoriesEntertainmentDark
      ),
      CategoryModel(
        categoryId: 'health',
        categoryName: context.appLocalizations!.category_health,
        categoryImgDark: Assets.assetsImagesCategoriesHealthLight,
        categoryImgLight:Assets.assetsImagesCategoriesHealthDark
      ),
      CategoryModel(
        categoryId: 'science',
        categoryName: context.appLocalizations!.category_science,
        categoryImgDark: Assets.assetsImagesCategoriesScienceLight,
        categoryImgLight:Assets.assetsImagesCategoriesScienceDark
      ),
    ];
  }
}
