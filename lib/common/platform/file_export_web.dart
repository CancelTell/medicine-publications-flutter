import 'dart:async';
import 'dart:js_interop';

import 'package:pubmed_catalog/common/platform/export_result.dart';
import 'package:web/web.dart' as web;

Future<ExportResult> exportTextFile(String fileName, String content) async {
  try {
    final blob = web.Blob(
      [content.toJS].toJS,
      web.BlobPropertyBag(type: 'application/json;charset=utf-8'),
    );

    final url = web.URL.createObjectURL(blob);

    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = fileName;

    try {
      web.document.body?.append(anchor);
      anchor.click();
    } finally {
      anchor.remove();

      unawaited(
        Future<void>.delayed(
          const Duration(seconds: 1),
          () => web.URL.revokeObjectURL(url),
        ),
      );
    }

    return const Downloaded();
  } on Object catch (error) {
    return ExportFailed(error.toString());
  }
}
