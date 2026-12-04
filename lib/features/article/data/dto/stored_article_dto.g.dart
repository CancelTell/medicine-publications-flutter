// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_article_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredArticleDto _$StoredArticleDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredArticleDto', json, ($checkedConvert) {
      final val = StoredArticleDto(
        pmid: $checkedConvert('pmid', (v) => (v as num).toInt()),
        title: $checkedConvert('title', (v) => v as String),
        authors: $checkedConvert(
          'authors',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        description: $checkedConvert('description', (v) => v as String),
        type: $checkedConvert('type', (v) => v as String),
        publishedAt: $checkedConvert(
          'publishedAt',
          (v) => DateTime.parse(v as String),
        ),
        relatedIds: $checkedConvert(
          'relatedIds',
          (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$StoredArticleDtoToJson(StoredArticleDto instance) =>
    <String, dynamic>{
      'pmid': instance.pmid,
      'title': instance.title,
      'authors': instance.authors,
      'description': instance.description,
      'type': instance.type,
      'publishedAt': instance.publishedAt.toIso8601String(),
      'relatedIds': instance.relatedIds,
    };
