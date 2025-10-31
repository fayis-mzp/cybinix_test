part of 'auth_bloc.dart';

class AuthState {
  int otpSeconds;
  String? token;
  bool loginButtonLoad;
  bool otpButtonLoad;
  AuthState({
    this.otpSeconds = 120,
    this.token,
    this.loginButtonLoad = false,
    this.otpButtonLoad = false,
  });

  AuthState copyWith({
    int? otpSeconds,
    String? token,

    bool? loginButtonLoad,
    bool? otpButtonLoad,
  }) {
    return AuthState(
      otpSeconds: otpSeconds ?? this.otpSeconds,
      token: token ?? this.token,
      loginButtonLoad: loginButtonLoad ?? this.loginButtonLoad,
      otpButtonLoad: otpButtonLoad ?? this.otpButtonLoad,
    );
  }
}
