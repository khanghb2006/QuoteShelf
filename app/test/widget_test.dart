import 'package:flutter_test/flutter_test.dart';
import 'package:quoteshelf/main.dart';

void main() {
  testWidgets('Home shows app name', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Sổ Câu Hay'), findsOneWidget);
  });
}
