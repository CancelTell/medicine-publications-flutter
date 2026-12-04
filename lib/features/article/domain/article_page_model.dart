import 'package:pubmed_catalog/features/article/domain/article_model.dart';

final class ArticlePageModel {
  const ArticlePageModel({required this.items, required this.fromCache});

  final List<ArticleModel> items;
  final bool fromCache;
}
