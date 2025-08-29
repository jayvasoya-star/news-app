import 'package:equatable/equatable.dart';
import 'source.dart';

class NewsArticle extends Equatable {
  final String id;
  final String title;
  final String? description;
  final String? content;
  final Source source;
  final DateTime publishedAt;
  final String? imageUrl;
  final String url;

  const NewsArticle({
    required this.id,
    required this.title,
    required this.source,
    required this.publishedAt,
    required this.url,
    this.description,
    this.content,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        content,
        source,
        publishedAt,
        imageUrl,
        url,
      ];
}