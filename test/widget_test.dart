import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/main.dart';
import 'package:my_portfolio/data/portfolio_data.dart';

void main() {
  testWidgets('App loads and shows name', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text(PortfolioData.name), findsWidgets);
  });
}
