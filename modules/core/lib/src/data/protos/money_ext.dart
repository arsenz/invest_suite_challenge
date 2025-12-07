import 'dart:math';
import 'package:core/src/data/protos/portfolio.pb.dart';
import 'package:fixnum/fixnum.dart';


/// Helper extensions to make working with the [Money] proto easier.
extension MoneyExt on Money {
  /// Converts the Money proto to a standard double for UI/Charts.
  /// Example: amount=1050, decimal_points=2 -> returns 10.50
 double get asDouble {
  if (decimalPoints == 0) return amount.toDouble();
  final multiplier = pow(10, decimalPoints).toDouble();
  return amount.toDouble() / multiplier;
}


  /// Returns a formatted string symbol for the currency
  String get currencySymbol {
    switch (currency) {
      case Currency.EUR:
        return '€';
      case Currency.USD:
      default:
        return '\$';
    }
  }
}

/// Helper to generate Mock data from simple doubles
extension DoubleToMoney on double {
  Money toMoney({Currency currency = Currency.USD, int decimals = 2}) {
  final multiplier = pow(10, decimals).toDouble();
  final val = (this * multiplier).round();

  return Money()
    ..amount = Int64(val)
    ..decimalPoints = decimals
    ..currency = currency;
}

}