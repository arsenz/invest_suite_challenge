import 'package:core/core.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:core/src/data/protos/portfolio.pb.dart'; // Adjust path if needed
part 'line_touch_data.dart';

class InteractivePortfolioChart extends StatefulWidget {
  final PortfolioOverview portfolio;

  const InteractivePortfolioChart({super.key, required this.portfolio});

  @override
  State<InteractivePortfolioChart> createState() =>
      _InteractivePortfolioChartState();
}

class _InteractivePortfolioChartState extends State<InteractivePortfolioChart> {
  @override
  Widget build(BuildContext context) {
    if (widget.portfolio.history.isEmpty) {
      return const Center(child: Text("No history data available"));
    }

    // We sort by timestamp to ensure the line draws correctly left-to-right
    final history = List<PricePoint>.from(widget.portfolio.history)
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));

    final spots = history.asMap().entries.map((entry) {
      final index = entry.key.toDouble();
      final value = entry.value.value.asDouble;
      return FlSpot(index, value);
    }).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: AspectRatio(
        aspectRatio: 1.5,
        child: LineChart(_mainData(spots, history)),
      ),
    );
  }

  LineChartData _mainData(List<FlSpot> spots, List<PricePoint> history) {
    final moneyFormatter = NumberFormat.compactCurrency(
      symbol: history.first.value.currencySymbol,
    );
    return LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            maxIncluded: false,
            minIncluded: false,
            getTitlesWidget: (value, meta) {
              // Show months on the x axis, but do not repeat
              final index = value.toInt();
              if (index < 0 || index >= history.length) {
                return const SizedBox.shrink();
              }

              final date = DateTime.fromMillisecondsSinceEpoch(
                history[index].timestamp.toInt(),
              );

              bool showLabel = false;
              if (index == 0) {
                showLabel = true;
              } else {
                final prevDate = DateTime.fromMillisecondsSinceEpoch(
                  history[index - 1].timestamp.toInt(),
                );
                if (prevDate.month != date.month) {
                  showLabel = true;
                }
              }

              if (!showLabel) return const SizedBox.shrink();

              return Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  DateFormat.MMM().format(date),
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              );
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            maxIncluded: false,
            minIncluded: false,
            showTitles: true,
            reservedSize: 60,
            getTitlesWidget: (value, meta) {
              return Text(
                moneyFormatter.format(value),
                style: TextStyle(fontSize: 12),
              );
            },
          ),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border.all(
          width: 0,
          color: Colors.white.withValues(alpha: 0.5),
        ),
      ),

      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          color: Theme.of(context).colorScheme.primary,
          barWidth: 2,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.secondary,
                Theme.of(context).colorScheme.tertiary.withOpacity(0.0000001),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
      lineTouchData: lineTouchData(context, moneyFormatter.currencySymbol),
    );
  }
}
