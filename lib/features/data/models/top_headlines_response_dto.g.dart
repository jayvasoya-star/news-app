// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_headlines_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TopHeadlinesResponseDto _$TopHeadlinesResponseDtoFromJson(
  Map<String, dynamic> json,
) => TopHeadlinesResponseDto(
  status: json['status'] as String?,
  totalResults: (json['totalResults'] as num?)?.toInt(),
  articles: (json['articles'] as List<dynamic>?)
      ?.map((e) => ArticleDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TopHeadlinesResponseDtoToJson(
  TopHeadlinesResponseDto instance,
) => <String, dynamic>{
  'status': instance.status,
  'totalResults': instance.totalResults,
  'articles': instance.articles,
};
