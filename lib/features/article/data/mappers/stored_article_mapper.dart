import 'package:pubmed_catalog/features/article/data/dto/stored_article_dto.dart';
import 'package:pubmed_catalog/features/article/domain/article_model.dart';
import 'package:pubmed_catalog/features/article/domain/article_type.dart';

extension ArticleModelStoredMapper on ArticleModel {
  StoredArticleDto toStored() => StoredArticleDto(
    pmid: pmid,
    title: title,
    authors: authors,
    description: description,
    type: type.name,
    publishedAt: publishedAt,
    relatedIds: relatedIds,
  );
}

extension StoredArticleDtoMapper on StoredArticleDto {
  ArticleModel toModel() => ArticleModel(
    pmid: pmid,
    title: title,
    authors: List<String>.unmodifiable(authors),
    description: description,
    type: _typesByName[type] ?? ArticleType.research,
    publishedAt: publishedAt,
    relatedIds: List<int>.unmodifiable(relatedIds),
  );
}

final Map<String, ArticleType> _typesByName = ArticleType.values.asNameMap();
