import 'package:cybnix_test/core/dependency%20container/dependecy_injection.dart';
import 'package:cybnix_test/core/services/routes/router_service.dart';
import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/widgets/build_text_field.dart';
import 'package:cybnix_test/core/widgets/buttons.dart';
import 'package:cybnix_test/core/widgets/sized_box.dart';
import 'package:cybnix_test/features/Auth/presentation/widgets/back_button.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home_holder.dart/presentation/screens/home_holder_screen.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/profile/presentation/bloc/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const String routeName = '/register';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameCt = TextEditingController();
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              VerticalHeight(10),
              BuildTextfield(
                controller: nameCt,
                hintText: "Enter Full Name",
                validator: (val) {
                  if (val!.trim().isEmpty) {
                    return "Please enter your name";
                  }
                  return null;
                },
              ),
              VerticalHeight(20),
              CustomElevatedButton(
                label: "Submit",
                onTap: () async {
                  if (_formKey.currentState!.validate()) {
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    prefs.setString("name", nameCt.text.trim());
                    sl<ProfileBloc>().add(GetUserDataEvent());
                    navigationService.pushAndRemoveAll(HomeHolder.routeName);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
