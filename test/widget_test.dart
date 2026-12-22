import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:caply/features/loading/loading_screen.dart';

void main() {
  testWidgets('LoadingScreen shows generating state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoadingScreen()));

    expect(find.text('Generating...'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
