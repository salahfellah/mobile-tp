import 'package:exercise_01/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('dashboard renders key sections', (tester) async {
    await tester.pumpWidget(const SmartHomeApp());

    expect(find.text('Smart Home'), findsOneWidget);
    expect(find.text('Power Usage'), findsOneWidget);
    expect(find.text('Smart Lights'), findsOneWidget);
  });
}
