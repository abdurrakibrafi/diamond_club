import 'dart:convert';

import 'package:diamond_club/site/site_navigator.dart';
import 'package:diamond_club/site/site_theme.dart';
import 'package:diamond_club/site/site_widgets.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:diamond_club/widgets/inquiry_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

/// Same options and rules as the website's InquireForm (/inquire).
class _Experience {
  const _Experience(this.id, this.label, this.aliases);

  final String id;
  final String label;
  final List<String> aliases;
}

const _experiences = [
  _Experience('diamond-club-reserve', 'Diamond Club Reserve at Kanai',
      ['reserve', 'diamond-club-reserve', 'st-regis', 'the-st-regis', 'edition', 'the-edition']),
  _Experience('guttaway', 'Guettaway a Diamond Club production', [
    'guttaway', 'guettaway', 'guttaway-a-dcv-program', 'guettaway-a-diamond-club-production', 'gold',
    'diamond-club-gold', 'waldorf', 'waldorf-astoria', 'park-hyatt'
  ]),
  _Experience('blue', 'Casa Nizuc by DCV', ['blue', 'diamond-blue', 'diamond-club-blue', 'diamond-club-blue-by-dcv']),
  _Experience('casa-nizuc', 'Casa Nizuc (Year Round)', ['casa-nizuc', 'casa', 'casa-nizuc-year-round', 'casanizuc']),
  _Experience('weddings-events', 'Wedding / Destination Event', ['weddings-events', 'weddings', 'wedding']),
  _Experience('private-events', 'Private Event', ['private-events', 'private-event']),
];

const _resortHotels = {
  'st-regis': 'The St. Regis Kanai',
  'the-st-regis': 'The St. Regis Kanai',
  'edition': 'The Riviera Maya EDITION',
  'the-edition': 'The Riviera Maya EDITION',
  'waldorf-astoria': 'Waldorf Astoria Riviera Maya',
  'park-hyatt': 'Park Hyatt Riviera Maya',
  'casa-nizuc': 'Casa Nizuc',
};

const _experienceHotels = {
  'diamond-club-reserve': ['The St. Regis Kanai', 'The Riviera Maya EDITION'],
  'guttaway': ['Waldorf Astoria Riviera Maya', 'Park Hyatt Riviera Maya'],
  'blue': ['Casa Nizuc'],
};

const _community = ['Sephardi', 'Ashkenazi', 'Chabad', 'Modern Orthodox', 'Yeshivish', 'Chassidish', 'Other'];
const _referral = [
  'Google Search', 'Instagram', 'Facebook', 'Passover Listings', 'Totally Jewish Travel', 'Email Blast',
  'Newspaper', 'Returning Customer', 'Other'
];

/// Review labels, in website order.
const _reviewLabels = [
  ['experience', 'Experience'], ['hotel', 'Hotel'], ['adults', 'Adults'], ['children', 'Children'],
  ['rooms', 'Rooms'], ['childAges', 'Child ages'], ['connectingRooms', 'Connecting rooms'],
  ['additionalRoom', 'Additional room'], ['earlyArrival', 'Early arrival'], ['previousGuest', 'Previous guest'],
  ['previousPrograms', 'Previous programs'], ['callback', 'Callback'], ['referral', 'Referral'],
  ['communityStyle', 'Community style'], ['firstName', 'First name'], ['lastName', 'Last name'],
  ['email', 'Email'], ['phone', 'Phone'], ['country', 'Country'], ['region', 'State / Region'],
];

const _requiredContact = ['firstName', 'lastName', 'email', 'phone', 'country', 'region'];
const _genericError = 'We could not send your request. Please try again.';

String _labelFor(String? key) {
  final k = key?.toLowerCase().trim();
  if (k == null || k.isEmpty) return _experiences.first.label;
  return _experiences.firstWhere((e) => e.aliases.contains(k), orElse: () => _experiences.first).label;
}

List<String> _hotelsFor(String label) {
  final id = _experiences.where((e) => e.label == label).firstOrNull?.id;
  return _experienceHotels[id] ?? const [];
}

