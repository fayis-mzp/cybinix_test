import 'package:cybnix_test/core/dependency%20container/dependecy_injection.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:cybnix_test/core/widgets/build_text_field.dart';
import 'package:cybnix_test/core/widgets/buttons.dart';
import 'package:cybnix_test/core/widgets/sized_box.dart';
import 'package:cybnix_test/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = '/login';
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController phoneCt = TextEditingController(text: "8281772191");
  TextEditingController isdCt = TextEditingController(text: "+91");
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    phoneCt.dispose();
    isdCt.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              VerticalHeight(120),
              OxygenText("Login", fontSize: 35, fontWeight: FontWeight.w700),
              VerticalHeight(10),
              ManropeText(
                "Let’s Connect with Lorem Ipsum..!",
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              VerticalHeight(40),
              Row(
                children: [
                  SizedBox(
                    width: 50,
                    child: BuildTextfield(controller: isdCt, hintText: "Isd"),
                  ),
                  HorizontalWidth(10),
                  Flexible(
                    child: BuildTextfield(
                      controller: phoneCt,
                      keyBoardType: TextInputType.phone,
                      hintText: "Enter Phone",
                      validator: (val) {
                        if (val!.trim().isEmpty) {
                          return "Please Enter Phone Number";
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              VerticalHeight(30),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  return CustomElevatedButton(
                    isLoading: state.loginButtonLoad,
                    elevation: WidgetStateProperty.all(0),
                    label: "Continue",
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        sl<AuthBloc>().add(
                          LoginEvent(
                            phoneNumber:
                                "${isdCt.text.trim()} ${phoneCt.text.trim()}",
                          ),
                        );
                      }
                    },
                  );
                },
              ),
              VerticalHeight(20),
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "By Continuing you accepting the ",
                    style: CustomOxygenTextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w300,
                    ),
                    children: [
                      TextSpan(
                        text: "Terms of Use & \n Privacy Policy",

                        style: CustomOxygenTextStyle(
                          fontSize: 10,
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
