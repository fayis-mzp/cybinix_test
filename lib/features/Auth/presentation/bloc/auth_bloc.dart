import 'package:bloc/bloc.dart';
import 'package:cybnix_test/core/dependency%20container/dependecy_injection.dart';
import 'package:cybnix_test/core/services/routes/router_service.dart';
import 'package:cybnix_test/features/Auth/presentation/screens/login_screen.dart';
import 'package:cybnix_test/features/Auth/presentation/screens/otp_screen.dart';
import 'package:cybnix_test/features/Auth/presentation/screens/register_screen.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home_holder.dart/presentation/screens/home_holder_screen.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/profile/presentation/bloc/profile_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthState()) {
    on<LoginEvent>(login);
    on<VerifyOtpEvent>(verifyOtp);
    on<TryAutoLoginEvent>(tryAutoLogin);
  }

  tryAutoLogin(TryAutoLoginEvent event, Emitter<AuthState> emit) async {
    final pref = sl<SharedPreferences>();

    final name = pref.getString('name');
    final phone = pref.getString('phone');

    if (name == null || phone == null) {
      navigationService.pushAndRemoveAll(LoginScreen.routeName);
      return;
    }
    sl<ProfileBloc>().add(GetUserDataEvent(name: name, phone: phone));
    navigationService.pushAndRemoveAll(HomeHolder.routeName);
    emit(state.copyWith());
  }

  login(LoginEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(loginButtonLoad: true));
    final FirebaseAuth _auth = FirebaseAuth.instance;

    await _auth.verifyPhoneNumber(
      phoneNumber: event.phoneNumber,

      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        Fluttertoast.showToast(msg: e.message ?? "Verification failed");
        emit(state.copyWith(loginButtonLoad: false));
      },
      codeSent: (String verId, int? resendToken) {
        navigationService.push(
          OtpScreen.routeName,
          extra: OtpScreenArgs(
            verificationId: verId,
            otp: "123456",
            phone: event.phoneNumber,
          ),
        );
        emit(state.copyWith(loginButtonLoad: false));
      },
      codeAutoRetrievalTimeout: (String verId) {},
    );
  }

  verifyOtp(VerifyOtpEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(otpButtonLoad: true));
    final FirebaseAuth _auth = FirebaseAuth.instance;

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: event.verificationId!,
        smsCode: event.otp!.trim(),
      );

      await _auth.signInWithCredential(credential);
      navigationService.push(RegisterScreen.routeName);
      emit(state.copyWith(otpButtonLoad: false));
    } on FirebaseAuthException catch (e) {
      Fluttertoast.showToast(msg: e.message ?? "Invalid OTP");
      emit(state.copyWith(otpButtonLoad: false));
    }
  }
}
