import 'package:exercise_05/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('login screen renders', (tester) async {
    await tester.pumpWidget(const SecureVaultApp());

    expect(find.text('Secure Vault'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
  });
}
