import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/feature/auth/auth_controllers.dart';
import 'package:diamond_club/site/site_chrome.dart';
import 'package:diamond_club/site/site_theme.dart';
import 'package:diamond_club/site/site_widgets.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// Web: https://diamond-club-main.vercel.app/login (phone layout: the side
/// photo is hidden below 900px, so only the white login card shows).
class SignInScreen extends GetView<SignInController> {
  const SignInScreen({super.key});

  static const _line = Color(0xFFDDD8D0); // --dcv-line
  static const _muted = Color(0xFF666666); // --dcv-muted

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                const Align(alignment: Alignment.centerLeft, child: AppBackButton()),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: _line),
                    boxShadow: const [BoxShadow(color: Color(0x1A181D1F), blurRadius: 48, offset: Offset(0, 18))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SiteBrand(Get.arguments == 'guettaway' ? SiteBrandKind.guettaway : SiteBrandKind.diamondClub),
                      const SizedBox(height: 28),
                      Text('Login', style: AppText.serif(size: 30, weight: FontWeight.w400, color: SiteColors.ink)),
                      const SizedBox(height: 8),
                      Text('Welcome back. Please sign in to your account.', style: SiteText.body(size: 15, color: _muted)),
                      const SizedBox(height: 24),
                      AutofillGroup(
                        child: Column(
                          children: [
                            _LoginField(
                              label: 'Username',
                              hint: 'Enter your username',
                              controller: controller.usernameCtrl,
                              autofill: AutofillHints.username,
                            ),
                            const SizedBox(height: 18),
                            _LoginField(
                              label: 'Password',
                              hint: 'Enter your password',
                              controller: controller.passwordCtrl,
                              autofill: AutofillHints.password,
                              obscure: true,
                              onSubmitted: (_) => controller.submit(),
                            ),
                          ],
                        ),
                      ),
                      Obx(() => controller.notice.value.isEmpty
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(top: 16),
                              child: Text(controller.notice.value, style: SiteText.body(size: 13, color: _muted)),
                            )),
                      const SizedBox(height: 24),
                      GoldButton(label: 'LOGIN', icon: Icons.login, expand: true, onTap: controller.submit),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Uppercase label + white input (.dcv-field-label input).
class _LoginField extends StatelessWidget {
  const _LoginField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.autofill,
    this.obscure = false,
    this.onSubmitted,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final String autofill;
  final bool obscure;
  final ValueChanged<String>? onSubmitted;

  static OutlineInputBorder _outline(Color c, [double w = 1]) =>
      OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: c, width: w));

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(),
            style: AppText.sans(size: 12, weight: FontWeight.w700, color: SiteColors.ink, letterSpacing: 0.96)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure,
          autocorrect: false,
          enableSuggestions: !obscure,
          autofillHints: [autofill],
          textInputAction: obscure ? TextInputAction.done : TextInputAction.next,
          onSubmitted: onSubmitted,
          style: AppText.sans(size: 15, color: const Color(0xFF161616)),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppText.sans(size: 15, color: const Color(0xFF9A9A9A)),
            isDense: true,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(15),
            border: _outline(const Color(0xFFBBBBBB)),
            enabledBorder: _outline(const Color(0xFFBBBBBB)),
            focusedBorder: _outline(const Color(0x8CC89A3B), 2),
          ),
        ),
      ],
    );
  }
}
