// ignore_for_file: use_build_context_synchronously
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tasky_app/core/utils/dialog_app.dart';
import 'package:tasky_app/core/utils/validator_app.dart';
import 'package:tasky_app/features/auth/widgets/material_button_widget.dart';
import 'package:tasky_app/features/auth/widgets/state_user_auth.dart';
import 'package:tasky_app/features/auth/widgets/text_form_field_widget.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  static const String routeName = "RegisterScreen";
  var name = TextEditingController();
  var email = TextEditingController();
  var phone = TextEditingController();
  var password = TextEditingController();
  var confirmPassword = TextEditingController();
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
              crossAxisAlignment: .start,
              children: [
                SizedBox(height: 80),
                Text(
                  "Register",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: Color(0xff252525),
                  ),
                ),
                Text(
                  "by creating a free account.",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    color: Color(0xff252525),
                  ),
                  textAlign: .center,
                ),
                SizedBox(height: 80),
                Text(
                  "Full Name",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff252525),
                  ),
                ),
                SizedBox(height: 5),
                TextFormFieldWidget(
                  controller: name,
                  hintText: "Enter your Name",
                  validator: ValidatorApp.validateName,
                ),
                SizedBox(height: 12),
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
                SizedBox(height: 12),
                Text(
                  "Phone",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff252525),
                  ),
                ),
                SizedBox(height: 5),
                TextFormFieldWidget(
                  controller: phone,
                  hintText: "Enter your phone",
                  validator: ValidatorApp.validatePhoneNumber,
                ),
                SizedBox(height: 12),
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
                SizedBox(height: 12),
                Text(
                  "confirm Password",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff252525),
                  ),
                ),
                SizedBox(height: 5),
                TextFormFieldWidget(
                  controller: confirmPassword,
                  hintText: "Enter your Confirm Password",
                  isPassword: true,
                  validator: (value) => ValidatorApp.validateConfirmPassword(
                    value,
                    password.text,
                  ),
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
              label: "Register",
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  register(
                    email: email.text,
                    password: password.text,
                    context: context,
                  );
                }
              },
            ),
            SizedBox(height: 14),
            StateUserAuth(
              onTap: () {
                Navigator.of(context).pop();
              },
              title: "Already a member ?",
              subTitle: 'Login now',
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void register({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    showLoadingUi(context);
    try {
      // ignore: unused_local_variable
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      Navigator.of(context).pop();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        showErorrUi(
          context: context,
          error: 'The password provided is too weak.',
        );
      } else if (e.code == 'email-already-in-use') {
        showErorrUi(
          context: context,
          error: 'The account already exists for that email.',
        );
      }
    } catch (e) {
      showErorrUi(context: context, error: '$e');
    }
  }
}
