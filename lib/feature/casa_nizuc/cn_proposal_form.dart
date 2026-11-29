import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/inquiry/widgets/inquiry_widgets.dart';
import 'package:diamond_club/feature/profile/contact/contact_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

/// Web /casa-nizuc/events er "Request a Proposal" form.
/// Backend nai, tai Contact page er moto email app e pathai.
class CnProposalFormView extends StatefulWidget {
  const CnProposalFormView({super.key});

  @override
  State<CnProposalFormView> createState() => _CnProposalFormViewState();
}

class _CnProposalFormViewState extends State<CnProposalFormView> {
  static const _types = [
    'Wedding',
    'Bar / Bat Mitzvah',
    'Private Celebration',
    'Corporate / Group Event',
  ];

  String _type = _types.first;
  DateTime? _date;
  final _guests = TextEditingController();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _details = TextEditingController();
  final Map<String, String> _errors = {};

  @override
  void dispose() {
    for (final c in [_guests, _name, _email, _phone, _details]) {
      c.dispose();
    }
    super.dispose();
  }

  String get _dateText => _date == null
      ? 'Select a date'
      : '${_date!.month.toString().padLeft(2, '0')}/'
          '${_date!.day.toString().padLeft(2, '0')}/${_date!.year}';

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _submit() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final email = _email.text.trim();
    setState(() {
      _errors
        ..clear()
        ..addAll({
          if (_name.text.trim().isEmpty) 'name': 'Please enter your name',
          if (email.isEmpty)
            'email': 'Please enter your email'
          else if (!GetUtils.isEmail(email))
            'email': 'Please enter a valid email',
        });
    });
    if (_errors.isNotEmpty) return;

    final body = 'Event type: $_type\n'
        'Preferred date: ${_date == null ? '-' : _dateText}\n'
        'Estimated guests: ${_guests.text.trim().isEmpty ? '-' : _guests.text.trim()}\n'
        'Name: ${_name.text.trim()}\n'
        'Email: $email\n'
        'Phone: ${_phone.text.trim().isEmpty ? '-' : _phone.text.trim()}\n\n'
        '${_details.text.trim()}';
    final url = 'mailto:${ContactData.formEmail}'
        '?subject=${Uri.encodeComponent('Casa Nizuc event proposal: $_type')}'
        '&body=${Uri.encodeComponent(body)}';

    var opened = false;
    try {
      opened = await launchUrl(Uri.parse(url),
          mode: LaunchMode.externalApplication);
    } catch (_) {}
    if (!opened) {
      Get.snackbar(
        'Email',
        'No email app found. Please email us at ${ContactData.formEmail}.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  Widget _label(String text, {bool required = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          required ? '$text *' : text,
          style: AppText.sans(
            size: 13,
            weight: FontWeight.w600,
            color: DcColors.textDark,
          ),
        ),
      );

  Widget _field(String label, Widget child,
      {String? errorKey, bool required = false}) {
    final error = errorKey == null ? null : _errors[errorKey];
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label, required: required),
          child,
          if (error != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(error,
                  style: AppText.sans(size: 12, color: Colors.red.shade700)),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Event type'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final t in _types)
              GestureDetector(
                onTap: () => setState(() => _type = t),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: t == _type ? DcColors.primary : DcColors.surface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    t,
                    style: AppText.sans(
                      size: 13,
                      weight: FontWeight.w600,
                      color: t == _type ? Colors.white : DcColors.textDark,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        _field(
          'Preferred date',
          GestureDetector(
            onTap: _pickDate,
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                border: Border.all(color: DcColors.divider),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _dateText,
                      style: AppText.sans(
                        size: 14,
                        color: _date == null
                            ? DcColors.textGrey
                            : DcColors.textDark,
                      ),
                    ),
                  ),
                  const Icon(Icons.calendar_today_outlined,
                      size: 18, color: DcColors.textGrey),
                ],
              ),
            ),
          ),
        ),
        _field(
          'Estimated guests',
          InquiryTextField(
            controller: _guests,
            hint: 'e.g. 150',
            keyboardType: TextInputType.number,
          ),
        ),
        _field(
          'Your name',
          InquiryTextField(
            controller: _name,
            hint: 'Your full name',
            textCapitalization: TextCapitalization.words,
          ),
          errorKey: 'name',
          required: true,
        ),
        _field(
          'Email',
          InquiryTextField(
            controller: _email,
            hint: 'name@example.com',
            keyboardType: TextInputType.emailAddress,
          ),
          errorKey: 'email',
          required: true,
        ),
        _field(
          'Phone',
          InquiryTextField(
            controller: _phone,
            hint: '+1 (555) 000-0000',
            keyboardType: TextInputType.phone,
          ),
        ),
        _field(
          'Details',
          InquiryTextField(
            controller: _details,
            hint: 'Tell us about your event',
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: _submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: DcColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: const StadiumBorder(),
            ),
            child: Text(
              'Request a proposal',
              style: AppText.sans(size: 14, weight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }
}
