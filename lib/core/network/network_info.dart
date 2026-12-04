import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NetworkInfo {
  final Connectivity _connectivity;

  NetworkInfo(this._connectivity);

  /// Chỉ cho biết thiết bị có interface mạng hay không,
  /// không đảm bảo truy cập được internet.
  Future<bool> get isConnected async {
    try {
      final results = await _connectivity.checkConnectivity();
      return results.any((result) => result != ConnectivityResult.none);
    } catch (_) {
      // Không kiểm tra được thì để lỗi gốc của request quyết định
      return true;
    }
  }
}
