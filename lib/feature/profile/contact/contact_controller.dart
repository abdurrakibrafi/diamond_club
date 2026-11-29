import 'package:diamond_club/feature/profile/contact/contact_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactController extends GetxController {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final subjectCtrl = TextEditingController();
  final messageCtrl = TextEditingController();

  /// Field key -> error text (submit er por dekhabo).
  final RxMap<String, String> errors = <String, String>{}.obs;

  static final RegExp _emailRe = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  Future<void> openLine(ContactLine line) => _open(line.url, line.label);

  bool _validate() {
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
    if (messageCtrl.text.trim().isEmpty) {
      e['message'] = 'Please enter a message';
    }
    errors.assignAll(e);
    return e.isEmpty;
  }

  void clearError(String key) {
    if (errors.containsKey(key)) errors.remove(key);
  }

  /// Backend nai, tai form ta user er mail app e pre-filled email hisebe
  /// khule dei — user "Send" dile info@dcvacations.com e jabe.
  /// TODO: backend ready hole ApiService diye POST korbo.
  Future<void> sendMessage() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!_validate()) return;

    final subject = subjectCtrl.text.trim().isEmpty
        ? 'Inquiry from ${nameCtrl.text.trim()}'
        : subjectCtrl.text.trim();
    final body = '${messageCtrl.text.trim()}\n\n'
        '—\n'
        'Name: ${nameCtrl.text.trim()}\n'
        'Email: ${emailCtrl.text.trim()}\n'
        'Phone: ${phoneCtrl.text.trim()}';

    final url = 'mailto:${ContactData.formEmail}'
        '?subject=${Uri.encodeComponent(subject)}'
        '&body=${Uri.encodeComponent(body)}';

    await _open(url, 'Email', failMessage: 'No email app found. Please email '
        'us at ${ContactData.formEmail}.');
  }

  Future<void> _open(String url, String label, {String? failMessage}) async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
    if (!opened) {
      Get.snackbar(
        label,
        failMessage ?? 'Could not open $label on this device.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    subjectCtrl.dispose();
    messageCtrl.dispose();
    super.onClose();
  }
}
