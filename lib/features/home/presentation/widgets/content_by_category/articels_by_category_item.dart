import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:news_app/core/extensions/app_padding.dart';
import 'package:news_app/core/extensions/app_radius.dart';
import 'package:news_app/features/home/data/models/article_model.dart';
import 'package:news_app/features/home/presentation/pages/article_web_view_screen.dart';
import 'package:news_app/shared/custom_text_button.dart';

class ArticelsContentByCategoryItem extends StatelessWidget {
  const ArticelsContentByCategoryItem({
    super.key,
    required this.articleModel,
  });
  final ArticleModel articleModel;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        openBottomSheet(context, articleModel);
      },
      child: Container(
        height: context.height * 0.35,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.colorScheme.onPrimary),
        ),
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: 10,
          children: [
            Expanded(
              child: CachedNetworkImage(
                imageUrl: articleModel.urlToImage ?? 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAJQAAACUCAMAAABC4vDmAAAAOVBMVEXg4ODj4+NycnJubm6ysrLHx8eRkZHc3Ny9vb2ioqKMjIx1dXW1tbXT09N+fn6qqqqXl5fNzc1paWklYHFdAAABZ0lEQVR4nO3YzXLDIAxGUSQbjMH4J+//sCUZmthtsupCTOeeRSZZ+RuhCLBzAAAAAAAAAAAAAAAA+Beksc7xIm6Kc0gpzHFyfeSSyQcd9GHQ4KcOYsmxZ801T6X1S94P+1RxrRXKYfGl+CXUdLpG61RjjbFu5dHj9aNsNWMeTVNJzFmTP2UQnzRny1rJUeuyt85u80CmvdbOsK/uz08t0xHj0VKle1KrTOKzrm3tZLzdWiuJXzV7s1IF1a09XEbV7/6WTTVYhZo0r8X9DuVKbX+j9ZM4vApyCSV1xBv9AWVWXd6HWlRno1C1Hv59KD9YNZUkHcrzxzmUK4OmLkI9R4JtqMvyHeN49LB850Z353OnZaOfR8I1lN1IuA/P/Byeftt8B8PzxzbzanTTbabPDbnHo0ufh7wPx2E1PQ67Li8Ors8r1uUyOvRyGe3y2u6uLzi6evHS3asgAAAAAAAAAAAAAAAA/MUXXpML1auBumgAAAAASUVORK5CYII=',
                fit: .fill,
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            Text(
              articleModel.title ?? 'No title available',
              style: context.textTheme.headlineLarge,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'By : ${articleModel.author ?? 'Unknown'}',
                    style: context.textTheme.bodyLarge!.copyWith(
                      color: context.colorScheme.onError,
                    ),
                    overflow: .ellipsis
                    ,
                    
                  ),
                ),
                Text(
                  articleModel.publishedAt ?? '? minutes ago',
                  style: context.textTheme.bodyLarge!.copyWith(
                    color: context.colorScheme.onError,
                  ),
                ),
              ],
            ),
          ],
        ).horizontalPadding(8).verticalPadding(8),
      ).circularRadius(16),
    );
  }
}

void openBottomSheet(BuildContext context, ArticleModel articleModel) {
  showAdaptiveActionSheet(
    context: context,
    androidBorderRadius: 30,
    actions: <BottomSheetAction>[
      BottomSheetAction(
        title: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: CachedNetworkImage(
            imageUrl: articleModel.urlToImage ?? '',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          ),
        ),
        onPressed: (context) {},
      ),
      BottomSheetAction(
        title: Text(
          articleModel.title ?? 'No title available',
          style: context.textTheme.headlineLarge,
        ),
        onPressed: (context) {},
      ),
      BottomSheetAction(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'By : ${articleModel.author ?? 'Unknown'}',
              style: context.textTheme.bodyLarge!.copyWith(
                color: context.colorScheme.onError,
              ),
              
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              articleModel.publishedAt ?? '',
              style: context.textTheme.bodyLarge!.copyWith(
                color: context.colorScheme.onError,
              ),
            ),
          ],
        ),
        onPressed: (context) {},
      ),
      BottomSheetAction(
        title: CustomTextButton(
          txt: 'Read More',
          onPressed: () {
            final url = articleModel.url;
            Navigator.pop(context);
            if (url != null && url.isNotEmpty) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ArticleWebViewScreen(
                    url: url,
                    title: articleModel.title ?? '',
                  ),
                ),
              );
            }
          },
        ),
        onPressed: (context) {},
      ),
    ],
    cancelAction: CancelAction(title: const Text('Cancel')),
    useRootNavigator: true,
  );
}
