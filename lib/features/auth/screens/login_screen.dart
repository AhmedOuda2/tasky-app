// ignore_for_file: use_build_context_synchronously, unused_local_variable
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tasky_app/core/utils/dialog_app.dart';
import 'package:tasky_app/core/utils/validator_app.dart';
import 'package:tasky_app/features/auth/screens/home_screen.dart';
import 'package:tasky_app/features/auth/screens/register_screen.dart';
import 'package:tasky_app/features/auth/widgets/material_button_widget.dart';
import 'package:tasky_app/features/auth/widgets/state_user_auth.dart';
import 'package:tasky_app/features/auth/widgets/text_form_field_widget.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  static const String routeName = "LoginScreen";
  var email = TextEditingController();
  var password = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 120),
                Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: Color(0xff252525),
                  ),
                ),
                Text(
                  "sign in to access your account",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    color: Color(0xff252525),
                  ),
                  textAlign: .center,
                ),

                SizedBox(height: 80),

                Text(
                  "Email",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff252525),
                  ),
                ),
                SizedBox(height: 5),
                TextFormFieldWidget(
                  controller: email,
                  hintText: "Enter your email",
                  validator: ValidatorApp.validateEmail,
                ),

                SizedBox(height: 30),
                Text(
                  "Password",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff252525),
                  ),
                ),
                SizedBox(height: 5),
                TextFormFieldWidget(
                  controller: password,
                  isPassword: true,
                  hintText: "Enter your Password",
                  validator: ValidatorApp.validatePassword,
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: .min,
          children: [
            MaterialButtonWidget(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  login(
                    email: email.text,
                    password: password.text,
                    context: context,
                  );
                }
              },
              label: "Login",
            ),
            SizedBox(height: 14),
            StateUserAuth(
              onTap: () {
                Navigator.of(context).pushNamed(RegisterScreen.routeName);
              },
              title: "New member ?",
              subTitle: 'Register now',
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void login({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    showLoadingUi(context);
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      Navigator.of(context).pop();
      Navigator.of(context).pushNamed(HomeScreen.routeName);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        showErorrUi(context: context, error: 'No user found for that email.');
      } else if (e.code == 'wrong-password') {
        showErorrUi(
          context: context,
          error: 'Wrong password provided for that user.',
        );
      }
    }
  }
}
