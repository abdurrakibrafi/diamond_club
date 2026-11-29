import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/feature/inquiry/widgets/inquiry_widgets.dart';
import 'package:diamond_club/feature/profile/contact/contact_controller.dart';
import 'package:diamond_club/feature/profile/contact/contact_data.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:diamond_club/widgets/hero_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ContactScreen extends GetView<ContactController> {
  const ContactScreen({super.key});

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
                  const HeroHeader(
                    image: ImagesLink.contactHero,
                    title: ContactData.title,
                    subtitle: ContactData.subtitle,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ContactData.intro,
                          style: AppText.sans(
                            size: 15,
                            color: DcColors.textGrey,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        for (final brand in ContactData.brands) ...[
                          _BrandCard(
                            brand: brand,
                            onTap: controller.openLine,
                          ),
                          const SizedBox(height: 16),
                        ],
                        const SizedBox(height: 12),
                        Text(
                          'Send us a message',
                          style: AppText.serif(
                            size: 26,
                            weight: FontWeight.w700,
                            color: DcColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _Field(
                          errorKey: 'name',
                          label: 'Full Name',
                          required: true,
                          child: InquiryTextField(
                            controller: controller.nameCtrl,
                            hint: 'Your full name',
                            textCapitalization: TextCapitalization.words,
                          ),
                        ),
                        _Field(
                          errorKey: 'email',
                          label: 'Email',
                          required: true,
                          child: InquiryTextField(
                            controller: controller.emailCtrl,
                            hint: 'name@example.com',
                            keyboardType: TextInputType.emailAddress,
                          ),
                        ),
                        _Field(
                          errorKey: 'phone',
                          label: 'Phone Number',
                          required: true,
                          child: InquiryTextField(
                            controller: controller.phoneCtrl,
                            hint: '+1 (555) 000-0000',
                            keyboardType: TextInputType.phone,
                          ),
                        ),
                        _Field(
                          errorKey: 'subject',
                          label: 'Subject (Optional)',
                          child: InquiryTextField(
                            controller: controller.subjectCtrl,
                            hint: 'What is this about?',
                            textCapitalization: TextCapitalization.sentences,
                          ),
                        ),
                        _Field(
                          errorKey: 'message',
                          label: 'Message',
                          required: true,
                          child: InquiryTextField(
                            controller: controller.messageCtrl,
                            hint: 'How can we help you?',
                            maxLines: 5,
                            textCapitalization: TextCapitalization.sentences,
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: controller.sendMessage,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: DcColors.primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: const StadiumBorder(),
                            ),
                            child: Text(
                              'Send Message',
                              style: AppText.sans(
                                size: 14,
                                weight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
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

class _BrandCard extends StatelessWidget {
  const _BrandCard({required this.brand, required this.onTap});

  final ContactBrand brand;
  final void Function(ContactLine) onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DcColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(brand.logo, width: 44, height: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  brand.name,
                  style: AppText.serif(
                    size: 22,
                    weight: FontWeight.w700,
                    color: DcColors.textDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (int i = 0; i < brand.lines.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: DcColors.divider),
            InkWell(
              onTap: () => onTap(brand.lines[i]),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        brand.lines[i].icon,
                        size: 18,
                        color: DcColors.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            brand.lines[i].label,
                            style: AppText.sans(
                              size: 12,
                              color: DcColors.textGrey,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            brand.lines[i].value,
                            style: AppText.sans(
                              size: 15,
                              weight: FontWeight.w500,
                              color: DcColors.textDark,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      color: DcColors.textGrey,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Field extends GetView<ContactController> {
  const _Field({
    required this.errorKey,
    required this.label,
    required this.child,
    this.required = false,
  });

  final String errorKey;
  final String label;
  final bool required;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              text: label,
              children: [
                if (required)
                  const TextSpan(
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
              if (has) controller.clearError(errorKey);
            },
            child: child,
          ),
          Obx(() {
            final err = controller.errors[errorKey];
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
