import 'package:equatable/equatable.dart';
import 'package:news_app/features/domain/entities/news_article.dart';

abstract class NewsListState extends Equatable {
  final List<NewsArticle> articles;
  final Set<String> activeSourceIds;
  final int page;
  final bool hasMore;
  
  const NewsListState({
    this.articles = const [],
    this.activeSourceIds = const {},
    this.page = 1,
    this.hasMore = true,
  });

  @override
  List<Object> get props => [articles, activeSourceIds, page, hasMore];
}

class NewsListInitial extends NewsListState {
  const NewsListInitial() : super();
}

class NewsListLoadingFirstPage extends NewsListState {
  const NewsListLoadingFirstPage() : super();
}

class NewsListPageLoaded extends NewsListState {
  const NewsListPageLoaded({
    required List<NewsArticle> articles,
    required Set<String> activeSourceIds,
    required int page,
    required bool hasMore,
  }) : super(
          articles: articles,
          activeSourceIds: activeSourceIds,
          page: page,
          hasMore: hasMore,
        );
}

class NewsListRefreshing extends NewsListState {
  const NewsListRefreshing({
    required List<NewsArticle> articles,
    required Set<String> activeSourceIds,
    required int page,
    required bool hasMore,
  }) : super(
          articles: articles,
          activeSourceIds: activeSourceIds,
          page: page,
          hasMore: hasMore,
        );
}

class NewsListEmpty extends NewsListState {
  const NewsListEmpty() : super();
}

class NewsListError extends NewsListState {
  final String message;

  const NewsListError(
    this.message, {
    List<NewsArticle> articles = const [],
    Set<String> activeSourceIds = const {},
    int page = 1,
    bool hasMore = true,
  }) : super(
          articles: articles,
          activeSourceIds: activeSourceIds,
          page: page,
          hasMore: hasMore,
        );

  @override
  List<Object> get props => [message, ...super.props];
}

class NewsListLoadingMore extends NewsListState {
  const NewsListLoadingMore({
    required List<NewsArticle> articles,
    required Set<String> activeSourceIds,
    required int page,
    required bool hasMore,
  }) : super(
          articles: articles,
          activeSourceIds: activeSourceIds,
          page: page,
          hasMore: hasMore,
        );
}

class NewsListEndReached extends NewsListState {
  const NewsListEndReached({
    required List<NewsArticle> articles,
    required Set<String> activeSourceIds,
    required int page,
    required bool hasMore,
  }) : super(
          articles: articles,
          activeSourceIds: activeSourceIds,
          page: page,
          hasMore: hasMore,
        );
}