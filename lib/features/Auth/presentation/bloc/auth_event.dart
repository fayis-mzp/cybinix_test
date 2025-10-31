part of 'auth_bloc.dart';

class AuthEvent {}

class LoginEvent extends AuthEvent {
  String phoneNumber;
  LoginEvent({required this.phoneNumber});
}

class VerifyOtpEvent extends AuthEvent {
  String? verificationId;
  String? otp;
  VerifyOtpEvent({this.verificationId, this.otp});
}

class TryAutoLoginEvent extends AuthEvent {}
