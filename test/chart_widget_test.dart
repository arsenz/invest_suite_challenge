import 'package:chart/chart.dart';
import 'package:core/core.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fixnum/fixnum.dart';



void main() {
  testWidgets('Renders LineChart when valid history data is provided', (tester) async {
    // 1. Arrange: Create Portfolio with History Data
    final historyPoints = [
      PricePoint()
        ..timestamp = Int64(DateTime(2023, 1, 1).millisecondsSinceEpoch)
        ..value = (Money()..amount = Int64(10000)..decimalPoints = 2..currency = Currency.USD),
      PricePoint()
        ..timestamp = Int64(DateTime(2023, 1, 2).millisecondsSinceEpoch)
        ..value = (Money()..amount = Int64(12000)..decimalPoints = 2..currency = Currency.USD),
      PricePoint()
        ..timestamp = Int64(DateTime(2023, 1, 3).millisecondsSinceEpoch)
        ..value = (Money()..amount = Int64(11000)..decimalPoints = 2..currency = Currency.USD),
    ];

    final portfolio = PortfolioOverview()..history.addAll(historyPoints);

    // 2. Act: Pump the widget inside a MaterialApp (required for Theme lookups)
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          colorScheme: const ColorScheme.light(
            primary: Colors.blue,
            secondary: Colors.green,
            tertiary: Colors.orange,
          ),
        ),
        home: Scaffold(
          body: InteractivePortfolioChart(portfolio: portfolio),
        ),
      ),
    );

    // 3. Assert
    // Verify the "No history" text is GONE
    expect(find.text("No history data available"), findsNothing);

    // Verify the LineChart widget is PRESENT
    // Note: finding specific text (labels) inside fl_chart is difficult as they are painted on a canvas.
    // Finding the widget type confirms the chart logic executed and rendered the chart component.
    expect(find.byType(LineChart), findsOneWidget);
  });
}