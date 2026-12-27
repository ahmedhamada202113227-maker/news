import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/core/extensions/app_padding.dart';
import 'package:news_app/features/home/presentation/widgets/content_by_category/articels_by_category_item.dart';
import 'package:news_app/services/api_services.dart';
import 'package:news_app/shared/lottie_wait_indicator.dart';

class NewsSearchPageView extends SearchDelegate {
  // @override
  // String get searchFieldLabel => 'Search for news...';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildSearchBody(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildSearchBody(context);

  // -----------------------------------------
  // --------- // the result body of searching
  // -----------------------------------------
  Widget _buildSearchBody(BuildContext context) {
    if (query.trim().isEmpty) {
      return Center(
        child: Text(
          context.appLocalizations!.search_hint,
          style: context.textTheme.headlineSmall,
        ),
      );
    }

    return FutureBuilder(
      future: ApiServices.searchArticles(searchQuery: query.trim()),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: LottieWaitIndicator());
        } else if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error: Something went wrong ==> ${snapshot.error}',
              style: context.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
          );
        } else if (snapshot.data?.status == 'ok' &&
            (snapshot.data?.articles == null ||
                snapshot.data!.articles!.isEmpty)) {
          return Center(
            child: Text(
              'No articles found.',
              style: context.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
          );
        } else if (snapshot.data?.status != 'ok') {
          return Center(
            child: Text(
              '${snapshot.data?.message}',
              style: context.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
          );
        } else {
          final articles = snapshot.data!.articles!;
          return ListView.separated(
            itemCount: articles.length,
            itemBuilder: (context, index) {
              return ArticelsContentByCategoryItem(
                articleModel: articles[index],
              );
            },
            separatorBuilder: (context, index) => const Gap(10),
          ).horizontalPadding(20).verticalPadding(12);
        }
      },
    );
  }
}
