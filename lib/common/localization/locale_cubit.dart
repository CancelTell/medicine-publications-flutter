import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pubmed_catalog/common/settings/settings_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._settings) : super(_settings.locale);

  final SettingsStorage _settings;

  static const Locale russian = Locale('ru');
  static const Locale english = Locale('en');

  Future<void> toggle() async {
    final next = state.languageCode == russian.languageCode ? english : russian;

    emit(next);
    await _settings.setLocale(next);
  }
}
