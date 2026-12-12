import 'package:flutter5_hm1/news/data/model/news_article_model.dart';

abstract class NewsRemoteDataSource {
  Future<List<NewsArticleModel>> getNewsArticles({
    required String query,
    required String from,
  });
}