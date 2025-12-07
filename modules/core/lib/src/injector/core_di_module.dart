import 'dart:io';
import 'package:core/src/data/protos/portfolio.pbgrpc.dart';
import 'package:grpc/grpc.dart';
import 'package:injectable/injectable.dart';


@module
abstract class RegisterModule {
  

  @lazySingleton
  ClientChannel get clientChannel  {
    var host = Platform.isAndroid ? '10.0.2.2' : 'localhost';

    return ClientChannel(
      host,
      port: 50051,
      options: const ChannelOptions(
        credentials: ChannelCredentials.insecure(),
      ),
    );
  }


  @lazySingleton
  PortfolioServiceClient getClient(ClientChannel channel) {
    return PortfolioServiceClient(channel);
  }
}