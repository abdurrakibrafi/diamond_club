import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/feature/auth/auth_controllers.dart';
import 'package:diamond_club/feature/auth/widgets/auth_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Web: https://diamond-club-main.vercel.app/login
class SignInScreen extends GetView<SignInController> {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      image: ImagesLink.loginBackground,
      title: 'Login',
      subtitle: 'Welcome back. Please sign in to your account.',
      children: [
        AutofillGroup(
          child: Column(
            children: [
              AuthField(
                label: 'Username',
                controller: controller.usernameCtrl,
                hint: 'Enter your username',
                errorKey: 'username',
                errors: controller.errors,
                autofillHints: const [AutofillHints.username],
              ),
              AuthField(
                label: 'Password',
                controller: controller.passwordCtrl,
                hint: 'Enter your password',
                errorKey: 'password',
                errors: controller.errors,
                obscure: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => controller.submit(),
                autofillHints: const [AutofillHints.password],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        AuthPrimaryButton(label: 'LOGIN', onPressed: controller.submit),
        AuthSwitchLine(
          question: 'Don\'t have an account?',
          action: 'Sign Up',
          onTap: controller.goToSignUp,
        ),
      ],
    );
  }
}
