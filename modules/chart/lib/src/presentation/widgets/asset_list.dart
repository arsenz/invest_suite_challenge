import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AssetList extends StatelessWidget {
  final PortfolioOverview portfolio;
  const AssetList({
    super.key,
    required this.moneyFormatter,
    required this.portfolio,
  });

  final NumberFormat moneyFormatter;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: portfolio.assets.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).dividerColor),
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.currency_bitcoin),
                    Text(portfolio.assets[index].name),
                  ],
                ),
                Text(
                  moneyFormatter.format(
                    portfolio.assets[index].currentPrice.asDouble,
                  ),
                  style: titleStyle,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
