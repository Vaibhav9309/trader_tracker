import 'package:flutter_test/flutter_test.dart';
import 'package:trade_tracker/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TradeTrackerApp());
    expect(find.byType(TradeTrackerApp), findsOneWidget);
  });
}
