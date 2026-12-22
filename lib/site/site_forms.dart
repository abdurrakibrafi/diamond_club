import 'dart:convert';

import 'package:diamond_club/site/site_navigator.dart';
import 'package:diamond_club/site/site_repository.dart';
import 'package:diamond_club/site/site_theme.dart';
import 'package:diamond_club/site/site_widgets.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/// Native versions of the website's forms. Each posts the same JSON to the
/// same endpoint as the website (diamond-club-main.vercel.app/api/...).

const String _sendError = 'We could not send your request. Please try again.';
final RegExp _emailRe = RegExp(r'^\S+@\S+\.\S+$');

/// POSTs [body] to the website API; returns the decoded JSON reply or throws a readable message.
Future<Map<String, dynamic>> postSite(String api, Map<String, dynamic> body, {String error = _sendError}) async {
  http.Response res;
  try {
    res = await http.post(
      Uri.parse('${SitePaths.site}$api'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
  } catch (_) {
    throw error;
  }
  Map<String, dynamic>? json;
  try {
    json = jsonDecode(res.body) as Map<String, dynamic>;
  } catch (_) {}
  if (res.statusCode < 200 || res.statusCode >= 300) {
    throw (json?['error'] ?? error).toString();
  }
  return json ?? const {};
}

String firstName(String full) {
  final f = full.trim().split(RegExp(r'\s+')).first;
  return f.isEmpty ? '' : ', $f';
}

/// Labeled text field in the website's form style (`.dcv-field-label`).
class SiteField extends StatelessWidget {
  const SiteField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.type,
    this.lines = 1,
    this.readOnly = false,
    this.value,
    this.onTap,
    this.suffix,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final TextInputType? type;
  final int lines;
  final bool readOnly;
  final String? value;
  final VoidCallback? onTap;
  final Widget? suffix;

  static InputDecoration decoration({String? hint, Widget? suffix}) => InputDecoration(
        hintText: hint,
        hintStyle: SiteText.body(size: 14, color: const Color(0xFF9A9A9A)),
        isDense: true,
        filled: true,
        fillColor: Colors.white,
        suffixIcon: suffix,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: _outline(SiteColors.border),
        enabledBorder: _outline(SiteColors.border),
        focusedBorder: _outline(SiteColors.gold),
      );

  static OutlineInputBorder _outline(Color c) =>
      OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: c));

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: SiteText.body(size: 13, color: SiteColors.ink, weight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(
            controller: controller ?? (value != null ? TextEditingController(text: value) : null),
            keyboardType: type,
            maxLines: lines,
            readOnly: readOnly,
            onTap: onTap,
            style: SiteText.body(size: 14, color: SiteColors.ink),
            decoration: decoration(hint: hint, suffix: suffix),
          ),
        ],
      ),
    );
  }
}

class _ErrorText extends StatelessWidget {
  const _ErrorText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 10),
        child: Text(text, style: SiteText.body(size: 14, color: SiteColors.error)),
      );
}

class _Done extends StatelessWidget {
  const _Done({required this.title, required this.text, this.action});

  final String title;
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 36),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: SiteColors.border),
        ),
        child: Column(
          children: [
            const Icon(Icons.check_circle_outline, size: 46, color: SiteColors.gold),
            const SizedBox(height: 14),
            Text(title, textAlign: TextAlign.center, style: SiteText.title(24)),
            const SizedBox(height: 8),
            Text(text, textAlign: TextAlign.center, style: SiteText.body(size: 15)),
            if (action != null) ...[const SizedBox(height: 20), action!],
          ],
        ),
      );
}

// ---------------------------------------------------------------------------
// Contact form (website /contact and /casa-nizuc/contact) → POST /api/contact

class ContactFormBlock extends StatefulWidget {
  const ContactFormBlock({super.key, required this.experience, this.program, required this.onOpen});

  final String experience;
  final String? program;
  final void Function(String? href) onOpen;

  @override
  State<ContactFormBlock> createState() => _ContactFormBlockState();
}

