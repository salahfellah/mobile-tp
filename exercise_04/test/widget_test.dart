import 'package:exercise_04/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('attendance dashboard renders', (tester) async {
    await tester.pumpWidget(const AttendanceApp());

    expect(find.text('Attendance'), findsOneWidget);
    expect(find.text('Class Average'), findsOneWidget);
  });
}
