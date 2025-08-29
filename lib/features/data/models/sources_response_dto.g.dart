// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sources_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SourcesResponseDto _$SourcesResponseDtoFromJson(Map<String, dynamic> json) =>
    SourcesResponseDto(
      status: json['status'] as String?,
      sources: (json['sources'] as List<dynamic>?)
          ?.map((e) => SourceDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SourcesResponseDtoToJson(SourcesResponseDto instance) =>
    <String, dynamic>{'status': instance.status, 'sources': instance.sources};