class _ContactFormBlockState extends State<ContactFormBlock> {
  final _c = {for (final k in ['fullName', 'email', 'phone', 'subject', 'message']) k: TextEditingController()};
  String _error = '';
  bool _sending = false;
  String? _sentName;

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  String v(String k) => _c[k]!.text.trim();

  Future<void> _submit() async {
    if (_sending) return;
    String err = '';
    if (v('fullName').isEmpty) {
      err = 'Please provide your full name.';
    } else if (!_emailRe.hasMatch(v('email'))) {
      err = 'Please provide a valid email address.';
    } else if (v('phone').isEmpty) {
      err = 'Please provide your phone number.';
    } else if (v('message').isEmpty) {
      err = 'Please write your message.';
    }
    if (err.isNotEmpty) return setState(() => _error = err);
    FocusScope.of(context).unfocus();
    setState(() {
      _error = '';
      _sending = true;
    });
    try {
      await postSite('/api/contact', {
        for (final e in _c.entries) e.key: e.value.text,
        if (widget.program != null) 'program': widget.program,
      }, error: 'We could not send your message. Please try again.');
      setState(() => _sentName = v('fullName'));
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_sentName != null) {
      final casa = widget.program == 'casanizuc';
      return _Done(
        title: 'Thank you${firstName(_sentName!)}.',
        text: 'Your message has been received. A member of our concierge team will reach out to you shortly.',
        action: GestureDetector(
          onTap: () => widget.onOpen(casa ? '/casa-nizuc' : '/'),
          child: Text(casa ? 'Back to Casa Nizuc' : 'Back to Home', style: SiteText.link()),
        ),
      );
    }
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: SiteColors.paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SiteColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SiteField(label: 'Experience', value: widget.experience, readOnly: true),
          SiteField(label: 'Full Name *', controller: _c['fullName'], type: TextInputType.name),
          SiteField(label: 'Email *', controller: _c['email'], type: TextInputType.emailAddress),
          SiteField(label: 'Phone Number *', controller: _c['phone'], type: TextInputType.phone),
          SiteField(label: 'Subject (Optional)', controller: _c['subject']),
          SiteField(label: 'Message *', controller: _c['message'], lines: 5, type: TextInputType.multiline),
          if (_error.isNotEmpty) _ErrorText(_error),
          GoldButton(
            label: _sending ? 'Sending…' : 'Send Message',
            icon: Icons.send_outlined,
            busy: _sending,
            expand: true,
            onTap: _submit,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Weddings "Explore & Inquiry" → POST /api/event-proposal

const List<String> _eventTypes = ['Wedding', 'Bar / Bat Mitzvah', 'Private Celebration', 'Corporate / Group Event'];

void openProposalForm(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (ctx, scroll) => Container(
          decoration: const BoxDecoration(
            color: SiteColors.paper,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: ListView(
            controller: scroll,
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(onPressed: () => Navigator.pop(ctx), icon: const Icon(Icons.close), tooltip: 'Close'),
              ),
              Text('CASA NIZUC · WEDDINGS & EVENTS', style: SiteText.eyebrow()),
              const SizedBox(height: 8),
              Text('Explore & Inquiry', style: SiteText.title(28)),
              const SizedBox(height: 6),
              Text('Tell us about your event and our events team will be in touch.', style: SiteText.body(size: 14)),
              const SizedBox(height: 18),
              const _ProposalForm(),
            ],
          ),
        ),
      ),
    ),
  );
}

class _ProposalForm extends StatefulWidget {
  const _ProposalForm();

  @override
  State<_ProposalForm> createState() => _ProposalFormState();
}

