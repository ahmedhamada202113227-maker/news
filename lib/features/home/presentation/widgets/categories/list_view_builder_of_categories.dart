import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:news_app/features/home/presentation/widgets/categories/custom_category_card.dart';

typedef CategorySelectedCallback = void Function(CategoryModel);

class ListViewBuilderOfCategories extends StatelessWidget {
  const ListViewBuilderOfCategories({
    super.key,
    required this.categorySelectedCallback,
  });

  final CategorySelectedCallback categorySelectedCallback;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: BouncingScrollPhysics(),
      // shrinkWrap: true,
      itemCount: CategoryModel.getCategoriesList(context).length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            categorySelectedCallback(
              CategoryModel.getCategoriesList(context)[index],
            );
          },
          child: CustomOneCategoryCard(
            isLeft: index % 2 == 0 ? true : false,
            categoryModel: CategoryModel.getCategoriesList(context)[index],
          ),
        );
      },
      separatorBuilder: (context, index) {
        return Gap(10);
      },
    );
  }
}
