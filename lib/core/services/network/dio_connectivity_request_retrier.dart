import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cybnix_test/core/utils/log_helper.dart';
import 'package:dio/dio.dart';

class DioConnectivityRequestRetrier {
  final Dio dio;
  final Connectivity connectivity;

  DioConnectivityRequestRetrier({
    required this.dio,
    required this.connectivity,
  });

  Future<Response> scheduleRequestRetry(
    RequestOptions requestOptions,
    String method,
  ) async {
    late StreamSubscription<List<ConnectivityResult>> streamSubscription;
    final responseCompleter = Completer<Response>();

    streamSubscription = connectivity.onConnectivityChanged.listen((
      connectivityResult,
    ) async {
      if (connectivityResult.contains(ConnectivityResult.none)) {
        logError('no internet');
      } else {
        try {
          // Retry the request once connectivity is restored
          final response = await dio.request(
            requestOptions.path,
            cancelToken: requestOptions.cancelToken,
            data: requestOptions.data,
            onReceiveProgress: requestOptions.onReceiveProgress,
            onSendProgress: requestOptions.onSendProgress,
            queryParameters: requestOptions.queryParameters,
            options: Options(headers: requestOptions.headers, method: method),
          );
          responseCompleter.complete(response);
        } catch (e) {
          responseCompleter.completeError(e);
        } finally {
          streamSubscription.cancel(); // Cancel the subscription
        }
      }
    });

    return responseCompleter.future;
  }
}
