/// App-level action blocks.
///
/// FlutterFlow exports shared actions to this file. Keep custom business logic
/// in [../custom_code/actions/] and call it from here when needed.
library;

import 'package:flutter/material.dart';

Future<void> showAppSnackBar(
  BuildContext context, {
  required String message,
}) async {
  if (!context.mounted) {
    return;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}
