import 'package:flutter/material.dart';
import 'package:news_app/features/home/data/models/sources_model.dart';
import 'package:news_app/features/home/presentation/widgets/content_by_category/column_of_tabs_bar_and_articles_list.dart';

class SourcesList extends StatelessWidget {
  const SourcesList({
    super.key,
    required this.sourses,
    required this.selectedIndex,
  });

  final List<SourceModel> sourses;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: sourses.length,
      initialIndex: selectedIndex,
      child: ColumnOfTabsBarAndArticlesList(
        sourses: sourses,
        selectedIndex: selectedIndex,
      ),
    );
  }
}
