import 'package:flutter/material.dart';
import 'package:news_app/features/home/data/models/category_model.dart';

import 'content_by_category/content_by_category.dart';
import 'categories/categories_body.dart';

// ignore: must_be_immutable
class HomePageViewBody extends StatefulWidget {
  HomePageViewBody({
    super.key,
    this.selectedCategory,
    this.onCategorySelected,
  });

  CategoryModel? selectedCategory;
  final ValueChanged<CategoryModel?>? onCategorySelected;

  @override
  State<HomePageViewBody> createState() => _HomePageViewBodyState();
}

class _HomePageViewBodyState extends State<HomePageViewBody> {
  @override
  Widget build(BuildContext context) {
    return widget.selectedCategory == null
        ? CategoriesBody(categorySelectedCallbackClick: goToSelectedcategory)
        : ContentByCategory(categoryId: widget.selectedCategory!.categoryId);
  }

  // ---------------- //
  /*
  goToSelectedcategory() Function that 
  work when was clicked to
  any category of categories screen
  */
  // ---------------- //
  void goToSelectedcategory(CategoryModel? category) {
    widget.selectedCategory = category;
    widget.onCategorySelected?.call(category);
    setState(() {});
  }
}
