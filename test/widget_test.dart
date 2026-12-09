import 'package:flutter_test/flutter_test.dart';
import 'package:techalpha_business_card/main.dart';

void main() {
  testWidgets('business card displays TechAlpha Hub', (tester) async {
    await tester.pumpWidget(const TechAlphaCardApp());
    expect(find.text('TECHALPHA HUB'), findsOneWidget);
    expect(find.text('TREASURE IDEM'), findsOneWidget);
  });
}
