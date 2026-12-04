import 'package:pubmed_catalog/features/article/data/dto/stored_article_dto.dart';

abstract interface class ILocalArticleDataSource {
  Future<List<StoredArticleDto>?> getPage({
    required int offset,
    required int limit,
  });

  Future<void> savePage({
    required int offset,
    required int limit,
    required List<StoredArticleDto> items,
  });

  Future<List<StoredArticleDto>> getFavorites();

  Future<void> saveFavorites(List<StoredArticleDto> items);
}