class _ProposalFormState extends State<_ProposalForm> {
  final _c = {for (final k in ['guests', 'fullName', 'email', 'phone', 'details']) k: TextEditingController()};
  String _type = _eventTypes.first;
  DateTime? _date;
  String _error = '';
  bool _sending = false;
  bool _done = false;

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (_sending) return;
    if (_c['fullName']!.text.trim().isEmpty) return setState(() => _error = 'Please provide your name.');
    if (!_emailRe.hasMatch(_c['email']!.text.trim())) {
      return setState(() => _error = 'Please provide a valid email address.');
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _error = '';
      _sending = true;
    });
    try {
      await postSite('/api/event-proposal', {
        'eventType': _type,
        'date': _date == null ? '' : isoDate(_date!),
        for (final e in _c.entries) e.key: e.value.text,
        'source': 'weddings',
      });
      setState(() => _done = true);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_done) {
      return _Done(
        title: 'Request received',
        text: 'Thank you${firstName(_c['fullName']!.text)}. We received your proposal request for a '
            '${_type.toLowerCase()}. Our events team will be in touch at ${_c['email']!.text.trim()}.',
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Event type', style: SiteText.body(size: 13, color: SiteColors.ink, weight: FontWeight.w600)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: _type,
          isExpanded: true,
          items: [for (final t in _eventTypes) DropdownMenuItem(value: t, child: Text(t, style: SiteText.body(size: 14, color: SiteColors.ink)))],
          onChanged: (x) => setState(() => _type = x ?? _type),
          decoration: SiteField.decoration(),
        ),
        const SizedBox(height: 14),
        SiteField(
          label: 'Preferred date',
          readOnly: true,
          value: _date == null ? '' : prettyDate(_date!),
          hint: 'Select a date',
          suffix: const Icon(Icons.calendar_today_outlined, size: 18, color: SiteColors.gold),
          onTap: () async {
            final now = DateTime.now();
            final d = await showDatePicker(
              context: context,
              firstDate: DateTime(now.year, now.month, now.day),
              lastDate: DateTime(now.year + 5),
              initialDate: _date ?? now,
            );
            if (d != null) setState(() => _date = d);
          },
        ),
        SiteField(label: 'Estimated guests', controller: _c['guests'], type: TextInputType.number),
        SiteField(label: 'Your name *', controller: _c['fullName'], type: TextInputType.name),
        SiteField(label: 'Email *', controller: _c['email'], type: TextInputType.emailAddress),
        SiteField(label: 'Phone', controller: _c['phone'], type: TextInputType.phone),
        SiteField(label: 'Details', controller: _c['details'], lines: 4, type: TextInputType.multiline),
        if (_error.isNotEmpty) _ErrorText(_error),
        GoldButton(label: _sending ? 'Sending…' : 'Request a proposal', busy: _sending, expand: true, onTap: _submit),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Casa Nizuc booking platform (GKDE / Shabbat) → POST /api/experience-booking
// Same steps, pricing and supplements as the website's CasaNizucBooking.

String isoDate(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

String prettyDate(DateTime d) => '${_months[d.month - 1]} ${d.day}, ${d.year}';

String money(num v) {
  final s = v.toStringAsFixed(2);
  final parts = s.split('.');
  final whole = parts[0].replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
  return '\$$whole.${parts[1]}';
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day, 12);

class BookingBlock extends StatefulWidget {
  const BookingBlock({super.key, required this.block});

  final Json block;

  @override
  State<BookingBlock> createState() => _BookingBlockState();
}

class _BookingBlockState extends State<BookingBlock> {
  static const _pkgs = {
    'gkde': ('GKDE', 'Gourmet Kosher Dining Experience', 'Daily access to our exceptional kosher dining venues.', 'per day'),
    'shabbat': ('Shabbat', 'Shabbat Experience', 'A complete Friday/Shabbat experience.', 'per package'),
  };
  static const _guests = [
    ('adults', 'Adults', 'Ages 13+'),
    ('kids', 'Children', 'Ages 4 to 12'),
    ('babies', 'Young children', 'Ages 1 to 3'),
    ('infants', 'Infants', 'Under 1 year'),
  ];
  static const _steps = ['Select Experience', 'Guest Details', 'Payment', 'Confirmation'];
  static const _gkdeNote =
      'When your GKDE booking includes Friday night, you’ll enjoy the full Shabbat Experience, Saturday night dinner, and all your regular GKDE dining benefits. A one-time Shabbat supplement of \$50 per adult and \$25 per child ages 4–12 applies.';
  static const _shabbatNote =
      'Your Shabbat package includes Friday night dinner, Shabbat morning breakfast, Shabbat lunch, and a grab-and-go Seudah Shlishit box on Saturday afternoon. Saturday night dinner is not included.';

  late String _pkg = (widget.block['initial'] ?? 'gkde') as String;
  Json get _rates => (widget.block['rates'] ?? const {}) as Json;
  bool get _offer => widget.block['offer'] == true;

  final DateTime _today = _day(DateTime.now());
  late final DateTime _nextFriday = _today.add(Duration(days: (5 - _today.weekday % 7 + 7) % 7));
  DateTime? _gStart;
  DateTime? _gEnd;
  DateTime? _weekend;
  final Map<String, int> _count = {'adults': 1, 'kids': 0, 'babies': 0, 'infants': 0};
  final _c = {for (final k in ['name', 'email', 'phone', 'hotel']) k: TextEditingController()};
  int _step = 0;
  String _error = '';
  bool _sending = false;
  String? _reference;

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  DateTime get _start => _pkg == 'shabbat' ? (_weekend ?? _nextFriday) : (_gStart ?? _nextFriday);

  DateTime get _end {
    if (_pkg == 'shabbat') return _start.add(const Duration(days: 2));
    if (_gEnd != null && _gEnd!.isAfter(_start)) return _gEnd!;
    return _start.add(Duration(days: _gEnd != null ? 1 : 2));
  }

  num _rate(String who, String field) => (((_rates[_pkg] as Json?)?[who] as Json?)?[field] ?? 0) as num;

  /// Mirrors the website's price calculation.
  ({int units, num base, num discount, num fridayFee, num lateFee, num total}) get _quote {
    final units = _pkg == 'shabbat' ? 1 : _end.difference(_start).inDays.clamp(0, 9999);
    num sum(String f) =>
        (_count['adults']! * _rate('adults', f) + _count['kids']! * _rate('kids', f) + _count['babies']! * _rate('babies', f)) *
        units;
    final base = sum('price');
    final discount = _offer ? ((sum('was') - base) * 100).round() / 100 : 0;
    final hasFriday = _pkg == 'gkde' && List.generate(units, (i) => _start.add(Duration(days: i))).any((d) => d.weekday == DateTime.friday);
    final fridayFee = hasFriday ? 50 * _count['adults']! + 25 * _count['kids']! : 0;
    final lead = _start.difference(_today).inDays;
    final lateFee = lead >= 0 && lead <= 2 ? ((base + fridayFee) * 15).round() / 100 : 0;
    return (units: units, base: base, discount: discount, fridayFee: fridayFee, lateFee: lateFee, total: base + fridayFee + lateFee);
  }

  void _go(int s) => setState(() {
        _error = '';
        _step = s;
      });

  Future<void> _next() async {
    if (_step == 0) {
      if (_start.isBefore(_today) || _quote.units < 1) return setState(() => _error = 'Please select valid future dates.');
      return _go(1);
    }
    if (_step == 1) {
      if (_c['name']!.text.trim().isEmpty || !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(_c['email']!.text.trim())) {
        return setState(() => _error = 'Please enter a full name and a valid email address.');
      }
      FocusScope.of(context).unfocus();
      return _go(2);
    }
    if (_sending) return;
    setState(() {
      _sending = true;
      _error = '';
    });
    try {
      final res = await postSite('/api/experience-booking', {
        'pkg': _pkg,
        'start': isoDate(_start),
        'end': isoDate(_end),
        'bookedOn': isoDate(_today),
        ..._count,
        for (final e in _c.entries) e.key: e.value.text.trim(),
      });
      final ref = res['reference'];
      if (ref == null) throw _sendError;
      setState(() => _reference = ref.toString());
      _go(3);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _pickDate({required bool start}) async {
    final first = start ? _today : _start.add(const Duration(days: 1));
    final current = start ? _start : _end;
    final d = await showDatePicker(
      context: context,
      firstDate: first,
      lastDate: _today.add(const Duration(days: 730)),
      initialDate: current.isBefore(first) ? first : current,
      helpText: start ? 'Start date' : 'End date (exclusive)',
    );
    if (d == null) return;
    setState(() {
      if (start) {
        _gStart = _day(d);
      } else {
        _gEnd = _day(d);
      }
    });
    if (start) _pickDate(start: false);
  }

  Widget _box(List<Widget> children) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: SiteColors.border),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
      );

  Widget _heading(String t) => Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 10),
        child: Text(t, style: SiteText.body(size: 15, color: SiteColors.ink, weight: FontWeight.w700)),
      );

  @override
  Widget build(BuildContext context) {
    final q = _quote;
    final pkg = _pkgs[_pkg]!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        _StepBar(steps: _steps, current: _step),
        const SizedBox(height: 16),
        _box([
          ...switch (_step) {
            0 => _selectStep(pkg),
            1 => _guestStep(),
            2 => _paymentStep(pkg, q.total),
            _ => _confirmStep(),
          },
          if (_error.isNotEmpty) _ErrorText(_error),
          const SizedBox(height: 8),
          if (_step == 3)
            Wrap(spacing: 12, runSpacing: 10, children: [
              GoldButton(
                label: 'Start another booking',
                onTap: () => setState(() {
                  _count.updateAll((k, v) => k == 'adults' ? 1 : 0);
                  _c['hotel']!.clear();
                  _reference = null;
                  _step = 0;
                }),
              ),
            ])
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_step > 0)
                  TextButton(onPressed: _sending ? null : () => _go(_step - 1), child: Text('← Back', style: SiteText.link(color: SiteColors.ink)))
                else
                  const SizedBox.shrink(),
                Flexible(
                  child: GoldButton(
                    label: _sending ? 'Sending...' : const ['Continue to Guest Details →', 'Continue to Payment →', 'Submit'][_step],
                    busy: _sending,
                    onTap: _next,
                  ),
                ),
              ],
            ),
        ]),
        _summary(pkg, q),
      ],
    );
  }

  List<Widget> _selectStep((String, String, String, String) pkg) => [
        Text('CASA NIZUC', style: SiteText.eyebrow()),
        const SizedBox(height: 6),
        Text('Select Your Experience', style: SiteText.title(26)),
        const SizedBox(height: 14),
        for (final e in _pkgs.entries)
          GestureDetector(
            onTap: () => setState(() => _pkg = e.key),
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _pkg == e.key ? const Color(0xFFFBF1DD) : SiteColors.paper,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _pkg == e.key ? SiteColors.gold : SiteColors.border, width: _pkg == e.key ? 1.6 : 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${e.value.$2}${e.key == 'gkde' ? ' (GKDE)' : ''}',
                      style: SiteText.body(size: 15, color: SiteColors.ink, weight: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text(e.value.$3, style: SiteText.body(size: 13)),
                ],
              ),
            ),
          ),
        _heading(_pkg == 'gkde' ? 'GKDE dates' : 'Shabbat weekend'),
        if (_pkg == 'gkde') ...[
          _DateButton(label: 'Start date', value: prettyDate(_start), onTap: () => _pickDate(start: true)),
          const SizedBox(height: 10),
          _DateButton(label: 'End date (exclusive)', value: prettyDate(_end), onTap: () => _pickDate(start: false)),
        ] else
          DropdownButtonFormField<String>(
            initialValue: isoDate(_start),
            isExpanded: true,
            menuMaxHeight: 360,
            items: [
              for (var i = 0; i < 52; i++)
                () {
                  final f = _nextFriday.add(Duration(days: 7 * i));
                  return DropdownMenuItem(
                    value: isoDate(f),
                    child: Text('${prettyDate(f)}  to  ${prettyDate(f.add(const Duration(days: 2)))}',
                        style: SiteText.body(size: 14, color: SiteColors.ink)),
                  );
                }(),
            ],
            onChanged: (v) => setState(() => _weekend = v == null ? null : _day(DateTime.parse(v))),
            decoration: SiteField.decoration(),
          ),
        _heading('Number of guests'),
        for (final g in _guests)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(g.$2, style: SiteText.body(size: 14, color: SiteColors.ink, weight: FontWeight.w700)),
                      Text.rich(TextSpan(style: SiteText.body(size: 12), children: [
                        TextSpan(text: '${g.$3} · '),
                        if (g.$1 == 'infants')
                          const TextSpan(text: 'Complimentary')
                        else ...[
                          if (_offer && _rate(g.$1, 'was') != _rate(g.$1, 'price'))
                            TextSpan(text: '${money(_rate(g.$1, 'was'))} ', style: const TextStyle(decoration: TextDecoration.lineThrough)),
                          TextSpan(text: '${money(_rate(g.$1, 'price'))} ${pkg.$4}'),
                        ],
                      ])),
                    ],
                  ),
                ),
                _RoundIcon(
                  icon: Icons.remove,
                  onTap: () => setState(() => _count[g.$1] = (_count[g.$1]! - 1).clamp(g.$1 == 'adults' ? 1 : 0, 30)),
                ),
                SizedBox(width: 34, child: Center(child: Text('${_count[g.$1]}', style: SiteText.body(size: 15, color: SiteColors.ink, weight: FontWeight.w700)))),
                _RoundIcon(icon: Icons.add, onTap: () => setState(() => _count[g.$1] = (_count[g.$1]! + 1).clamp(0, 30))),
              ],
            ),
          ),
      ];

  List<Widget> _guestStep() => [
        Text('GUEST DETAILS', style: SiteText.eyebrow()),
        const SizedBox(height: 6),
        Text("Who's Joining Us?", style: SiteText.title(26)),
        const SizedBox(height: 14),
        SiteField(label: 'Guest full name *', controller: _c['name'], hint: 'Full name', type: TextInputType.name),
        SiteField(label: 'Email address *', controller: _c['email'], hint: 'you@example.com', type: TextInputType.emailAddress),
        SiteField(label: 'Telephone', controller: _c['phone'], hint: 'Optional', type: TextInputType.phone),
        _heading('Let Us Personalize Your Dining Experience'),
        Text(
          'Already staying at Casa Nizuc? Enter your hotel confirmation number to connect your dining reservations with your stay, helping our team personalize your experience and accommodate your preferred dining arrangements and seating whenever possible.',
          style: SiteText.body(size: 14),
        ),
        const SizedBox(height: 12),
        SiteField(label: 'Hotel confirmation number (optional)', controller: _c['hotel'], hint: 'Enter hotel confirmation number'),
      ];

  List<Widget> _paymentStep((String, String, String, String) pkg, num total) => [
        Text('Stripe Payment', style: SiteText.title(26)),
        _heading('Payment summary'),
        Text.rich(TextSpan(style: SiteText.body(size: 14), children: [
          TextSpan(text: pkg.$2, style: SiteText.body(size: 14, color: SiteColors.ink, weight: FontWeight.w700)),
          TextSpan(text: '\n${prettyDate(_start)} to ${prettyDate(_end)}\n${_c['name']!.text.trim()} · ${_c['email']!.text.trim()}'),
        ])),
        const SizedBox(height: 14),
        Text(money(total), style: SiteText.title(32, color: SiteColors.gold)),
        const SizedBox(height: 14),
        const SiteField(label: 'Payment method', value: 'Once submitted, our team will contact you to arrange payment', readOnly: true, lines: 2),
      ];

  List<Widget> _confirmStep() => [
        Text('RESERVATION CONFIRMATION', style: SiteText.eyebrow()),
        const SizedBox(height: 6),
        Text('Request Received', style: SiteText.title(26)),
        const SizedBox(height: 12),
        Text.rich(TextSpan(style: SiteText.body(size: 14), children: [
          const TextSpan(text: 'Booking reference: '),
          TextSpan(text: _reference ?? '', style: SiteText.body(size: 14, color: SiteColors.ink, weight: FontWeight.w700)),
          if (_c['hotel']!.text.trim().isNotEmpty) TextSpan(text: '\nHotel confirmation number: ${_c['hotel']!.text.trim()}'),
        ])),
        const SizedBox(height: 10),
        Text.rich(TextSpan(style: SiteText.body(size: 14), children: [
          TextSpan(text: 'Thank you${firstName(_c['name']!.text)}. A confirmation was sent to '),
          TextSpan(text: _c['email']!.text.trim(), style: SiteText.body(size: 14, color: SiteColors.ink, weight: FontWeight.w700)),
          const TextSpan(text: '.'),
        ])),
      ];

  Widget _summary((String, String, String, String) pkg, ({int units, num base, num discount, num fridayFee, num lateFee, num total}) q) {
    Widget row(String a, String b, {bool bold = false}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(child: Text(a, style: SiteText.body(size: 13, color: bold ? SiteColors.ink : SiteColors.inkSoft, weight: bold ? FontWeight.w700 : FontWeight.w400))),
              Text(b, style: SiteText.body(size: bold ? 16 : 13, color: SiteColors.ink, weight: bold ? FontWeight.w700 : FontWeight.w600)),
            ],
          ),
        );
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SiteColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            color: SiteColors.ink,
            child: Text('YOUR SELECTION · ${pkg.$1.toUpperCase()}', style: SiteText.eyebrow(color: SiteColors.goldLight)),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pkg.$2, style: SiteText.title(21)),
                const SizedBox(height: 6),
                Text(
                  '${prettyDate(_start)} to ${prettyDate(_end)}\n'
                  '${_pkg == 'gkde' ? '${q.units} dining ${q.units == 1 ? 'day' : 'days'}' : 'Friday to Sunday · 2 nights'}',
                  style: SiteText.body(size: 13),
                ),
                const Divider(height: 24, color: SiteColors.border),
                for (final g in _guests)
                  row(
                    '${_count[g.$1]} ${g.$2} (${g.$3.replaceFirst('Ages ', '')})',
                    g.$1 == 'infants' ? 'Complimentary' : money(_count[g.$1]! * _rate(g.$1, _offer ? 'was' : 'price') * q.units),
                  ),
                if (q.discount > 0) row('Soft opening discount (15%)', '−${money(q.discount)}'),
                if (q.fridayFee > 0) row('Shabbat dinner supplement', money(q.fridayFee)),
                if (q.lateFee > 0) row('Last-minute booking supplement (15%)', money(q.lateFee)),
                const Divider(height: 20, color: SiteColors.border),
                row('Total (USD)', money(q.total), bold: true),
                const SizedBox(height: 12),
                Text(_pkg == 'gkde' ? _gkdeNote : _shabbatNote, style: SiteText.body(size: 12)),
                const SizedBox(height: 8),
                Text('Price includes taxes and service fee', style: SiteText.body(size: 12, color: SiteColors.gold, weight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepBar extends StatelessWidget {
  const _StepBar({required this.steps, required this.current});

  final List<String> steps;
  final int current;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < steps.length; i++) ...[
            if (i > 0) Container(width: 18, height: 1, color: SiteColors.border, margin: const EdgeInsets.symmetric(horizontal: 6)),
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: i <= current ? SiteColors.goldGradient : null,
                color: i <= current ? null : Colors.white,
                border: Border.all(color: i <= current ? SiteColors.gold : SiteColors.border),
              ),
              child: i < current
                  ? const Icon(Icons.check, size: 14, color: SiteColors.ink)
                  : Text('${i + 1}', style: SiteText.body(size: 12, color: SiteColors.ink, weight: FontWeight.w700)),
            ),
            const SizedBox(width: 6),
            Text(steps[i],
                style: SiteText.body(size: 12, color: i == current ? SiteColors.ink : SiteColors.inkSoft, weight: i == current ? FontWeight.w700 : FontWeight.w500)),
          ],
        ],
      ),
    );
  }
}

class _DateButton extends StatelessWidget {
  const _DateButton({required this.label, required this.value, required this.onTap});

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: SiteText.body(size: 13, color: SiteColors.ink, weight: FontWeight.w600)),
          const SizedBox(height: 6),
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: InputDecorator(
              decoration: SiteField.decoration(suffix: const Icon(Icons.calendar_month_outlined, size: 18, color: SiteColors.gold)),
              child: Text(value, style: SiteText.body(size: 14, color: SiteColors.ink)),
            ),
          ),
        ],
      );
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: SiteColors.border), color: Colors.white),
          child: Icon(icon, size: 16, color: SiteColors.ink),
        ),
      );
}
