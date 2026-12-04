import 'package:pubmed_catalog/common/network/load_exception.dart';
import 'package:pubmed_catalog/features/article/data/data_sources/i_article_data_source.dart';
import 'package:pubmed_catalog/features/article/data/data_sources/i_local_article_data_source.dart';
import 'package:pubmed_catalog/features/article/data/mappers/article_links_mapper.dart';
import 'package:pubmed_catalog/features/article/data/mappers/article_mapper.dart';
import 'package:pubmed_catalog/features/article/data/mappers/stored_article_mapper.dart';
import 'package:pubmed_catalog/features/article/domain/article_model.dart';
import 'package:pubmed_catalog/features/article/domain/article_page_model.dart';
import 'package:pubmed_catalog/features/article/domain/i_article_repository.dart';

final class ArticleRepository implements IArticleRepository {
  const ArticleRepository(this._network, this._local);

  final IArticleDataSource _network;
  final ILocalArticleDataSource _local;

  static const String _defaultQuery = 'medicine';
  static const int _searchLimit = 20;

  @override
  Future<ArticlePageModel> getArticles({int offset = 0, int limit = 20}) async {
    try {
      final items = await _search(_defaultQuery, offset: offset, limit: limit);

      await _local.savePage(
        offset: offset,
        limit: limit,
        items: [for (final item in items) item.toStored()],
      );

      return ArticlePageModel(items: items, fromCache: false);
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }

      final cached = await _local.getPage(offset: offset, limit: limit);

      if (cached == null) {
        rethrow;
      }

      return ArticlePageModel(
        items: [for (final item in cached) item.toModel()],
        fromCache: true,
      );
    }
  }

  @override
  Future<List<ArticleModel>> searchArticles(String query) async {
    final normalized = query.trim();

    if (normalized.isEmpty) {
      final page = await getArticles();
      return page.items;
    }

    return _search(normalized, offset: 0, limit: _searchLimit);
  }

  Future<List<ArticleModel>> _search(
    String query, {
    required int offset,
    required int limit,
  }) async {
    final response = await _network.searchArticles(
      query: query,
      offset: offset,
      limit: limit,
    );

    final ids = response.result.ids;

    if (ids.isEmpty) {
      return [];
    }

    final articles = await _network.getArticles(ids);

    return [for (final article in articles) article.toModel()];
  }

  @override
  Future<List<ArticleModel>> getRelated(List<int> ids) async {
    if (ids.isEmpty) {
      return [];
    }

    final articles = await _network.getArticles([
      for (final id in ids) id.toString(),
    ]);

    return [for (final article in articles) article.toModel()];
  }

  @override
  Future<ArticleModel?> getArticle(int pmid) async {
    if (pmid <= 0) return null;

    final id = pmid.toString();

    try {
      final abstract = await _network.getAbstract(id);

      if (abstract.pmid == null) {
        return null;
      }

      if (abstract.pmid != id) {
        throw const BadResponseException();
      }

      final articles = await _network.getArticles([id]);

      if (articles.length != 1 || articles.single.pmid != id) {
        throw const BadResponseException();
      }

      var relatedIds = const <int>[];

      try {
        final links = await _network.getRelatedArticles(id);
        relatedIds = links.relatedIds(currentPmid: pmid);
      } on LoadException {
        relatedIds = const [];
      }

      return articles.single.toModel(
        description: abstract.text,
        relatedIds: relatedIds,
      );
    } on NotFoundException {
      return null;
    }
  }
}
