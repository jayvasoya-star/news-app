import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/domain/entities/news_article.dart';
import 'package:news_app/features/domain/usecases/get_top_headlines.dart';
import 'news_list_state.dart';

class NewsListCubit extends Cubit<NewsListState> {
  final GetTopHeadlines getTopHeadlines;
  bool _isLoading = false;

  
  List<NewsArticle> _articles = [];
  Set<String> _activeSourceIds = {};
  int _page = 1;
  bool _hasMore = true;

  NewsListCubit(this.getTopHeadlines) : super(const NewsListInitial());

  Future<void> loadFirstPage() async {
    if (_isLoading) return;
    _isLoading = true;

    emit(const NewsListLoadingFirstPage());
    await _fetchArticles(page: 1);

    _isLoading = false;
  }

  Future<void> loadNextPage() async {
    if (_isLoading || !_hasMore) return;
    _isLoading = true;

    emit(
      NewsListLoadingMore(
        articles: _articles,
        activeSourceIds: _activeSourceIds,
        page: _page,
        hasMore: _hasMore,
      ),
    );

    await _fetchArticles(page: _page + 1);

    _isLoading = false;
  }

  Future<void> refresh() async {
    if (_isLoading) return;
    _isLoading = true;

    emit(
      NewsListRefreshing(
        articles: _articles,
        activeSourceIds: _activeSourceIds,
        page: _page,
        hasMore: _hasMore,
      ),
    );

    await _fetchArticles(page: 1, isRefresh: true);

    _isLoading = false;
  }

  Future<void> updateSourceFilter(Set<String> sourceIds) async {
    if (_isLoading) return;
    _isLoading = true;

    emit(const NewsListLoadingFirstPage());

    await _fetchArticles(page: 1, sourceIds: sourceIds);

    _isLoading = false;
  }

  Future<void> _fetchArticles({
    required int page,
    bool isRefresh = false,
    Set<String>? sourceIds,
  }) async {
    try {
      
      print(
        '>>>>>>>>>>>>>>> _fetchArticles called with page: $page, isRefresh: $isRefresh',
      );
      final currentSourceIds = sourceIds ?? _activeSourceIds;

      final result = await getTopHeadlines(
        page: page,
        pageSize: 10,
        sourceIds: currentSourceIds.isNotEmpty
            ? currentSourceIds.toList()
            : null,
      );

      result.fold(
        (failure) {
          
          print('>>>>>>>>>>>>>>>>> API Error: ${failure.message}');
          if (_articles.isNotEmpty) {
            emit(
              NewsListError(
                failure.message,
                articles: _articles,
                activeSourceIds: _activeSourceIds,
                page: _page,
                hasMore: _hasMore,
              ),
            );
          } else {
            emit(NewsListError(failure.message));
          }
        },
        (articles) {
          print(
            '>>>>>>>>>>> API Success: ${articles.length} articles received',
          );
          final hasMore = articles.length == 10;
          final effectiveSourceIds = sourceIds ?? _activeSourceIds;

          if (articles.isEmpty && page == 1) {
            emit(const NewsListEmpty());
            return;
          }

          if (isRefresh || page == 1) {
            
            _articles = articles;
            _page = page;
            _hasMore = hasMore;
            _activeSourceIds = effectiveSourceIds;

            emit(
              NewsListPageLoaded(
                articles: _articles,
                activeSourceIds: _activeSourceIds,
                page: _page,
                hasMore: _hasMore,
              ),
            );
          } else {
            
            _articles = [..._articles, ...articles];
            _page = page;
            _hasMore = hasMore;

            emit(
              NewsListPageLoaded(
                articles: _articles,
                activeSourceIds: _activeSourceIds,
                page: _page,
                hasMore: _hasMore,
              ),
            );
          }
        },
      );
    } catch (e) {
      
      emit(
        NewsListError(
          'An unexpected error occurred',
          articles: _articles,
          activeSourceIds: _activeSourceIds,
          page: _page,
          hasMore: _hasMore,
        ),
      );
    }
  }
}
