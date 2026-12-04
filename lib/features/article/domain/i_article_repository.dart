import 'package:pubmed_catalog/features/article/domain/article_model.dart';
import 'package:pubmed_catalog/features/article/domain/article_page_model.dart';

abstract interface class IArticleRepository {
  Future<ArticlePageModel> getArticles({int offset = 0, int limit = 20});

  Future<ArticleModel?> getArticle(int pmid);

  Future<List<ArticleModel>> searchArticles(String query);

  Future<List<ArticleModel>> getRelated(List<int> ids);
}
