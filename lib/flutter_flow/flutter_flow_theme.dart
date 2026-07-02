import 'package:flutter/material.dart';

import '../app/theme/app_theme.dart';

/// Lightweight FlutterFlow-style theme accessor.
///
/// FlutterFlow exports expect `FlutterFlowTheme.of(context)` with color getters.
/// This bridge maps Material 3 [ThemeData] colors to that API until FF exports
/// replace or extend this file.
class FlutterFlowTheme {
  FlutterFlowTheme(this._context);

  final BuildContext _context;

  static FlutterFlowTheme of(BuildContext context) => FlutterFlowTheme(context);

  static void init(BuildContext context) {
    of(context);
  }

  ColorScheme get _scheme => Theme.of(_context).colorScheme;

  Color get primary => _scheme.primary;
  Color get secondary => _scheme.secondary;
  Color get tertiary => _scheme.tertiary;
  Color get alternate => _scheme.outline;
  Color get primaryText => _scheme.onSurface;
  Color get secondaryText => _scheme.onSurfaceVariant;
  Color get primaryBackground => _scheme.surface;
  Color get secondaryBackground => _scheme.surfaceContainerHighest;
  Color get accent1 => _scheme.primaryContainer;
  Color get accent2 => _scheme.secondaryContainer;
  Color get accent3 => _scheme.tertiaryContainer;
  Color get accent4 => _scheme.surfaceContainerHigh;
  Color get success => const Color(0xFF249689);
  Color get warning => const Color(0xFFF9CF58);
  Color get error => _scheme.error;
  Color get info => _scheme.primary;

  TextStyle get headlineLarge => Theme.of(_context).textTheme.headlineLarge!;
  TextStyle get headlineMedium => Theme.of(_context).textTheme.headlineMedium!;
  TextStyle get headlineSmall => Theme.of(_context).textTheme.headlineSmall!;
  TextStyle get titleLarge => Theme.of(_context).textTheme.titleLarge!;
  TextStyle get titleMedium => Theme.of(_context).textTheme.titleMedium!;
  TextStyle get titleSmall => Theme.of(_context).textTheme.titleSmall!;
  TextStyle get bodyLarge => Theme.of(_context).textTheme.bodyLarge!;
  Color get seedColor => AppTheme.seedColor;
}
