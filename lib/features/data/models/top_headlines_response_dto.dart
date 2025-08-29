import 'package:json_annotation/json_annotation.dart';
import 'article_dto.dart';

part 'top_headlines_response_dto.g.dart';

@JsonSerializable()
class TopHeadlinesResponseDto {
  final String? status;
  final int? totalResults;
  final List<ArticleDto>? articles;

  TopHeadlinesResponseDto({
    this.status,
    this.totalResults,
    this.articles,
  });

  factory TopHeadlinesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$TopHeadlinesResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TopHeadlinesResponseDtoToJson(this);
}