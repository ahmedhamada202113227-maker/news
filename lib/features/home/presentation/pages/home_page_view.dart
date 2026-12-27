import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:news_app/features/home/presentation/widgets/drawer/drawer_body.dart';
import 'package:news_app/features/home/presentation/widgets/home_page_view_body.dart';
import 'package:news_app/features/home/presentation/pages/news_search_page_view.dart';
import 'package:news_app/core/utils/app_assets.dart';

class HomePageView extends StatefulWidget {
  const HomePageView({super.key});

  @override
  State<HomePageView> createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {
  CategoryModel? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(context),
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: HomePageViewBody(
          selectedCategory: selectedCategory,
          onCategorySelected: (category) {
            setState(() {
              selectedCategory = category;
            });
          },
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(
        selectedCategory?.categoryName ?? 'Home',
        style: context.textTheme.headlineSmall,
      ),
      actions: [
        IconButton(
          onPressed: () {
            showSearch(context: context, delegate: NewsSearchPageView());
          },
          icon: ImageIcon(
            AssetImage(Assets.assetsImagesIconsSearchIcon),
            size: 20,
          ),
        ),
      ],
      actionsPadding: context.appLocalizationProvider.defultAppLaguage == 'en'
          ? EdgeInsets.only(right: 16)
          : EdgeInsets.only(left: 16),
    );
  }

  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
      child: DrawerBody(
        onGoHome: () {
          setState(() {
            selectedCategory = null;
          });
          Navigator.pop(context);
        },
        changeTheme: () {
          if (context.appThemeProvider.themeMode.isDark) {
            context.appThemeProvider.changeThemeMode(ThemeMode.light);
          } else {
            context.appThemeProvider.changeThemeMode(ThemeMode.dark);
          }
          setState(() {});
        },
        changeLanguage: () {
          // todo : ------------------------
        },
      ),
    );
  }
}