class InquireScreen extends StatefulWidget {
  const InquireScreen({super.key, this.destination, this.resort});

  final String? destination;
  final String? resort;

  @override
  State<InquireScreen> createState() => _InquireScreenState();
}

class _InquireScreenState extends State<InquireScreen> {
  final _scroll = ScrollController();
  late final bool _locked;
  int _step = 0;
  bool _sending = false;
  bool _done = false;
  String _error = '';

  final Map<String, String> _f = {};
  final Map<String, TextEditingController> _text = {
    for (final k in ['childAges', 'previousPrograms', ..._requiredContact]) k: TextEditingController(),
  };

  @override
  void initState() {
    super.initState();
    final dest = widget.destination?.toLowerCase().trim();
    final resort = widget.resort?.toLowerCase().trim();
    final hotel = resort == null ? null : _resortHotels[resort];
    String label;
    if (dest != null && dest.isNotEmpty && dest != 'all') {
      label = _labelFor(dest);
      _locked = true;
    } else if (resort != null && hotel != null) {
      label = _labelFor(resort);
      _locked = true;
    } else {
      label = _experiences.first.label;
      _locked = false;
    }
    final hotels = _hotelsFor(label);
    _f.addAll({
      'experience': label,
      'hotel': hotel ?? (hotels.length == 1 ? hotels.first : ''),
      'adults': '2',
      'children': '0',
      'rooms': '1',
      'connectingRooms': '',
      'additionalRoom': '',
      'earlyArrival': '',
      'previousGuest': '',
      'callback': '',
      'referral': _referral.first,
      'communityStyle': _community.first,
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    for (final c in _text.values) {
      c.dispose();
    }
    super.dispose();
  }

  Map<String, String> get _values => {..._f, for (final e in _text.entries) e.key: e.value.text};

  void _go(int step) {
    setState(() {
      _error = '';
      _step = step.clamp(0, 4);
    });
    if (_scroll.hasClients) {
      _scroll.animateTo(300, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
    }
  }

  void _fail(String msg) => setState(() => _error = msg);

  Future<void> _submit() async {
    if (_sending) return;
    setState(() {
      _error = '';
      _sending = true;
    });
    try {
      final res = await http.post(
        Uri.parse('${SitePaths.site}/api/inquire'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({..._values, 'kind': 'inquiry'}),
      );
      if (res.statusCode < 200 || res.statusCode >= 300) {
        String msg = _genericError;
        try {
          msg = (jsonDecode(res.body) as Map)['error']?.toString() ?? _genericError;
        } catch (_) {}
        throw Exception(msg);
      }
      setState(() => _done = true);
    } catch (e) {
      final msg = e.toString().replaceFirst('Exception: ', '');
      _fail(msg.contains('SocketException') || msg.contains('ClientException') ? _genericError : msg);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: SiteColors.cream,
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: CustomScrollView(
            controller: _scroll,
            slivers: [
              SliverToBoxAdapter(child: _hero(context)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 48),
                  child: _done ? _success() : _form(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hero(BuildContext context) {
    return SizedBox(
      height: 320,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const SiteImage('inquiry_source_01.webp', cacheWidth: 1280),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x80000000), Color(0xB3000000)],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(_f['experience']!.toUpperCase(),
                    textAlign: TextAlign.center, style: SiteText.eyebrow(color: SiteColors.goldLight)),
                const SizedBox(height: 10),
                Text('INQUIRE', style: SiteText.title(36, color: Colors.white)),
                const SizedBox(height: 8),
                Text('Tell us about your trip and your group.',
                    textAlign: TextAlign.center, style: SiteText.body(color: Colors.white)),
              ],
            ),
          ),
          Positioned(top: MediaQuery.of(context).padding.top + 8, left: 16, child: const AppBackButton()),
        ],
      ),
    );
  }

  Widget _success() {
    final first = _text['firstName']!.text.trim();
    return Column(
      children: [
        const SizedBox(height: 24),
        const Icon(Icons.check_circle_outline, size: 52, color: SiteColors.gold),
        const SizedBox(height: 16),
        Text('Thank you${first.isEmpty ? '' : ', $first'}.', style: SiteText.title(30), textAlign: TextAlign.center),
        const SizedBox(height: 12),
        Text('Your inquiry has been received. A confirmation email is on its way.',
            textAlign: TextAlign.center, style: SiteText.body()),
        const SizedBox(height: 24),
        GoldButton(label: 'Back to home', onTap: () => SiteNavigator.open('/', currentPath: '/inquire')),
      ],
    );
  }

  Widget _form() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (var i = 0; i < 5; i++)
              Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(right: i < 4 ? 6 : 0),
                  decoration: BoxDecoration(
                    color: i <= _step ? SiteColors.gold : SiteColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 22),
        ...switch (_step) {
          0 => _step1(),
          1 => _step2(),
          2 => _step3(),
          3 => _step4(),
          _ => _step5(),
        },
        if (_error.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(_error, style: SiteText.body(color: SiteColors.error, size: 14)),
          ),
        const SizedBox(height: 22),
        _nav(),
      ],
    );
  }

  List<Widget> _head(String eyebrow, String title, [String? sub]) => [
        Text(eyebrow, style: SiteText.eyebrow()),
        const SizedBox(height: 8),
        Text(title, style: SiteText.title(28)),
        if (sub != null) ...[const SizedBox(height: 6), Text(sub, style: SiteText.body(size: 14))],
        const SizedBox(height: 18),
      ];

  Widget _field(String label, Widget child, {bool required = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [FieldLabel(label, required: required), child],
        ),
      );

  Widget _yesNo(String label, String key) => _field(
        label,
        YesNoToggle(
          value: _f[key] == '' ? null : _f[key] == 'Yes',
          onChanged: (v) => setState(() => _f[key] = v ? 'Yes' : 'No'),
        ),
      );

  Widget _dropdown(String key, List<String> options, {String? hint, ValueChanged<String>? onChanged}) {
    final v = _f[key];
    return DropdownButtonFormField<String>(
      initialValue: (v == null || v.isEmpty) ? null : v,
      isExpanded: true,
      hint: hint == null ? null : Text(hint, style: InquiryStyle.text(14, color: InquiryStyle.hintColor)),
      items: [for (final o in options) DropdownMenuItem(value: o, child: Text(o, style: InquiryStyle.text(14)))],
      onChanged: (x) {
        if (x == null) return;
        setState(() => _f[key] = x);
        onChanged?.call(x);
      },
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: InquiryStyle.outline(InquiryStyle.border),
        enabledBorder: InquiryStyle.outline(InquiryStyle.border),
        focusedBorder: InquiryStyle.outline(SiteColors.gold),
      ),
    );
  }

  Widget _counter(String label, String key, int min) {
    final v = int.tryParse(_f[key] ?? '') ?? min;
    return CountStepper(
      label: label,
      value: v,
      onMinus: () => setState(() => _f[key] = '${(v - 1).clamp(min, 99)}'),
      onPlus: () => setState(() => _f[key] = '${(v + 1).clamp(min, 99)}'),
    );
  }

  Widget _input(String key, String hint, {TextInputType? type, int lines = 1}) => InquiryTextField(
        controller: _text[key]!,
        hint: hint,
        keyboardType: type,
        maxLines: lines,
      );

  List<Widget> _step1() {
    final hotels = _hotelsFor(_f['experience']!);
    return [
      ..._head('STEP 1 · YOUR TRIP', 'Tell us about your group'),
      _field(
        'Experience',
        _locked
            ? Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SiteColors.paper,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: SiteColors.border),
                ),
                child: Text(_f['experience']!, style: InquiryStyle.text(14, weight: FontWeight.w600)),
              )
            : _dropdown('experience', [for (final e in _experiences) e.label], onChanged: (x) {
                final h = _hotelsFor(x);
                setState(() => _f['hotel'] = h.length == 1 ? h.first : '');
              }),
      ),
      if (hotels.isNotEmpty)
        _field('Hotel', _dropdown('hotel', hotels, hint: 'Select a hotel'), required: true),
      _counter('Adults · Age 18+', 'adults', 1),
      _counter('Children · Age 0–17', 'children', 0),
      _counter('Rooms', 'rooms', 1),
      const SizedBox(height: 8),
      _field('Child ages', _input('childAges', 'e.g. 4, 8, 12')),
      _yesNo('Connecting rooms?', 'connectingRooms'),
    ];
  }

  List<Widget> _step2() => [
        ..._head('STEP 2 · ADD-ONS', 'Optional requests', 'Final availability will be confirmed by our team.'),
        _yesNo('Need an additional room?', 'additionalRoom'),
        _yesNo('Interested in early arrival?', 'earlyArrival'),
      ];

  List<Widget> _step3() => [
        ..._head('STEP 3 · ABOUT YOU', 'A few short questions so we can serve you better'),
        _yesNo('Joined one of our programs before?', 'previousGuest'),
        _field('Which year(s) and program(s)?', _input('previousPrograms', '', lines: 3)),
        _yesNo('Would you like a callback?', 'callback'),
        _field('Where did you hear about us?', _dropdown('referral', _referral)),
        _field('Community / family style', _dropdown('communityStyle', _community)),
      ];

  List<Widget> _step4() => [
        ..._head('STEP 4 · CONTACT DETAILS', 'How should we reach you?'),
        _field('First Name', _input('firstName', 'First name'), required: true),
        _field('Last Name', _input('lastName', 'Last name'), required: true),
        _field('Email', _input('email', 'Email', type: TextInputType.emailAddress), required: true),
        _field('Phone Number', _input('phone', 'Phone', type: TextInputType.phone), required: true),
        _field('Country', _input('country', 'Country'), required: true),
        _field('State / Region', _input('region', 'State / Region'), required: true),
      ];

  List<Widget> _step5() {
    final v = _values;
    return [
      ..._head('STEP 5 · REVIEW', 'Review your inquiry'),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: SiteColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final l in _reviewLabels)
              if ((v[l[0]] ?? '').trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text.rich(TextSpan(children: [
                    TextSpan(text: '${l[1]}: ', style: SiteText.body(size: 14, color: SiteColors.ink, weight: FontWeight.w700)),
                    TextSpan(text: v[l[0]], style: SiteText.body(size: 14)),
                  ])),
                ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      Text('By submitting, you consent to be contacted regarding your vacation inquiry.',
          style: SiteText.body(size: 13)),
    ];
  }

  Widget _nav() {
    Widget back() => TextButton(
          onPressed: _sending ? null : () => _go(_step - 1),
          child: Text('← Back', style: SiteText.link(color: SiteColors.ink)),
        );
    switch (_step) {
      case 0:
        return Align(
          alignment: Alignment.centerRight,
          child: GoldButton(
            label: 'Continue →',
            onTap: () {
              if (_hotelsFor(_f['experience']!).isNotEmpty && (_f['hotel'] ?? '').isEmpty) {
                return _fail('Please select a hotel.');
              }
              _go(1);
            },
          ),
        );
      case 1:
      case 2:
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [back(), GoldButton(label: 'Continue →', onTap: () => _go(_step + 1))],
        );
      case 3:
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            back(),
            GoldButton(
              label: 'Review →',
              onTap: () {
                if (_requiredContact.any((k) => _text[k]!.text.trim().isEmpty)) {
                  return _fail('Please complete every field marked with *.');
                }
                if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(_text['email']!.text.trim())) {
                  return _fail('Please enter a valid email address.');
                }
                FocusScope.of(context).unfocus();
                _go(4);
              },
            ),
          ],
        );
      default:
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            back(),
            Flexible(
              child: GoldButton(
                label: _sending ? 'Sending…' : 'Submit Inquiry →',
                busy: _sending,
                onTap: _submit,
              ),
            ),
          ],
        );
    }
  }
}
