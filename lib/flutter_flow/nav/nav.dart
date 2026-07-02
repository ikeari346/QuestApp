import 'package:flutter/material.dart';

import 'package:quest_app/features/home/presentation/home_page/home_page_widget.dart';

/// Navigation helpers compatible with FlutterFlow route patterns.
abstract final class AppNavigation {
  static Map<String, WidgetBuilder> get routes => {
        HomePageWidget.routeName: (context) => const HomePageWidget(),
      };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final builder = routes[settings.name];
    if (builder == null) {
      return null;
    }

    return MaterialPageRoute<void>(
      settings: settings,
      builder: builder,
    );
  }
}
