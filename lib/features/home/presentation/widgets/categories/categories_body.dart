import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/core/extensions/app_padding.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:news_app/features/home/presentation/widgets/categories/list_view_builder_of_categories.dart';

typedef CategorySelectedCallbackClick = void Function(CategoryModel);

class CategoriesBody extends StatelessWidget {
  const CategoriesBody({
    super.key,
    required this.categorySelectedCallbackClick,
  });

  final CategorySelectedCallbackClick categorySelectedCallbackClick;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          context.appLocalizations!.good_morning,
          style: context.textTheme.headlineSmall,
        ),
        Gap(12),
        Expanded(
          child: ListViewBuilderOfCategories(
            categorySelectedCallback: categorySelectedCallbackClick,
          ),
        ),
      ],
    ).horizontalPadding(20);
  }
}
