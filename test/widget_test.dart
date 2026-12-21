import 'package:flutter_test/flutter_test.dart';
import 'package:jaylircy/app.dart';

void main() {
  testWidgets('JaylircyApp builds without error', (WidgetTester tester) async {
    await tester.pumpWidget(const JaylircyApp());
  });
}
