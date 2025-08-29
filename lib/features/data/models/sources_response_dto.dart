import 'package:json_annotation/json_annotation.dart';
import 'source_dto.dart';

part 'sources_response_dto.g.dart';

@JsonSerializable()
class SourcesResponseDto {
  final String? status;
  final List<SourceDto>? sources;

  SourcesResponseDto({
    this.status,
    this.sources,
  });

  factory SourcesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SourcesResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SourcesResponseDtoToJson(this);
}
