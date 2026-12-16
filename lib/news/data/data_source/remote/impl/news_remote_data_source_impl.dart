import 'package:dio/dio.dart';
import 'package:flutter5_hm1/news/data/data_source/remote/api/news_remote_data_source.dart';
import 'package:flutter5_hm1/news/data/model/news_article_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: NewsRemoteDataSource)
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  NewsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  static const String _apiKey = String.fromEnvironment(
    'NEWS_API_KEY',
    defaultValue: 'API_KEY',
  );

  @override
  Future<List<NewsArticleModel>> getNewsArticles({
    required String query,
    required String from,
  }) async {
    final Response response = await _dio.get(
      'v2/everything',
      queryParameters: {
        'q': query,
        'from': from,
        'sortBy': 'publishedAt',
        'apiKey': _apiKey,
      },
    );
    final List<dynamic> articles = response.data['articles'];
    return articles.map((json) => NewsArticleModel.fromJson(json)).toList();
  }
}