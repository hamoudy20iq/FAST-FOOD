import 'package:fast_food/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('FAST FOOD home screen renders in Arabic', (tester) async {
    await tester.pumpWidget(const FastFoodApp());

    expect(find.text('FAST FOOD'), findsOneWidget);
    expect(find.text('التصنيفات'), findsOneWidget);
    expect(find.text('الأكثر طلباً'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
  });

  testWidgets('bottom navigation opens cart and profile', (tester) async {
    await tester.pumpWidget(const FastFoodApp());

    await tester.tap(find.text('السلة'));
    await tester.pumpAndSettle();
    expect(find.text('سلة مشترياتك'), findsOneWidget);

    await tester.tap(find.text('حسابي'));
    await tester.pumpAndSettle();
    expect(find.text('ضيفنا العزيز'), findsOneWidget);
  });
}
