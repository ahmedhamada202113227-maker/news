import 'package:news_app/features/home/data/models/article_model.dart';
import 'package:news_app/features/home/data/models/sources_model.dart';
import 'package:news_app/services/api_consts.dart';
import 'package:news_app/services/api_services.dart';

abstract class HomeRemoteDataSource {
  Future<SourceResponseModel> getSources({String? sourceId});
  Future<ArticleResponseModel> getArticlesByCategory({
    required String categoryId,
  });
}

class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  HomeRemoteDataSourceImpl({required this.apiServices});
  final ApiServices apiServices;
  @override
  Future<ArticleResponseModel> getArticlesByCategory({
    required String categoryId,
  }) async {
    var data = await apiServices.getData(
      endPoint: ApiConsts.sourcesEndPoint,
      categoryId: categoryId,
    );
    return ArticleResponseModel.fromJson(data);
  }

  @override
  Future<SourceResponseModel> getSources({String? sourceId}) {
    // TODO: implement getSources
    throw UnimplementedError();
  }
}
