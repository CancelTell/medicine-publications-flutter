import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pubmed_catalog/common/platform/export_result.dart';

Future<ExportResult> exportTextFile(String fileName, String content) async {
  try {
    Directory? downloads;

    try {
      downloads = await getDownloadsDirectory();
    } on UnsupportedError {
      downloads = null;
    }

    final directory = downloads ?? await getApplicationDocumentsDirectory();

    await directory.create(recursive: true);

    final file = File('${directory.path}${Platform.pathSeparator}$fileName');

    await file.writeAsString(content, flush: true);

    return SavedTo(file.path);
  } on MissingPluginException {
    return const NotSupported();
  } on UnsupportedError {
    return const NotSupported();
  } on FileSystemException catch (error) {
    return ExportFailed(error.message);
  } on Object catch (error) {
    return ExportFailed(error.toString());
  }
}
