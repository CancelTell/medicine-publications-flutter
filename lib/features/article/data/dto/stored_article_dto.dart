import 'package:json_annotation/json_annotation.dart';

part 'stored_article_dto.g.dart';

@JsonSerializable(createToJson: true)
class StoredArticleDto {
  const StoredArticleDto({
    required this.pmid,
    required this.title,
    required this.authors,
    required this.description,
    required this.type,
    required this.publishedAt,
    required this.relatedIds,
  });

  factory StoredArticleDto.fromJson(Map<String, dynamic> json) =>
      _$StoredArticleDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StoredArticleDtoToJson(this);

  final int pmid;
  final String title;
  final List<String> authors;
  final String description;
  final String type;
  final DateTime publishedAt;
  final List<int> relatedIds;
}
