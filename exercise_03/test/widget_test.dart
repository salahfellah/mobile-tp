import 'package:exercise_03/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows crypto tracker landing state', (tester) async {
    await tester.pumpWidget(const CryptoTrackerApp());

    expect(find.text('Crypto Tracker'), findsOneWidget);
    expect(find.text('Fetch latest prices'), findsOneWidget);
  });
}
