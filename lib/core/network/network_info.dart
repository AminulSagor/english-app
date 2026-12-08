import 'package:connectivity_plus/connectivity_plus.dart';

/// Checks the connection type only. Having Wi-Fi/mobile does NOT guarantee
/// internet access, so API calls must still handle timeouts and network errors.
class NetworkInfo {
  NetworkInfo({Connectivity? connectivity}) : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  Future<bool> get hasConnection async {
    final results = await _connectivity.checkConnectivity();
    return results.any((result) => result != ConnectivityResult.none);
  }

  Stream<bool> get onConnectionChanged => _connectivity.onConnectivityChanged.map(
    (results) => results.any((result) => result != ConnectivityResult.none),
  );
}
