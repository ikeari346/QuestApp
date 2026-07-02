import 'package:flutter/foundation.dart';

/// Global application state.
///
/// Mirrors the FlutterFlow `FFAppState` pattern so exported code can share
/// the same state container without refactoring.
class FFAppState extends ChangeNotifier {
  FFAppState();

  static FFAppState of(dynamic context) {
    // Exported FlutterFlow widgets expect this helper. Wire to Provider when
    // integrating generated pages.
    throw UnimplementedError(
      'Use Provider.of<FFAppState>(context) or context.watch<FFAppState>().',
    );
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }
}
