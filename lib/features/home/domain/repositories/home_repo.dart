import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/features/home/data/datasources/remote/home_remote_data_source.dart';
import 'package:news_app/features/home/data/models/article_model.dart';
import 'package:news_app/features/home/data/models/sources_model.dart';

abstract class HomeRepo {
  Future<SourceResponseModel> getSources({String? sourceId});
  Future<ArticleResponseModel> getArticlesByCategory({
    required String categoryId,
  });
}

class HomeRepoImpl extends HomeRepo {
  HomeRepoImpl({required this.homeRemoteDataSourceImpl});
  final HomeRemoteDataSourceImpl homeRemoteDataSourceImpl;

  @override
  Future<ArticleResponseModel> getArticlesByCategory({
    required String categoryId,
  }) async {
    try {
      var data = await homeRemoteDataSourceImpl.getArticlesByCategory(
        categoryId: categoryId,
      );
      return data;
    } on DioException catch (e) {
      if (e.response != null) {
        debugPrint('Error: ${e.response?.statusCode} - ${e.response?.data}');
      } else {
        debugPrint('Error: ${e.message}');
      }
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }

  @override
  Future<SourceResponseModel> getSources({String? sourceId}) {
    // TODO: implement getSources
    throw UnimplementedError();
  }
}
