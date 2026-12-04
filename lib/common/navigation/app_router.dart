import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pubmed_catalog/common/layout/adaptive_shell.dart';
import 'package:pubmed_catalog/common/widgets/app_scaffold.dart';
import 'package:pubmed_catalog/features/article/presentation/view/article_detail_screen.dart';
import 'package:pubmed_catalog/features/article/presentation/view/article_home_screen.dart';
import 'package:pubmed_catalog/features/article/presentation/view/favorites_screen.dart';
import 'package:pubmed_catalog/l10n/app_localizations.dart';

abstract final class AppRoutes {
  static const String list = '/';
  static const String favorites = '/favorites';

  static String detail(int pmid) => '/article/$pmid';
}

abstract final class AppRouter {
  static final GoRouter router = _create();

  static GoRouter _create() {
    GoRouter.optionURLReflectsImperativeAPIs = true;

    return GoRouter(
      initialLocation: AppRoutes.list,
      routes: [
        ShellRoute(
          builder: (context, state, child) => AdaptiveShell(child: child),
          routes: [
            GoRoute(
              path: AppRoutes.list,
              builder: (context, state) => const ArticleHomeScreen(),
              routes: [
                GoRoute(
                  path: 'favorites',
                  builder: (context, state) => const FavoritesScreen(),
                ),
                GoRoute(
                  path: 'article/:id',
                  builder: (context, state) {
                    final pmid = int.tryParse(state.pathParameters['id']!);

                    return pmid == null
                        ? const _NotFoundScreen()
                        : ArticleDetailScreen(key: ValueKey(pmid), pmid: pmid);
                  },
                ),
              ],
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => const _NotFoundScreen(),
    );
  }
}

class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Center(child: Text(AppLocalizations.of(context).pageNotFound)),
    );
  }
}
