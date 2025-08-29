import 'package:news_app/features/data/models/article_dto.dart';
import 'package:news_app/features/domain/entities/news_article.dart';
import 'package:news_app/features/domain/entities/source.dart';

extension ArticleMapper on ArticleDto {
  NewsArticle toEntity() {
    return NewsArticle(
      id: _generateId(url ?? ''),
      title: title ?? 'No title',
      description: description,
      content: content,
      source: Source(
        id: source?.id ?? 'unknown',
        name: source?.name ?? 'Unknown Source',
      ),
      publishedAt: _parseDate(publishedAt),
      imageUrl: urlToImage,
      url: url ?? '',
    );
  }

  String _generateId(String url) {
    return url.hashCode.toString();
  }

  DateTime _parseDate(String? dateString) {
    if (dateString == null) return DateTime.now();
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return DateTime.now();
    }
  }
}
