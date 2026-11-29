import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/feature/auth/auth_controllers.dart';
import 'package:diamond_club/feature/auth/widgets/auth_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Web e sign-up page nai; Login page er style e banano.
class SignUpScreen extends GetView<SignUpController> {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return AuthScaffold(
      image: ImagesLink.contactHero,
      title: 'Create Account',
      subtitle: 'Join us for your personalized luxury experience.',
      children: [
        AutofillGroup(
          child: Column(
            children: [
              AuthField(
                label: 'Full Name',
                controller: c.nameCtrl,
                hint: 'Your full name',
                errorKey: 'name',
                errors: c.errors,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.name],
              ),
              AuthField(
                label: 'Email',
                controller: c.emailCtrl,
                hint: 'name@example.com',
                errorKey: 'email',
                errors: c.errors,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
              ),
              AuthField(
                label: 'Phone Number',
                controller: c.phoneCtrl,
                hint: '+1 (555) 000-0000',
                errorKey: 'phone',
                errors: c.errors,
                keyboardType: TextInputType.phone,
                autofillHints: const [AutofillHints.telephoneNumber],
              ),
              AuthField(
                label: 'Username',
                controller: c.usernameCtrl,
                hint: 'Choose a username',
                errorKey: 'username',
                errors: c.errors,
                autofillHints: const [AutofillHints.newUsername],
              ),
              AuthField(
                label: 'Password',
                controller: c.passwordCtrl,
                hint: 'At least 8 characters',
                errorKey: 'password',
                errors: c.errors,
                obscure: true,
                autofillHints: const [AutofillHints.newPassword],
              ),
              AuthField(
                label: 'Confirm Password',
                controller: c.confirmCtrl,
                hint: 'Re-enter your password',
                errorKey: 'confirm',
                errors: c.errors,
                obscure: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => c.submit(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        AuthPrimaryButton(label: 'CREATE ACCOUNT', onPressed: c.submit),
        AuthSwitchLine(
          question: 'Already have an account?',
          action: 'Login',
          onTap: c.goToSignIn,
        ),
      ],
    );
  }
}
