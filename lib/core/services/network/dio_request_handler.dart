import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cybnix_test/core/Model/error_model.dart';
import 'package:cybnix_test/core/services/network/dio_connectivity_request_retrier.dart';
import 'package:cybnix_test/core/services/network/http_constants.dart';
import 'package:cybnix_test/core/services/routes/routes.dart';
import 'package:cybnix_test/core/utils/log_helper.dart';
import 'package:cybnix_test/core/widgets/error_dialog.dart';
import 'package:cybnix_test/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

// final Queue<Completer<void>> _requestQueue = Queue<Completer<void>>();

class DioRequestHandler {
  dynamic responseBody;
  final Dio dio = Dio();
  ErrorResponse? error;
  // final SharedPreferences cached = GetIt.I<SharedPreferences>();
  final AuthBloc authBloc = GetIt.I<AuthBloc>();
  // final AuthInterface authInterface = GetIt.I<AuthInterface>();

  // Token refresh synchronization variables

  DioRequestHandler();

  Future<bool> getRequest(
    String urlExtension,
    Map<String, dynamic> body,
  ) async {
    if (!await _isConnected()) {
      _showNoInternetSnackbar();
      return false;
    }
    // // ⛔ WAIT until token refresh is done BEFORE sending the request
    // if (_isRefreshing) {
    //   await _refreshTokenCompleter?.future;
    // }

    _logRequestDetails('GET', urlExtension, body);

    try {
      final response = await dio.get(
        _buildUrl(urlExtension),
        queryParameters: body,
        options: _buildHeaders(),
      );

      return _handleResponse(response);
    } on DioException catch (err) {
      return await _handleError(
        err,
        () => getRequest(urlExtension, body),
        'get',
      );
    } catch (e, stack) {
      // Catch all uncaught exceptions, like SocketException or FormatException
      debugPrint('🔴 Unknown error during GET request: $e');
      debugPrint('📍 Stack: $stack');
      // _showGenericNetworkErrorSnackbar(); // Show a toast/snackbar or log it
      return false;
    }
  }

  Future<bool> postRequest(String urlExtension, dynamic body) async {
    if (!await _isConnected()) {
      _showNoInternetSnackbar();
      return false;
    }
    // // ⛔ WAIT until token refresh is done BEFORE sending the request
    // if (_isRefreshing) {
    //   await _refreshTokenCompleter?.future;
    // }
    _logRequestDetails('POST', urlExtension, body);

    try {
      final response = await dio.post(
        _buildUrl(urlExtension),
        data: body,
        options: _buildHeaders(),
      );

      return _handleResponse(response);
    } on DioException catch (err) {
      return await _handleError(
        err,
        () => postRequest(urlExtension, body),
        'post',
      );
    }
  }

  Future<bool> _handleError(
    DioException err,
    Future<bool> Function() retryCallback,
    String method,
  ) async {
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.error is SocketException) {
      // Retry when connectivity is restored
      try {
        final response = await DioConnectivityRequestRetrier(
          dio: dio,
          connectivity: Connectivity(),
        ).scheduleRequestRetry(err.requestOptions, method);
        return _handleResponse(response);
      } catch (e) {
        if (e is SocketException) {
          print("SocketException: ${e.message}");
          if (e.osError?.errorCode == 7) {
            print("Failed host lookup: Check if the server is reachable.");
          }
        } else {
          print("Unexpected Error: $e");
        }
        return false;
      }
    }

    logError(err.response?.statusCode?.toString() ?? 'No status code');

    if (err.response?.statusCode == 400) {
      _handleBadRequest(err.response?.data);
      return false;
    }

    // if (err.response?.statusCode == 401) {
    //   // Handle token refresh with queuing mechanism
    //   return await _handleTokenExpired(retryCallback);
    // }

    if (err.response?.statusCode == 404) {
      _handleNotFound(err.response?.data);
      return false;
    }

