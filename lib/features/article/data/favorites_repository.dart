import 'dart:convert';

import 'package:pubmed_catalog/common/platform/file_export.dart';
import 'package:pubmed_catalog/features/article/data/data_sources/i_local_article_data_source.dart';
import 'package:pubmed_catalog/features/article/data/mappers/stored_article_mapper.dart';
import 'package:pubmed_catalog/features/article/domain/article_model.dart';
import 'package:pubmed_catalog/features/article/domain/i_favorites_repository.dart';

final class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._local);

  final ILocalArticleDataSource _local;

  static const String _fileName = 'medicine_publications_favorites.json';

  @override
  Future<List<ArticleModel>> getAll() async => [
    for (final item in await _local.getFavorites()) item.toModel(),
  ];

  @override
  Future<void> saveAll(List<ArticleModel> items) =>
      _local.saveFavorites([for (final item in items) item.toStored()]);

  @override
  Future<ExportResult> export(List<ArticleModel> items) async {
    try {
      final data = [for (final item in items) item.toStored().toJson()];

      final content = const JsonEncoder.withIndent('  ').convert(data);

      return await exportTextFile(_fileName, '$content\n');
    } on Object catch (error) {
      return ExportFailed(error.toString());
    }
  }
}
