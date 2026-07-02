import 'package:flutter/material.dart';

import '../features/home/presentation/home_page/home_page_widget.dart';
import '../flutter_flow/flutter_flow_theme.dart';
import 'theme/app_theme.dart';

class QuestApp extends StatelessWidget {
  const QuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuestApp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const HomePageWidget(),
      builder: (context, child) {
        FlutterFlowTheme.init(context);
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
