import 'package:flutter/material.dart';
import 'package:pubmed_catalog/app.dart';
import 'package:pubmed_catalog/common/settings/settings_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final settings = await SettingsStorage.create();

  runApp(App(settings: settings));
}
