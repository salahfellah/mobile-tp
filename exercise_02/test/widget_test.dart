import 'package:exercise_02/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('profile screen is the default route', (tester) async {
    await tester.pumpWidget(const MultiScreenProviderApp());

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Profile Overview'), findsOneWidget);
  });
}
