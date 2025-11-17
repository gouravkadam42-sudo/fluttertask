import 'dart:async';
import '../mock/nse_future_mock.dart';
import '../models/nse_future_model.dart';

class NseFutureService {
  /// Simulate network call to get NSE futures
  Future<List<NseFuture>> fetchNseFutures({Duration delay = const Duration(milliseconds: 800)}) async {
    await Future.delayed(delay);
    return mockNseFutureData.map((e) => NseFuture.fromJson(e)).toList();
  }
}
