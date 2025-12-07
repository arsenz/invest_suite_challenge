import 'package:chart/chart.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:fixnum/fixnum.dart';


void main() {
  group('AssetList Widget Tests', () {
    
    // Helper to create a testable Money object
    Money createMoney(int amount) {
      return Money()
        ..amount = Int64(amount)
        ..decimalPoints = 2
        ..currency = Currency.USD;
    }

    // Common setup variables
    late NumberFormat moneyFormatter;
    
    setUp(() {
      moneyFormatter = NumberFormat.currency(symbol: '\$');
    });

    testWidgets('1. Renders list of assets with correct names and prices', (tester) async {
      // Arrange
      final portfolio = PortfolioOverview()
        ..assets.addAll([
          Asset()
            ..name = "Bitcoin"
            ..symbol = "BTC"
            ..currentPrice = createMoney(4500000), // $45,000.00
          Asset()
            ..name = "Apple"
            ..symbol = "AAPL"
            ..currentPrice = createMoney(15000),   // $150.00
        ]);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AssetList(
              portfolio: portfolio,
              moneyFormatter: moneyFormatter,
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('Bitcoin'), findsOneWidget);
      expect(find.text('Apple'), findsOneWidget);
      expect(find.text('\$45,000.00'), findsOneWidget);
      expect(find.text('\$150.00'), findsOneWidget);
      expect(find.byType(Container), findsNWidgets(2)); // 2 List items
    });

    testWidgets('2. Renders empty list gracefully when no assets exist', (tester) async {
      // Arrange
      final emptyPortfolio = PortfolioOverview(); // No assets

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AssetList(
              portfolio: emptyPortfolio,
              moneyFormatter: moneyFormatter,
            ),
          ),
        ),
      );

      // Assert
      expect(find.byType(Container), findsNothing); // Should be no list items
      expect(find.byIcon(Icons.currency_bitcoin), findsNothing);
    });

    testWidgets('3. Renders with correct Theme colors (CardColor)', (tester) async {
      // Arrange
      final portfolio = PortfolioOverview()
        ..assets.add(
          Asset()
            ..name = "Test Coin"
            ..currentPrice = createMoney(100),
        );

      // We define a specific card color to test against
      const testCardColor = Colors.purple;
      const testDividerColor = Colors.yellow;

      await tester.pumpWidget(
        MaterialApp(
          // Inject the specific theme
          theme: ThemeData(
            cardColor: testCardColor,
            dividerColor: testDividerColor,
          ),
          home: Scaffold(
            body: AssetList(
              portfolio: portfolio,
              moneyFormatter: moneyFormatter,
            ),
          ),
        ),
      );

      // Act
      final containerFinder = find.ancestor(
        of: find.text('Test Coin'),
        matching: find.byType(Container),
      ).first;

      // Assert
      final container = tester.widget<Container>(containerFinder);
      final decoration = container.decoration as BoxDecoration;

      expect(decoration.color, testCardColor);
      expect(decoration.border?.top.color, testDividerColor); // Check border color
    });
  });
}