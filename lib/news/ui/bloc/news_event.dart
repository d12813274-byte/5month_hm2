part of 'news_bloc.dart';

sealed class NewsEvent {}

final class LoadNewsEvent extends NewsEvent {}

final class SearchNewsEvent extends NewsEvent {
  SearchNewsEvent({required this.query});

  final String query;
}