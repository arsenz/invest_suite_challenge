import 'dart:math';

import 'package:core/protos_server_export.dart';
import 'package:grpc/grpc.dart';
import 'package:fixnum/fixnum.dart';

class PortfolioServerService extends PortfolioServiceBase {
  @override
  Future<PortfolioOverview> getPortfolio(
    ServiceCall call,
    Empty request,
  ) async {
    print('Received request for Portfolio...');

    final random = Random();

    // 1. Generate Assets
    final assets = [
      Asset()
        ..id = '1'
        ..symbol = 'AAPL'
        ..name = 'Apple Inc.'
        ..currentPrice = (175.0 + random.nextDouble() * 5).toMoney()
        ..priceChangePercentage = 1.2
            .toMoney() // Using Money structure for %
        ..type = AssetType.STOCK,
      Asset()
        ..id = '2'
        ..symbol = 'TSLA'
        ..name = 'Tesla'
        ..currentPrice = (240.0 - random.nextDouble() * 10).toMoney()
        ..priceChangePercentage = (-2.5).toMoney()
        ..type = AssetType.STOCK,
      Asset()
        ..id = '3'
        ..symbol = 'BTC'
        ..name = 'Bitcoin'
        ..currentPrice = (45000.0 + random.nextDouble() * 500).toMoney()
        ..priceChangePercentage = 5.4.toMoney()
        ..type = AssetType.CRYPTO,
      Asset()
        ..id = '4'
        ..symbol = 'VOO'
        ..name = 'Vanguard S&P 500'
        ..currentPrice = 410.0.toMoney()
        ..priceChangePercentage = 0.5.toMoney()
        ..type = AssetType.ETF,
    ];

    // 2. Generate Chart History
    final history = <PricePoint>[];
    final now = DateTime.now();
const int totalPoints = 40;
    const int daysInterval = 3;

    for (int i = 0; i < totalPoints; i++) {
      // Calculate time: going back from 'now'.
      // i=0 is the oldest point (furthest back), i=49 is today.
      final daysAgo = (totalPoints - 1 - i) * daysInterval;
      final time = now.subtract(Duration(days: daysAgo));
      
      // Base value of 100k as requested, with an upward trend
      final baseVal = 100000.0; 
      final trend = i * 500.0; 
      final noise = (random.nextDouble() - 0.5) * 5000; // Noise +/- 2500
      
      double val = baseVal + trend + noise;
      if (val < 0) val = 0;

      history.add(PricePoint()
        ..timestamp = Int64(time.millisecondsSinceEpoch)
        ..value = val.toMoney()
      );
    }

    // Calculate total balance (summing as doubles for simplicity in this mock,
    // real app would sum Int64s)
    final totalBalanceVal = assets.fold(
      0.0,
      (sum, item) => sum + item.currentPrice.asDouble,
    );

    return PortfolioOverview()
      ..totalBalance = totalBalanceVal.toMoney()
      ..assets.addAll(assets)
      ..history.addAll(history);
  }
}

Future<void> main(List<String> args) async {
  final server = Server.create(
    services: [PortfolioServerService()],
    interceptors: const <Interceptor>[],
    codecRegistry: CodecRegistry(codecs: const [GzipCodec(), IdentityCodec()]),
  );
  await server.serve(port: 50051);
  print('Server listening on port ${server.port}...');
}
