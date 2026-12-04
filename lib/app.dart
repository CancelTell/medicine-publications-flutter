import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pubmed_catalog/common/localization/locale_cubit.dart';
import 'package:pubmed_catalog/common/navigation/app_router.dart';
import 'package:pubmed_catalog/common/network/dio_client.dart';
import 'package:pubmed_catalog/common/settings/settings_storage.dart';
import 'package:pubmed_catalog/common/theme/app_theme.dart';
import 'package:pubmed_catalog/common/theme/theme_cubit.dart';
import 'package:pubmed_catalog/features/article/data/api/article_api.dart';
import 'package:pubmed_catalog/features/article/data/article_repository.dart';
import 'package:pubmed_catalog/features/article/data/data_sources/local_article_data_source.dart';
import 'package:pubmed_catalog/features/article/data/data_sources/network_article_data_source.dart';
import 'package:pubmed_catalog/features/article/data/favorites_repository.dart';
import 'package:pubmed_catalog/features/article/domain/i_article_repository.dart';
import 'package:pubmed_catalog/features/article/domain/i_favorites_repository.dart';
import 'package:pubmed_catalog/features/article/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:pubmed_catalog/features/article/presentation/bloc/list/article_list_cubit.dart';
import 'package:pubmed_catalog/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class App extends StatelessWidget {
  const App({super.key, required this.settings});

  final SettingsStorage settings;

  @override
  Widget build(BuildContext context) {
    final local = LocalArticleDataSource(SharedPreferencesAsync());

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<IArticleRepository>(
          create: (_) => ArticleRepository(
            NetworkArticleDataSource(ArticleApi(DioClient.create())),
            local,
          ),
        ),
        RepositoryProvider<IFavoritesRepository>(
          create: (_) => FavoritesRepository(local),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                ArticleListCubit(context.read<IArticleRepository>())..load(),
          ),
          BlocProvider(
            create: (context) =>
                FavoritesCubit(context.read<IFavoritesRepository>())..load(),
          ),
          BlocProvider(create: (_) => ThemeCubit(settings)),
          BlocProvider(create: (_) => LocaleCubit(settings)),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) => BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) => MaterialApp.router(
              routerConfig: AppRouter.router,
              onGenerateTitle: (context) =>
                  AppLocalizations.of(context).appTitle,
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: themeMode,
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
            ),
          ),
        ),
      ),
    );
  }
}
