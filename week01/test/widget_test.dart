import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:profile_dashboard/main.dart';

void main() {
  testWidgets('Profile Dashboard renders all required elements', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // AppBar
    expect(find.text('Layout Practice'), findsOneWidget);

    // Profile section
    expect(find.byType(CircleAvatar), findsOneWidget);
    expect(find.text('Supasin Srisawat'), findsOneWidget);
    expect(find.text('Flutter Learner'), findsOneWidget);

    // Statistics cards
    expect(find.byIcon(Icons.code), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    expect(find.text('Projects'), findsOneWidget);

    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.text('15'), findsOneWidget);
    expect(find.text('Tasks Done'), findsOneWidget);

    // Action buttons
    expect(find.byIcon(Icons.play_arrow), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);

    expect(find.byIcon(Icons.bar_chart), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
  });
}
