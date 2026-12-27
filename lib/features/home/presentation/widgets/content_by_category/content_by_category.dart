import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/core/extensions/app_padding.dart';
import 'package:news_app/features/home/presentation/widgets/content_by_category/sources_list.dart';
import 'package:news_app/services/api_services.dart';
import 'package:news_app/shared/lottie_wait_indicator.dart';

// ignore: must_be_immutable
class ContentByCategory extends StatelessWidget {
  ContentByCategory({super.key, required this.categoryId});
  final String categoryId;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () {
        return ApiServices.getSources(categoryId: categoryId);
      },
      child: FutureBuilder(
        future: ApiServices.getSources(categoryId: categoryId),
        builder: (context, snapshot) {
          // ----------------------------
          // ---------- // Loading  State
          // ----------------------------
          if (snapshot.connectionState == ConnectionState.waiting) {
            return LottieWaitIndicator();

            // --------------------------------------
            // ------- // null || List isEmpty  State
            // --------------------------------------
          } else if (snapshot.data?.status == 'ok' &&
              (snapshot.data?.sources == null ||
                  snapshot.data!.sources!.isEmpty)) {
            return Center(
              child: Text(
                'No Sources found.',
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
            // -------------------------
            // ------- // Success  State
            // -------------------------
          } else {
            final sourses = snapshot.data!.sources!;
            return SourcesList(sourses: sourses, selectedIndex: selectedIndex);
          }
        },
      ).horizontalPadding(20),
    );
  }
}
