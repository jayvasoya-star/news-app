import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/di/service_locator.dart';
import 'package:news_app/features/domain/entities/news_article.dart';
import 'package:news_app/features/presentation/cubit/news_list/news_list_cubit.dart';
import 'package:news_app/features/presentation/cubit/news_list/news_list_state.dart';
import 'package:news_app/features/presentation/widgets/article_item.dart';
import 'package:news_app/features/presentation/widgets/error_widget.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';

class NewsListPage extends StatefulWidget {
  const NewsListPage({super.key});

  @override
  State<NewsListPage> createState() => _NewsListPageState();
}

class _NewsListPageState extends State<NewsListPage> {
  final _scrollController = ScrollController();
  late NewsListCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = sl<NewsListCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.loadFirstPage();
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      cubit.loadNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('News Headlines')),
      body: BlocBuilder<NewsListCubit, NewsListState>(
        bloc: cubit,
        builder: (context, state) {
          print('Current state: ${state.runtimeType}');

          if (state is NewsListInitial || state is NewsListLoadingFirstPage) {
            return const LoadingIndicator();
          }

          if (state is NewsListError) {
            return Center(
              child: AppErrorWidget(
                message: state.message,
                onRetry: () => state.articles.isEmpty
                    ? cubit.loadFirstPage()
                    : cubit.refresh(),
              ),
            );
          }

          if (state is NewsListEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('No articles found'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => cubit.refresh(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is NewsListLoadingMore) {
            return _buildArticleList(state.articles, true);
          }

          if (state is NewsListRefreshing) {
            return _buildArticleList(state.articles, false);
          }

          if (state is NewsListPageLoaded) {
            return _buildArticleList(state.articles, false);
          }

          return const Center(child: Text('Unexpected state'));
        },
      ),
    );
  }

  Widget _buildArticleList(List<NewsArticle> articles, bool isLoadingMore) {
    if (articles.isEmpty) {
      return const Center(child: Text('No articles available'));
    }

    return RefreshIndicator(
      onRefresh: () => cubit.refresh(),
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: articles.length + (isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == articles.length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final article = articles[index];
          return ArticleItem(article: article, onTap: () {});
        },
      ),
    );
  }
}