    print('Unhandled Dio error: ${err.response?.statusMessage}');
    return false;
  }

  // Future<bool> _handleTokenExpired(
  //     Future<bool> Function() retryCallback) async {
  //   // If we're already refreshing, add to queue and wait
  //   if (sl<AuthBloc>().state.isRefreshing) {
  //     final completer = Completer<void>();
  //     _requestQueue.add(completer);
  //     await completer.future;
  //     return await retryCallback();
  //   }

  //   // Otherwise, start the refresh process
  //   sl<AuthBloc>().state.isRefreshing = true;
  //   try {
  //     final loginModel = await authInterface.refreshToken();
  //     if (loginModel == null) {
  //       var prefs = sl<SharedPreferences>();
  //       await prefs.remove('token');

  //       await prefs.clear();
  //       navigationService.pushAndRemoveAll(
  //         LoginScreen.routeName,
  //       );
  //       _showErrorSnackbar('Session expired. Please login again.');
  //       // You might want to navigate to login here
  //       return false;
  //     }

  //     final completer = Completer<void>();
  //     final subscription = authBloc.stream.listen((state) {
  //       if (state is Authenticated) {
  //         completer.complete();
  //       }
  //     });

  //     authBloc.add(SetDataEvent(
  //         loginModel: loginModel, deviceId: authBloc.state.deviceId));
  //     await completer.future;
  //     await subscription.cancel();

  //     // Process all queued requests
  //     while (_requestQueue.isNotEmpty) {
  //       _requestQueue.removeFirst().complete();
  //     }

  //     return await retryCallback();
  //   } catch (e) {
  //     // If refresh fails, clear all queued requests with error
  //     while (_requestQueue.isNotEmpty) {
  //       _requestQueue.removeFirst().completeError(e);
  //     }
  //     var prefs = sl<SharedPreferences>();
  //     await prefs.remove('token');

  //     await prefs.clear();
  //     navigationService.pushAndRemoveAll(
  //       LoginScreen.routeName,
  //     );
  //     _showErrorSnackbar('Failed to refresh session. Please login again.');
  //     // You might want to navigate to login here
  //     return false;
  //   } finally {
  //     sl<AuthBloc>().state.isRefreshing = false;
  //   }
  // }

  // Future<bool> _handleUnauthorized(
  //     Future<bool> Function() retryCallback) async {
  //   final loginModel = await authInterface.refreshToken();

  //   final completer = Completer<void>();
  //   final subscription = authBloc.stream.listen((state) {
  //     if (state is Authenticated) {
  //       completer.complete();
  //     }
  //   });

  //   authBloc.add(SetDataEvent(
  //       loginModel: loginModel!, deviceId: authBloc.state.deviceId));
  //   await completer.future;
  //   await subscription.cancel();

  //   return await retryCallback();
  // }

  bool _handleResponse(Response response) {
    responseBody = response.data;
    if (response.statusCode == 200 || response.statusCode == 204) {
      return true;
    }
    _showErrorSnackbar('Something went wrong');
    return false;
  }

  String _buildUrl(String urlExtension) =>
      '${HttpConstants.baseUrl}$urlExtension';

  Options _buildHeaders() {
    final token = authBloc.state.token;
    final headers = {
      "Accept": "application/json",
      "content-type": "application/json",
      "Accept-Language": 'En',
    };
    if (token != null) {
      headers["Authorization"] = "Bearer $token";
    }
    return Options(headers: headers);
  }

  Future<bool> _isConnected() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  void _handleBadRequest(dynamic responseData) {
    if (responseData["errors"] != null && responseData['errors'] is Map) {
      final errors = responseData['errors'] as Map<String, dynamic>;
      // Extract all error messages and join them with a newline
      final errorMessages = errors.values
          .expand((element) => element as List) // Flatten the list of lists
          .join('\n');

      showDialog(
        context: globalNavigatorKey.currentContext!,
        builder: (context) {
          return ErrorDialog(errorMessages);
        },
      );
    } else {
      error = ErrorResponse.fromJson(responseData);
      print('Error: ${error?.responseMessage}');
      showDialog(
        context: globalNavigatorKey.currentContext!,
        builder: (context) {
          return ErrorDialog(error?.responseMessage ?? 'Something went wrong');
        },
      );
    }

    // Fluttertoast.showToast(
    //   msg: 'Bad Request: ${error?.responseMessage}',
    //   toastLength: Toast.LENGTH_LONG,
    //   gravity: ToastGravity.BOTTOM,
    //   timeInSecForIosWeb: 1,
    //   backgroundColor: Colors.red,
    //   textColor: Colors.white,
    //   fontSize: 16.0,
    // );
  }

  void _handleNotFound(dynamic responseData) {
    String message = 'The requested resource was not found.';
    if (responseData is Map<String, dynamic> &&
        responseData.containsKey('responseMessage')) {
      message = responseData['responseMessage'] ?? message;
    }
    _showErrorSnackbar(message);
  }

  void _logRequestDetails(String method, String urlExtension, dynamic body) {
    logSuccess('Request Method: $method');
    logSuccess('URL: ${_buildUrl(urlExtension)}');
    logSuccess('Body: $body');
  }

  void _showErrorSnackbar(String message) {
    final context = globalNavigatorKey.currentContext!;
    print('Error: $message');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showNoInternetSnackbar() {
    final context = globalNavigatorKey.currentContext!;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'No Internet Connection. Please check your network and try again.',
        ),
        backgroundColor: Colors.orange,
        duration: Duration(seconds: 3),
      ),
    );
  }
}
