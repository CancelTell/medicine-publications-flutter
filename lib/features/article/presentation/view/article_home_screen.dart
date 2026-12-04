import 'package:flutter/material.dart';
import 'package:pubmed_catalog/common/layout/breakpoints.dart';
import 'package:pubmed_catalog/features/article/presentation/view/article_list_screen.dart';
import 'package:pubmed_catalog/l10n/app_localizations.dart';

class ArticleHomeScreen extends StatelessWidget {
  const ArticleHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Breakpoints.isExpanded(context)) {
      return const ArticleListScreen();
    }

    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            AppLocalizations.of(context).selectRecordHint,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
