import 'package:flutter5_hm1/news/domain/entity/news_article_entity.dart';
import 'package:flutter5_hm1/news/domain/repo/news_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetNewsArticlesUseCase {
  GetNewsArticlesUseCase(this._newsRepo);

  final NewsRepo _newsRepo;

  static const String _defaultQuery = 'tesla';

  Future<List<NewsArticleEntity>> call({String query = ''}) {
    final String text = query.trim().isEmpty ? _defaultQuery : query.trim();
    final DateTime weekAgo = DateTime.now().subtract(const Duration(days: 7));
    final String from =
        '${weekAgo.year}-${weekAgo.month.toString().padLeft(2, '0')}-${weekAgo.day.toString().padLeft(2, '0')}';
    return _newsRepo.getNewsArticles(query: text, from: from);
  }
}