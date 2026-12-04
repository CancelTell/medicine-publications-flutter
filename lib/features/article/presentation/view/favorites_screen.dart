import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pubmed_catalog/common/widgets/app_scaffold.dart';
import 'package:pubmed_catalog/features/article/domain/article_model.dart';
import 'package:pubmed_catalog/features/article/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:pubmed_catalog/features/article/presentation/view/widgets/article_card.dart';
import 'package:pubmed_catalog/features/article/presentation/view/widgets/favorite_button.dart';
import 'package:pubmed_catalog/l10n/app_localizations.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<FavoritesCubit, List<ArticleModel>>(
      builder: (context, items) => AppScaffold(
        body: items.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(l10n.favoritesEmpty, textAlign: TextAlign.center),
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final article = items[index];

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: ArticleCard(article: article)),
                      FavoriteButton(article: article),
                    ],
                  );
                },
              ),
      ),
    );
  }
}
