import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/features/home/presentation/widgets/content_by_category/articels_by_category_item.dart';
import 'package:news_app/services/api_services.dart';
import 'package:news_app/shared/lottie_wait_indicator.dart';

class ArticlesListFutureBuilder extends StatelessWidget {
  const ArticlesListFutureBuilder({super.key, required this.sourceId});

  final String sourceId;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiServices.getArticlesByCategory(sourceId: sourceId),
      builder: (context, snapshot) {
        // ----------------------------
        // ---------- // Loading  State
        // ----------------------------
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: LottieWaitIndicator());
          // -----------------------
          // ------- // Error  State
          // -----------------------
        } else if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error: Something went wrong ==> ${snapshot.error}',
              style: context.textTheme.headlineSmall,
              textAlign: .center,
            ),
          );
          // --------------------------------------
          // ------- // null || List isEmpty  State
          // --------------------------------------
        } else if (snapshot.data?.status == 'ok' &&
            (snapshot.data?.articles == null ||
                snapshot.data!.articles!.isEmpty)) {
          return Center(
            child: Text(
              'No articles found.',
              style: context.textTheme.headlineSmall,
              textAlign: .center,
            ),
          );
          // ------------------------------
          // ------- // Status not oK State
          // ------------------------------
        } else if (snapshot.data?.status == 'error') {
          return Center(
            child: Text(
              '${snapshot.data?.message}',
              style: context.textTheme.headlineSmall,
              textAlign: .center,
            ),
          );
          // -------------------------
          // ------- // Success  State
          // -------------------------
        } else {
          final articles = snapshot.data!.articles!;
          return ListView.separated(
            itemCount: articles.length,
            itemBuilder: (context, index) {
              return ArticelsContentByCategoryItem(
                articleModel: articles[index],
              );
            },
            separatorBuilder: (context, index) {
              return Gap(10);
            },
          );
        }
      },
    );
  }
}
