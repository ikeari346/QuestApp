import 'package:flutter/material.dart';

/// Base model class matching the FlutterFlow widget/model pattern.
abstract class FlutterFlowModel<W extends StatefulWidget> {
  BuildContext? _context;
  W? _widget;

  BuildContext? get context => _context;
  W? get widget => _widget;

  void setContext(BuildContext context) => _context = context;
  void setWidget(W widget) => _widget = widget;

  void initState(BuildContext context);
  void dispose();

  void onUpdate() {}
}

/// Creates a page model the same way FlutterFlow-generated widgets do.
T createModel<T extends FlutterFlowModel<W>, W extends StatefulWidget>(
  BuildContext context,
  T Function() builder,
) {
  final model = builder();
  model.setContext(context);
  model.initState(context);
  return model;
}
