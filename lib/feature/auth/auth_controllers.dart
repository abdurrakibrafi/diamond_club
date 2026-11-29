import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Backend (login / register API) ekhono nai.
/// TODO: API ready hole [_submit] e request pathabo ar token save korbo
/// (lib/services/token_service.dart).
void _notAvailableYet(String title) {
  Get.closeAllSnackbars();
  Get.snackbar(
    title,
    'Accounts are coming soon. Please contact us in the meantime.',
    snackPosition: SnackPosition.BOTTOM,
    margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
    borderRadius: 12,
    backgroundColor: const Color(0xFF1A1A1A),
    colorText: Colors.white,
    duration: const Duration(seconds: 3),
  );
}

final RegExp _emailRe = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

/// Web: /login — Username + Password, "LOGIN"
class SignInController extends GetxController {
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final RxMap<String, String> errors = <String, String>{}.obs;

  void submit() {
    FocusManager.instance.primaryFocus?.unfocus();
    final e = <String, String>{};
    if (usernameCtrl.text.trim().isEmpty) {
      e['username'] = 'Please enter your username';
    }
    if (passwordCtrl.text.isEmpty) e['password'] = 'Please enter your password';
    errors.assignAll(e);
    if (e.isNotEmpty) return;

    _notAvailableYet('Login');
  }

  /// Sign Up e gele back korle Profile e fire jabe, Sign In e na.
  void goToSignUp() => Get.offNamed(AppRoutes.SIGNUP);

  @override
  void onClose() {
    usernameCtrl.dispose();
    passwordCtrl.dispose();
    super.onClose();
  }
}

/// Web e sign-up page nai — app er jonno banano.
class SignUpController extends GetxController {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();
  final RxMap<String, String> errors = <String, String>{}.obs;

  void submit() {
    FocusManager.instance.primaryFocus?.unfocus();
    final e = <String, String>{};
    if (nameCtrl.text.trim().isEmpty) e['name'] = 'Please enter your full name';

    final email = emailCtrl.text.trim();
    if (email.isEmpty) {
      e['email'] = 'Please enter your email';
    } else if (!_emailRe.hasMatch(email)) {
      e['email'] = 'Please enter a valid email';
    }

    if (phoneCtrl.text.trim().isEmpty) {
      e['phone'] = 'Please enter your phone number';
    }

    final username = usernameCtrl.text.trim();
    if (username.isEmpty) {
      e['username'] = 'Please choose a username';
    } else if (username.contains(' ')) {
      e['username'] = 'Username cannot contain spaces';
    }

    if (passwordCtrl.text.length < 8) {
      e['password'] = 'Password must be at least 8 characters';
    }
    if (confirmCtrl.text != passwordCtrl.text) {
      e['confirm'] = 'Passwords do not match';
    }

    errors.assignAll(e);
    if (e.isNotEmpty) return;

    _notAvailableYet('Create Account');
  }

  void goToSignIn() => Get.offNamed(AppRoutes.SIGNIN);

  @override
  void onClose() {
    for (final c in [
      nameCtrl,
      emailCtrl,
      phoneCtrl,
      usernameCtrl,
      passwordCtrl,
      confirmCtrl,
    ]) {
      c.dispose();
    }
    super.onClose();
  }
}
