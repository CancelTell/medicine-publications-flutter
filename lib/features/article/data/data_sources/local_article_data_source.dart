import 'dart:convert';

import 'package:pubmed_catalog/features/article/data/data_sources/i_local_article_data_source.dart';
import 'package:pubmed_catalog/features/article/data/dto/stored_article_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class LocalArticleDataSource implements ILocalArticleDataSource {
  LocalArticleDataSource(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const String _favoritesKey = 'favorites';

  static String _pageKey(int offset, int limit) => 'page_${offset}_$limit';

  @override
  Future<List<StoredArticleDto>?> getPage({
    required int offset,
    required int limit,
  }) => _readList(_pageKey(offset, limit));

  @override
  Future<void> savePage({
    required int offset,
    required int limit,
    required List<StoredArticleDto> items,
  }) => _writeList(_pageKey(offset, limit), items);

  @override
  Future<List<StoredArticleDto>> getFavorites() async =>
      await _readList(_favoritesKey) ?? [];

  @override
  Future<void> saveFavorites(List<StoredArticleDto> items) =>
      _writeList(_favoritesKey, items);

  Future<List<StoredArticleDto>?> _readList(String key) async {
    try {
      final source = await _prefs.getString(key);

      if (source == null) {
        return null;
      }

      final list = jsonDecode(source) as List<dynamic>;

      return [
        for (final item in list)
          StoredArticleDto.fromJson(item as Map<String, dynamic>),
      ];
    } on Object {
      return null;
    }
  }

  Future<void> _writeList(String key, List<StoredArticleDto> items) => _prefs
      .setString(key, jsonEncode([for (final item in items) item.toJson()]));
}
