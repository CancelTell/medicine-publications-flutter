import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pubmed_catalog/common/platform/export_result.dart';
import 'package:pubmed_catalog/features/article/domain/article_model.dart';
import 'package:pubmed_catalog/features/article/domain/i_favorites_repository.dart';

class FavoritesCubit extends Cubit<List<ArticleModel>> {
  FavoritesCubit(this._repository) : super(const []);

  final IFavoritesRepository _repository;

  Future<void>? _loadFuture;
  Future<void> _pending = Future<void>.value();

  Future<void> load() => _loadFuture ??= _load();

  Future<void> _load() async {
    final items = await _repository.getAll();

    if (isClosed) return;

    emit(List<ArticleModel>.unmodifiable(items));
  }

  bool contains(int pmid) => state.any((item) => item.pmid == pmid);

  Future<void> toggle(ArticleModel article) {
    final operation = _pending.then((_) => _toggle(article));

    _pending = operation.then<void>(
      (_) {},
      onError: (Object error, StackTrace stackTrace) {},
    );

    return operation;
  }

  Future<void> _toggle(ArticleModel article) async {
    await load();

    if (isClosed) return;

    final next = contains(article.pmid)
        ? [
            for (final item in state)
              if (item.pmid != article.pmid) item,
          ]
        : [...state, article];

    await _repository.saveAll(next);

    if (isClosed) return;

    emit(List<ArticleModel>.unmodifiable(next));
  }

  Future<ExportResult> export() async {
    try {
      await load();
      await _pending;

      return await _repository.export(state);
    } on Object catch (error) {
      return ExportFailed(error.toString());
    }
  }
}
