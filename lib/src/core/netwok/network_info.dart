import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class NetworkInfo {
  final InternetConnectionChecker connectionChecker;
  final Connectivity connectivity;
  NetworkInfo(this.connectionChecker, this.connectivity);

  Future<bool> get isConnected => connectionChecker.hasConnection;

  Future<bool> get hasConnectivity async =>
      (await connectivity.checkConnectivity()).first ==
          ConnectivityResult.mobile ||
      (await connectivity.checkConnectivity()).first ==
          ConnectivityResult.vpn ||
      (await connectivity.checkConnectivity()).first == ConnectivityResult.wifi;
}
