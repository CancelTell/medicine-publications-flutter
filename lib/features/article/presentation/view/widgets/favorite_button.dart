import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pubmed_catalog/features/article/domain/article_model.dart';
import 'package:pubmed_catalog/features/article/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:pubmed_catalog/l10n/app_localizations.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final selected = context.watch<FavoritesCubit>().contains(article.pmid);

    return IconButton(
      onPressed: () => _toggle(context),
      tooltip: selected ? l10n.actionRemoveFavorite : l10n.actionAddFavorite,
      icon: Icon(selected ? Icons.star : Icons.star_border),
    );
  }

  Future<void> _toggle(BuildContext context) async {
    final cubit = context.read<FavoritesCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);

    try {
      await cubit.toggle(article);
    } on Exception {
      if (!context.mounted) return;

      messenger.showSnackBar(SnackBar(content: Text(l10n.favoritesSaveFailed)));
    }
  }
}
