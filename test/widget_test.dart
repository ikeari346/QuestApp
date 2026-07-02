import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:quest_app/app_state.dart';
import 'package:quest_app/features/home/presentation/home_page/home_page_widget.dart';

void main() {
  testWidgets('Home page renders welcome message', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<FFAppState>(
        create: (_) => FFAppState(),
        child: const MaterialApp(
          home: HomePageWidget(),
        ),
      ),
    );

    expect(find.text('Welcome to QuestApp'), findsOneWidget);
  });
}
