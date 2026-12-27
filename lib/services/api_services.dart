import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/features/home/data/models/article_model.dart';
import 'package:news_app/features/home/data/models/sources_model.dart';
import 'package:news_app/services/api_consts.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

// be6c31ed384e46b6be96fa5c89f9ca0c

class ApiServices {
  static final Dio dio =
      Dio(
          BaseOptions(
            baseUrl: ApiConsts.baseUrl,
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 5),
            headers: {'X-Api-Key': ApiConsts.apiKey},
          ),
        )
        ..interceptors.add(
          PrettyDioLogger(
            requestHeader: true,
            requestBody: true,
            responseHeader: false,
            error: true,
          ),
        );

  Future<dynamic> getData({
    required String endPoint,
    String? categoryId,
  }) async {
    var response = await dio.get(
      endPoint,
      queryParameters: {'category': categoryId},
    );
    return response.data;
  }

  static Future<SourceResponseModel> getSources({String? categoryId}) async {
    try {
      final response = await dio.get(
        ApiConsts.sourcesEndPoint,
        queryParameters: {'category': categoryId},
      );
      return SourceResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response != null) {
        SourceResponseModel.fromJson(e.response!.data);
        debugPrint('Error: ${e.response?.statusCode} - ${e.response?.data}');
      } else {
        SourceResponseModel.fromJson(e.response!.data);

        debugPrint('Error: ${e.message}');
      }
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }

  static Future<ArticleResponseModel> getArticlesByCategory({
    required String sourceId,
  }) async {
    try {
      var response = await dio.get(
        ApiConsts.everythingEndPoint,
        queryParameters: {'sources': sourceId},
      );
      return ArticleResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response != null) {
        ArticleResponseModel.fromJson(e.response!.data);

        debugPrint('Error: ${e.response?.statusCode} - ${e.response?.data}');
      } else {
        ArticleResponseModel.fromJson(e.response!.data);
        debugPrint('Error: ${e.message}');
      }
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }

  static Future<ArticleResponseModel> searchArticles({
    required String searchQuery,
  }) async {
    try {
      var response = await dio.get(
        ApiConsts.everythingEndPoint,
        queryParameters: {'q': searchQuery},
      );
      return ArticleResponseModel.fromJson(response.data);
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
}
