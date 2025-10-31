import 'package:cybnix_test/core/dependency%20container/dependecy_injection.dart';
import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:cybnix_test/core/widgets/buttons.dart';
import 'package:cybnix_test/core/widgets/sized_box.dart';
import 'package:cybnix_test/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:cybnix_test/features/Auth/presentation/widgets/back_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatefulWidget {
  final String? otp;
  final String? phone;
  final String? verificationId;
  const OtpScreen({super.key, this.otp, this.phone, this.verificationId});
  static const String routeName = '/otpScreen';

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  AuthBloc authBloc = sl<AuthBloc>();
  TextEditingController otpCt = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: AppColors.white,
        leading: BackArrowButton(),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              VerticalHeight(10),
              OxygenText(
                'OTP VERIFICATION',
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
              VerticalHeight(10),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "Enter the OTP sent to - ",
                  style: CustomOxygenTextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  children: [
                    TextSpan(
                      text: widget.phone,

                      style: CustomOxygenTextStyle(
                        fontSize: 14,

                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              VerticalHeight(20),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "OTP is ",
                  style: CustomOxygenTextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                  children: [
                    TextSpan(
                      text: widget.otp,
                      style: CustomOxygenTextStyle(
                        fontSize: 18,

                        fontWeight: FontWeight.w700,
                        color: AppColors.blue5E,
                      ),
                    ),
                  ],
                ),
              ),

              VerticalHeight(50),
              PinCodeTextField(
                controller: otpCt,
                appContext: context,
                length: 6,
                keyboardType: TextInputType.number,
                animationType: AnimationType.none,
                enableActiveFill: true,
                cursorColor: Colors.black,
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(12),
                  fieldHeight: 48,
                  fieldWidth: 50,
                  activeColor: AppColors.whiteF6,
                  selectedColor: AppColors.whiteF6,
                  inactiveColor: AppColors.whiteF6,
                  activeFillColor: AppColors.whiteF6,
                  selectedFillColor: AppColors.whiteF6,
                  inactiveFillColor: AppColors.whiteF6,
                  activeBoxShadow: [
                    BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.12),
                      offset: Offset(2, 2),
                      blurRadius: 4,
                    ),
                  ],
                  inActiveBoxShadow: [
                    BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.12),
                      offset: Offset(2, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
                onChanged: (value) {},
                onCompleted: (value) {
                  debugPrint("Completed: $value");
                },
                validator: (val) {
                  if (val!.trim().isEmpty) {
                    return "Please Enter Otp";
                  }

                  return null;
                },
              ),
              VerticalHeight(10),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  return Center(
                    child: OxygenText(
                      "00:120 Sec",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey46,
                    ),
                  );
                },
              ),
              VerticalHeight(15),
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "Don’t receive code ? ",
                    style: CustomOxygenTextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(
                        text: "Re-send",
                        style: CustomOxygenTextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.green00,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Handle re-send action
                          },
                      ),
                    ],
                  ),
                ),
              ),
              VerticalHeight(30),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  return CustomElevatedButton(
                    isLoading: state.otpButtonLoad,
                    label: "Submit",
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        sl<AuthBloc>().add(
                          VerifyOtpEvent(
                            otp: otpCt.text,
                            verificationId: widget.verificationId,
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OtpScreenArgs {
  final String? otp;
  final String? phone;
  final String? verificationId;
  OtpScreenArgs({this.otp, this.phone, this.verificationId});
}
