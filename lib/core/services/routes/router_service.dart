import 'package:cybnix_test/core/services/routes/routes.dart';
import 'package:go_router/go_router.dart';

class NavigationService {
  final GoRouter _router;

  NavigationService(this._router);

  void push(String route, {Object? extra}) {
    _router.pushNamed(route, extra: extra);
  }

  void pushReplacement(String route, {Object? extra}) {
    _router.pushReplacementNamed(route, extra: extra);
  }

  void pushAndRemoveAll(String route, {Object? extra}) {
    _router.goNamed(route, extra: extra);
  }

  void back<T>([T? result]) {
    if (_router.canPop()) {
      _router.pop(result);
    } else {
      print('No route to pop!');
    }
  }
}

// Initialize the navigation service
final navigationService = NavigationService(router);
