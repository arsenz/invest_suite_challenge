part of 'chart_widget.dart';

LineTouchData lineTouchData(BuildContext context, String symbol) {
  final moneyFormatter = NumberFormat.currency(
    symbol: symbol,
    decimalDigits: 2,
  );
  return LineTouchData(
    getTouchedSpotIndicator: (LineChartBarData barData, List<int> spotIndexes) {
      return spotIndexes.map((spotIndex) {
        return TouchedSpotIndicatorData(
          // The Vertical Line
          FlLine(
            color: Theme.of(context).colorScheme.onPrimary,
            strokeWidth: 1,
          ),
          FlDotData(
            getDotPainter: (spot, percent, barData, index) {
              // The dot on the line
              return FlDotCirclePainter(
                radius: 4,
                color: Colors.white,
                strokeWidth: 2,
                strokeColor: Theme.of(context).appBarTheme.foregroundColor ?? Colors.blue,
              );
            },
          ),
        );
      }).toList();
    },
    touchTooltipData: LineTouchTooltipData(
      // The Tooltip Box
      getTooltipColor: (_) =>
          Theme.of(context).appBarTheme.foregroundColor ?? Colors.blue,
      tooltipPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      tooltipMargin: 16,
      getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
        return touchedBarSpots.map((barSpot) {
          return LineTooltipItem(
            moneyFormatter.format(barSpot.y),
            const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          );
        }).toList();
      },
    ),
  );
}
