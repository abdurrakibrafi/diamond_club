import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/inquiry/widgets/inquiry_widgets.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:diamond_club/widgets/hero_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// Sign In / Sign Up er common layout: hero (logo + title) + form.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String image;
  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Stack(
            children: [
              ListView(
                padding: EdgeInsets.zero,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                children: [
                  HeroHeader(image: image, title: title, subtitle: subtitle),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: children,
                    ),
                  ),
                ],
              ),
              Positioned(
                top: topPadding + 8,
                left: 20,
                child: const AppBackButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Label + text field + error text. [errors] e [errorKey] thakle error dekhay.
class AuthField extends StatefulWidget {
  const AuthField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    required this.errorKey,
    required this.errors,
    this.onFocus,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.obscure = false,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
    this.autofillHints,
  });

  final String label;
  final TextEditingController controller;
  final String hint;
  final String errorKey;
  final RxMap<String, String> errors;
  final VoidCallback? onFocus;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final bool obscure;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String>? autofillHints;

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  late bool _hidden = widget.obscure;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              text: widget.label,
              children: const [
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: Colors.redAccent),
                ),
              ],
            ),
            style: AppText.sans(
              size: 14,
              weight: FontWeight.w600,
              color: DcColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Focus(
            onFocusChange: (has) {
              if (has) widget.errors.remove(widget.errorKey);
            },
            child: Obx(() {
              final hasError = widget.errors.containsKey(widget.errorKey);
              final borderColor =
                  hasError ? Colors.redAccent : InquiryStyle.border;
              return TextField(
                controller: widget.controller,
                keyboardType: widget.keyboardType,
                textCapitalization: widget.textCapitalization,
                obscureText: _hidden,
                autocorrect: !widget.obscure,
                enableSuggestions: !widget.obscure,
                textInputAction: widget.textInputAction,
                onSubmitted: widget.onSubmitted,
                autofillHints: widget.autofillHints,
                style: InquiryStyle.text(14),
                decoration: InputDecoration(
                  hintText: widget.hint,
                  hintStyle:
                      InquiryStyle.text(14, color: InquiryStyle.hintColor),
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  border: InquiryStyle.outline(borderColor),
                  enabledBorder: InquiryStyle.outline(borderColor),
                  focusedBorder: InquiryStyle.outline(InquiryStyle.primary),
                  suffixIcon: widget.obscure
                      ? IconButton(
                          tooltip: _hidden ? 'Show password' : 'Hide password',
                          onPressed: () => setState(() => _hidden = !_hidden),
                          icon: Icon(
                            _hidden
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 20,
                            color: DcColors.textGrey,
                          ),
                        )
                      : null,
                ),
              );
            }),
          ),
          Obx(() {
            final err = widget.errors[widget.errorKey];
            if (err == null) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(top: 6, left: 4),
              child: Text(
                err,
                style: AppText.sans(size: 12, color: Colors.redAccent),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class AuthPrimaryButton extends StatelessWidget {
  const AuthPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: DcColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: const StadiumBorder(),
        ),
        child: Text(
          label,
          style: AppText.sans(
            size: 14,
            weight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

/// "Don't have an account? Sign Up" type line.
class AuthSwitchLine extends StatelessWidget {
  const AuthSwitchLine({
    super.key,
    required this.question,
    required this.action,
    required this.onTap,
  });

  final String question;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              question,
              style: AppText.sans(size: 14, color: DcColors.textGrey),
            ),
            TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                minimumSize: const Size(0, 36),
              ),
              child: Text(
                action,
                style: AppText.sans(
                  size: 14,
                  weight: FontWeight.w700,
                  color: DcColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
