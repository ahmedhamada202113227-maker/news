import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/features/home/data/models/sources_model.dart';
import 'package:news_app/features/home/presentation/widgets/content_by_category/articles_list_future_builder.dart';

class ColumnOfTabsBarAndArticlesList extends StatefulWidget {
  const ColumnOfTabsBarAndArticlesList({
    super.key,
    required this.sourses,
    required this.selectedIndex,
  });

  final List<SourceModel>? sourses;
  final int selectedIndex;

  @override
  State<ColumnOfTabsBarAndArticlesList> createState() =>
      _ColumnOfTabsBarAndArticlesListState();
}

class _ColumnOfTabsBarAndArticlesListState
    extends State<ColumnOfTabsBarAndArticlesList> {
  int selectedIdx = 0;

  @override
  initState() {
    super.initState();
    selectedIdx = widget.selectedIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          onTap: (value) {
            selectedIdx = value;
            setState(() {});
          },
          isScrollable: true,
          labelStyle: context.textTheme.headlineLarge,
          unselectedLabelStyle: context.textTheme.displayMedium,
          indicatorColor: context.appThemeProvider.themeMode.isDark
              ? context.colorScheme.scrim
              : context.colorScheme.shadow,
          physics: BouncingScrollPhysics(),
          tabAlignment: .start,
          labelPadding: EdgeInsets.only(right: 20),
          tabs: widget.sourses!
              .map((source) => Tab(child: Text(source.name ?? '')))
              .toList(),
        ),
        Gap(16),
        Expanded(
          child: ArticlesListFutureBuilder(
            sourceId: widget.sourses![selectedIdx].id ?? '',
          ),
        ),
      ],
    );
  }
}
