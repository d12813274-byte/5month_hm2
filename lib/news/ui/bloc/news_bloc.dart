import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter5_hm1/news/domain/entity/news_article_entity.dart';
import 'package:flutter5_hm1/news/domain/usecase/get_news_articles_usecase.dart';
import 'package:injectable/injectable.dart';

part 'news_event.dart';
part 'news_state.dart';

@injectable
class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc(this._getNewsArticlesUseCase) : super(NewsInitial()) {
    on<LoadNewsEvent>((event, emit) => _loadNews(emit, ''));
    on<SearchNewsEvent>((event, emit) => _loadNews(emit, event.query));
  }

  final GetNewsArticlesUseCase _getNewsArticlesUseCase;

  Future<void> _loadNews(Emitter<NewsState> emit, String query) async {
    emit(NewsLoading());
    try {
      final List<NewsArticleEntity> articles =
          await _getNewsArticlesUseCase(query: query);
      emit(NewsLoaded(articles: articles));
    } catch (e, s) {
      print(e);
      print(s);
      emit(NewsError(message: _errorMessage(e)));
    }
  }

  String _errorMessage(Object error) {
    if (error is DioException) {
      final int? code = error.response?.statusCode;
      if (code == 401) {
        return 'Неверный или не указан API-ключ (apiKey)';
      }
      if (code == 426 || code == 400) {
        return 'Запрос отклонён сервером (проверьте дату from и тариф)';
      }
      if (code == 429) {
        return 'Слишком много запросов, попробуйте позже';
      }
      return 'Ошибка сети, проверьте подключение';
    }
    return 'Не удалось загрузить новости';
  }
}