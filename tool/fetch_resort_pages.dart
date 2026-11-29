// Passover 2027 er 5 ta resort er Rooms, Dining, Pools, Spa ar Wellness web theke nea:
//   Diamond Club Reserve: St. Regis, Edition
//   Guettaway:            Waldorf Astoria, Park Hyatt
//   Casa Nizuc by DCV:    Casa Nizuc
//
//  - resort page theke room / pool link, dining page theke restaurant link khuje
//  - protita page parse kore (info strip, about, section, gallery)
//  - image download kore assets/images/resorts/<resort>/ e rakhe
//  - lib/data/resort_pages_data.dart (ResortPagesData) generate kore
//
// Run (project root theke):  dart run tool/fetch_resort_pages.dart
// Ager download kora image skip hoy. WARN dekhale output ta check korbe.
import 'dart:convert';
import 'dart:io';

const String _site = 'https://diamond-club-main.vercel.app';
const String _programs = '$_site/offerings/passover-collection-2027/programs';
const String _imgBase =
    '$_site/_next/image?url=%2F_next%2Fstatic%2Fimmutable%2Fmedia%2F';
const String _imgRoot = 'assets/images/resorts';
const String _out = 'lib/data/resort_pages_data.dart';

class _Resort {
  const _Resort(this.program, this.slug, this.key);
  final String program;
  final String slug;

  /// Generated getter er prefix, e.g. waldorf -> waldorfRooms
  final String key;

  String get base => '$_programs/$program/resorts/$slug';
}

const List<_Resort> _resorts = [
  _Resort('diamond-club-reserve', 'st-regis', 'stRegis'),
  _Resort('diamond-club-reserve', 'edition', 'edition'),
  _Resort('guttaway', 'waldorf-astoria', 'waldorf'),
  _Resort('guttaway', 'park-hyatt', 'parkHyatt'),
  _Resort('blue', 'casa-nizuc', 'casaNizuc'),
];

// ---------------------------------------------------------------- HTTP

class _Resp {
  _Resp(this.bytes, this.mime);
  final List<int> bytes;
  final String mime;
}

Future<_Resp?> _get(HttpClient client, String url) async {
  for (var attempt = 0; attempt < 3; attempt++) {
    try {
      final req = await client.getUrl(Uri.parse(url));
      req.headers
        ..set(HttpHeaders.userAgentHeader, 'Mozilla/5.0')
        ..set(HttpHeaders.acceptHeader,
            'text/html,image/webp,image/jpeg,image/png,*/*;q=0.5');
      final res = await req.close();
      if (res.statusCode != 200) {
        await res.drain<void>();
        if (res.statusCode == 404) return null;
        continue;
      }
      final b = BytesBuilder();
      await for (final c in res) {
        b.add(c);
      }
      return _Resp(b.takeBytes(), res.headers.contentType?.mimeType ?? '');
    } catch (_) {
      await Future<void>.delayed(const Duration(seconds: 1));
    }
  }
  return null;
}

Future<String?> _html(HttpClient client, String url) async {
  final r = await _get(client, url);
  return r == null ? null : utf8.decode(r.bytes, allowMalformed: true);
}

// ---------------------------------------------------------------- HTML utils

String _decode(String s) {
  var r = s
      .replaceAll('&quot;', '"')
      .replaceAll('&#x27;', "'")
      .replaceAll('&#39;', "'")
      .replaceAll('&apos;', "'")
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&nbsp;', ' ');
  r = r.replaceAllMapped(RegExp(r'&#x([0-9a-fA-F]+);'),
      (m) => String.fromCharCode(int.parse(m.group(1)!, radix: 16)));
  r = r.replaceAllMapped(
      RegExp(r'&#(\d+);'), (m) => String.fromCharCode(int.parse(m.group(1)!)));
  return r.replaceAll('&amp;', '&');
}

String _collapse(String s) => s.replaceAll(RegExp(r'\s+'), ' ').trim();

String _text(String fragment) => _collapse(_decode(fragment
    .replaceAll(RegExp(r'<!--[\s\S]*?-->'), '')
    .replaceAll(RegExp(r'<[^>]+>'), ' ')));

/// Script/style bad, ar footer er age porjonto (header nav bad dite h1 theke).
String _main(String raw) {
  var h = raw
      .replaceAll(RegExp(r'<script[\s\S]*?</script>'), '')
      .replaceAll(RegExp(r'<style[\s\S]*?</style>'), '')
      .replaceAll(RegExp(r'<!--[\s\S]*?-->'), '');
  final f = h.indexOf('<footer');
  if (f > 0) h = h.substring(0, f);
  final h1 = h.indexOf('<h1');
  return h1 > 0 ? h.substring(h1) : h;
}

String _h1(String main) {
  final m = RegExp(r'<h1[^>]*>([\s\S]*?)</h1>').firstMatch(main);
  return m == null ? '' : _text(m.group(1)!);
}

/// Info strip: <span>Label</span><b>Value</b>
Map<String, String> _info(String main) {
  final r = <String, String>{};
  for (final m in RegExp(r'<span[^>]*>([^<]+)</span>\s*<b[^>]*>([\s\S]*?)</b>')
      .allMatches(main)) {
    r.putIfAbsent(_text(m.group(1)!), () => _text(m.group(2)!));
  }
  return r;
}

class _Section {
  _Section(this.title);
  final String title;
  final List<String> paras = [];
  final List<String> items = [];
}

/// h2/h3 heading er niche p ar li gulo, DOM order e.
List<_Section> _sections(String main) {
  final out = <_Section>[];
  _Section? cur;
  for (final m in RegExp(
    r'<(h2|h3|p|li)(?:\s[^>]*)?>([\s\S]*?)</\1>',
  ).allMatches(main)) {
    final tag = m.group(1)!;
    final t = _text(m.group(2)!);
    if (t.isEmpty) continue;
    if (tag == 'h2' || tag == 'h3') {
      cur = _Section(t);
      out.add(cur);
    } else if (cur != null) {
      (tag == 'li' ? cur.items : cur.paras).add(t);
    }
  }
  return out;
}

class _Img {
  _Img(this.alt, this.file);
  final String alt;
  final String file;
}

final RegExp _mediaRe = RegExp(
  r'static(?:%2F|/)(?:immutable(?:%2F|/))?media(?:%2F|/)([A-Za-z0-9_.\-]+?\.(?:webp|jpe?g|png|avif))',
);

List<_Img> _imgs(String main) {
  final out = <_Img>[];
  for (final m in RegExp(r'<img\b[^>]*>').allMatches(main)) {
    final tag = m.group(0)!;
    final alt = RegExp(r'alt="([^"]*)"').firstMatch(tag)?.group(1) ?? '';
    final src = RegExp(r'\ssrc="([^"]*)"').firstMatch(tag)?.group(1) ?? '';
    final f = _mediaRe.firstMatch(src)?.group(1);
    if (f != null) out.add(_Img(_collapse(_decode(alt)), f));
  }
  return out;
}

/// Page er nijer gallery: alt "<Name> at ..." diye shuru.
List<String> _gallery(String main, String name) {
  final prefix = '${_collapse(name)} at';
  final files = <String>[];
  for (final i in _imgs(main)) {
    if (i.alt.startsWith(prefix) && !files.contains(i.file)) files.add(i.file);
  }
  return files;
}

List<String> _links(String html, String resortSlug, String kind) {
  final out = <String>[];
  for (final m in RegExp('href="[^"]*/resorts/$resortSlug/$kind/([^"/?#]+)')
      .allMatches(html)) {
    final s = m.group(1)!;
    if (!out.contains(s)) out.add(s);
  }
  return out;
}

String _bullets(String title, List<String> items) =>
    '$title:\n${items.map((i) => '• $i').join('\n')}';

// ---------------------------------------------------------------- images

class _Images {
  _Images(this.client);
  final HttpClient client;
  int downloaded = 0;
  int failed = 0;

  Future<List<String>> fetch(String resortSlug, List<String> files) async {
    final dir = Directory('$_imgRoot/$resortSlug')..createSync(recursive: true);
    final out = <String>[];
    for (final f in files) {
      final p = await _one(dir, f);
      if (p != null) out.add(p);
    }
    return out;
  }

  Future<String?> _one(Directory dir, String file) async {
    final key = file.substring(0, file.lastIndexOf('.'));
    for (final e in dir.listSync()) {
      if (e is File) {
        final n = e.uri.pathSegments.last;
        if (n.substring(0, n.lastIndexOf('.')) == key) return '${dir.path}/$n';
      }
    }
    final res = await _get(client, '$_imgBase$file&w=1080&q=75');
    if (res == null) {
      stderr.writeln('  FAIL image $file');
      failed++;
      return null;
    }
    final ext = switch (res.mime) {
      'image/webp' => 'webp',
      'image/png' => 'png',
      'image/jpeg' => 'jpg',
      'image/avif' => 'avif',
      _ => file.split('.').last,
    };
    File('${dir.path}/$key.$ext').writeAsBytesSync(res.bytes);
    downloaded++;
    return '${dir.path}/$key.$ext';
  }
}

// ---------------------------------------------------------------- Dart output

String _q(String s) {
  final e = s
      .replaceAll(r'\', r'\\')
      .replaceAll("'", r"\'")
      .replaceAll(r'$', r'\$')
      .replaceAll('\r', '')
      .replaceAll('\n', r'\n');
  return "'$e'";
}

String _strList(List<String> items, String indent) {
  if (items.isEmpty) return 'const <String>[]';
  final b = StringBuffer('[\n');
  for (final i in items) {
    b.writeln('$indent  ${_q(i)},');
  }
  b.write('$indent]');
  return b.toString();
}

String _schedule(List<List<String>> rows, String indent) {
  if (rows.isEmpty) return 'const <ScheduleRow>[]';
  final b = StringBuffer('[\n');
  for (final r in rows) {
    b.writeln('$indent  ScheduleRow(days: ${_q(r[0])}, hours: ${_q(r[1])}),');
  }
  b.write('$indent]');
  return b.toString();
}

var _warnings = 0;
void _warn(String msg) {
  stderr.writeln('WARN $msg');
  _warnings++;
}

// ---------------------------------------------------------------- Rooms

/// Kichu page e "Room highlights" ek line e ase:
/// "Guests Sleeps 3 Views Ocean view Room layout Balcony ..." -> label: value
const List<String> _highlightLabels = [
  'Guests',
  'Views',
  'Room layout',
  'Bathroom',
  'Room Feature',
  'Accessibility',
];

List<String> _splitHighlights(String s) {
  final re = RegExp('\\b(${_highlightLabels.map(RegExp.escape).join('|')})\\b');
  final ms = re.allMatches(s).toList();
  if (ms.length < 2 || ms.first.start != 0) return [s];
  final out = <String>[];
  for (var i = 0; i < ms.length; i++) {
    final end = i + 1 < ms.length ? ms[i + 1].start : s.length;
    final value = s.substring(ms[i].end, end).trim();
    if (value.isNotEmpty) out.add('${ms[i].group(1)}: $value');
  }
  return out;
}

String _sqFt(String raw) {
  final m =
      RegExp(r'([\d,\.]+)\s*sq\.?\s*ft', caseSensitive: false).firstMatch(raw);
  return m == null ? raw : '${m.group(1)} Sq Ft.';
}

String _sqM(String raw) {
  final m = RegExp(r'([\d,\.]+)\s*sq\.?\s*m\b', caseSensitive: false)
      .firstMatch(raw);
  return m == null ? '' : '${m.group(1)} Sq M.';
}

Future<String> _rooms(
    HttpClient client, _Images images, _Resort r, String resortHtml) async {
  final b = StringBuffer(
      '  static List<RoomModel> get ${r.key}Rooms => [\n');
  final slugs = _links(resortHtml, r.slug, 'rooms');
  if (slugs.isEmpty) _warn('${r.slug}: room link nai');

  for (final slug in slugs) {
    final raw = await _html(client, '${r.base}/rooms/$slug');
    if (raw == null) {
      _warn('${r.slug}/rooms/$slug khola jay nai');
      continue;
    }
    final main = _main(raw);
    final name = _h1(main);
    final info = _info(main);
    final secs = _sections(main);

    String about = '';
    final beds = <String>[];
    final baths = <String>[];
    final features = <String>[];
    for (final s in secs) {
      final t = s.title.toLowerCase();
      if (t.contains('gallery')) continue;
      if (t.startsWith('about')) {
        about = s.paras.join('\n\n');
      } else if (t.contains('bedding')) {
        beds.addAll([...s.paras, ...s.items]);
      } else if (t.contains('bath')) {
        baths.addAll([...s.paras, ...s.items]);
      } else {
        for (final i in [...s.paras, ...s.items]) {
          features.addAll(_splitHighlights(i));
        }
      }
    }
    final bedding = info['Bedding'] ?? '';
    final guests = info['Guests'] ?? info['Max Occupancy'] ?? '';
    if (beds.isEmpty) {
      if (bedding.isNotEmpty) beds.add('Bedding: $bedding');
      if (guests.isNotEmpty) beds.add('Guests: $guests');
    }

    final files = _gallery(main, name);
    final paths = await images.fetch(r.slug, files);
    // Park Hyatt e label "Total Sq Ft (Indoor + Outdoor)"
    final size = info['Room Size'] ??
        info.entries
            .firstWhere((e) => e.key.toLowerCase().contains('sq ft'),
                orElse: () => const MapEntry('', ''))
            .value;
    final missing = [
      if (name.isEmpty) 'name',
      if (size.isEmpty) 'size',
      if (about.isEmpty) 'about',
      if (paths.isEmpty) 'images',
    ];
    if (missing.isNotEmpty) _warn('${r.slug}/rooms/$slug missing: $missing');
    if (paths.isEmpty) continue; // image chara room card dekhano jay na
    stdout.writeln('  room  ${r.slug}/$slug "$name" images=${paths.length}');

    b
      ..writeln('    RoomModel(')
      ..writeln('      name: ${_q(name)},')
      ..writeln('      beds: ${_q(bedding)},')
      ..writeln('      view: ${_q(info['View'] ?? '')},')
      ..writeln('      sqFt: ${_q(_sqFt(size))},')
      ..writeln('      sqM: ${_q(_sqM(size))},')
      ..writeln('      about: ${_q(about)},')
      ..writeln('      images: [');
    for (final p in paths) {
      b.writeln("        RoomImage(category: 'Overview', image: ${_q(p)}),");
    }
    b
      ..writeln('      ],')
      ..writeln('      bedsAndBedding: ${_strList(beds, '      ')},')
      ..writeln('      roomFeatures: ${_strList(features, '      ')},')
      ..writeln('      bathFeatures: ${_strList(baths, '      ')},')
      ..writeln('    ),');
  }
  b.writeln('  ];\n');
  return b.toString();
}

// ---------------------------------------------------------------- Dining

class _Card {
  String name = '';
  String tagline = '';
  String description = '';
  String image = '';
  String? slug;
}

/// Dining list page: img -> tagline -> h3 name -> p description -> link
List<_Card> _diningCards(String main, String resortSlug) {
  final cards = <_Card>[];
  final h3s = RegExp(r'<h3[^>]*>([\s\S]*?)</h3>').allMatches(main).toList();
  for (var i = 0; i < h3s.length; i++) {
    final h = h3s[i];
    final prevEnd = i == 0 ? 0 : h3s[i - 1].end;
    final nextStart = i + 1 < h3s.length ? h3s[i + 1].start : main.length;
    final before = main.substring(prevEnd, h.start);
    final after = main.substring(h.end, nextStart);

    final c = _Card()..name = _text(h.group(1)!);
    final imgMatches = RegExp(r'<img\b[^>]*>').allMatches(before).toList();
    if (imgMatches.isNotEmpty) {
      final last = imgMatches.last;
      c.image = _mediaRe.firstMatch(last.group(0)!)?.group(1) ?? '';
      c.tagline = _text(before.substring(last.end));
    }
    final p = RegExp(r'<p[^>]*>([\s\S]*?)</p>').firstMatch(after);
    if (p != null) c.description = _text(p.group(1)!);
    c.slug = RegExp('href="[^"]*/resorts/$resortSlug/restaurants/([^"/?#]+)')
        .firstMatch(after)
        ?.group(1);
    if (c.name.isNotEmpty && c.image.isNotEmpty) cards.add(c);
  }
  return cards;
}

Future<String> _dining(HttpClient client, _Images images, _Resort r) async {
  final b = StringBuffer(
      '  static List<RestaurantModel> get ${r.key}Dining => [\n');
  final raw = await _html(client, '${r.base}/dining');
  if (raw == null) {
    _warn('${r.slug}/dining khola jay nai');
    b.writeln('  ];\n');
    return b.toString();
  }
  final cards = _diningCards(_main(raw), r.slug);
  if (cards.isEmpty) _warn('${r.slug}: restaurant card nai');

  for (final c in cards) {
    var about = c.description;
    final extras = <String>[];
    var files = <String>[c.image];
    final schedule = <List<String>>[];
    var dress = '';

    if (c.slug != null) {
      final page = await _html(client, '${r.base}/restaurants/${c.slug}');
      if (page == null) {
        _warn('${r.slug}/restaurants/${c.slug} khola jay nai');
      } else {
        final main = _main(page);
        for (final e in _info(main).entries) {
          if (e.key.toLowerCase().contains('dress')) {
            dress = e.value;
          } else {
            schedule.add([e.key, e.value]);
          }
        }
        for (final s in _sections(main)) {
          final t = s.title.toLowerCase();
          if (t.contains('gallery')) continue;
          if (t.startsWith('about')) {
            if (s.paras.isNotEmpty) about = s.paras.join('\n\n');
            if (s.items.isNotEmpty) extras.add(s.items.map((i) => '• $i').join('\n'));
          } else if (s.items.isNotEmpty) {
            extras.add(_bullets(s.title, s.items));
          } else if (s.paras.isNotEmpty) {
            extras.add('${s.title}\n${s.paras.join('\n\n')}');
          }
        }
        files = [
          c.image,
          ..._gallery(main, _h1(main)).where((f) => f != c.image),
        ];
      }
    }

    final paths = await images.fetch(r.slug, files);
    if (paths.isEmpty) {
      _warn('${r.slug} dining "${c.name}" image nai');
      continue;
    }
    stdout.writeln('  dine  ${r.slug} "${c.name}" images=${paths.length}');
    final fullAbout =
        [about, ...extras].where((s) => s.isNotEmpty).join('\n\n');
    b
      ..writeln('    RestaurantModel(')
      ..writeln('      name: ${_q(c.name)},')
      ..writeln('      cuisine: ${_q(c.tagline)},')
      ..writeln('      about: ${_q(fullAbout)},')
      ..writeln('      images: ${_strList(paths, '      ')},')
      ..writeln('      schedule: ${_schedule(schedule, '      ')},')
      ..writeln('      dressCode: ${_q(dress)},')
      ..writeln('    ),');
  }
  b.writeln('  ];\n');
  return b.toString();
}

// ---------------------------------------------------------------- Pools

Future<String> _pools(
    HttpClient client, _Images images, _Resort r, String resortHtml) async {
  final b =
      StringBuffer('  static List<PoolModel> get ${r.key}Pools => [\n');
  final slugs = _links(resortHtml, r.slug, 'pools');
  if (slugs.isEmpty) _warn('${r.slug}: pool link nai');

  for (final slug in slugs) {
    final raw = await _html(client, '${r.base}/pools/$slug');
    if (raw == null) {
      _warn('${r.slug}/pools/$slug khola jay nai');
      continue;
    }
    final main = _main(raw);
    final name = _h1(main);
    final info = _info(main);
    var about = '';
    final extras = <String>[];
    for (final s in _sections(main)) {
      final t = s.title.toLowerCase();
      if (t.contains('gallery') || t == 'schedule') continue;
      if (t.startsWith('about')) {
        about = s.paras.join('\n\n');
      } else if (s.items.isNotEmpty) {
        extras.add(_bullets(s.title, s.items));
      }
    }
    final hours = info['Hours'] ?? '';
    final paths = await images.fetch(r.slug, _gallery(main, name));
    if (paths.isEmpty) {
      _warn('${r.slug}/pools/$slug image nai');
      continue;
    }
    stdout.writeln('  pool  ${r.slug}/$slug "$name" images=${paths.length}');
    b
      ..writeln('    PoolModel(')
      ..writeln('      name: ${_q(name)},')
      ..writeln('      location: ${_q(info['Type'] ?? info['Location'] ?? '')},')
      ..writeln('      locationDetail: ${_q(info['Location'] ?? '')},')
      ..writeln(
          '      about: ${_q([about, ...extras].where((s) => s.isNotEmpty).join('\n\n'))},')
      ..writeln('      images: ${_strList(paths, '      ')},')
      ..writeln(
          '      schedule: ${_schedule(hours.isEmpty ? [] : [['Daily', hours]], '      ')},')
      ..writeln('    ),');
  }
  b.writeln('  ];\n');
  return b.toString();
}

// ---------------------------------------------------------------- Spa

Future<String> _spa(HttpClient client, _Images images, _Resort r,
    String resortHtml) async {
  final getter = '  static PoolModel? get ${r.key}Spa';
  final hasSpa = RegExp('href="[^"]*/resorts/${r.slug}/spa["/?#]')
      .hasMatch(resortHtml);
  if (!hasSpa) return '$getter => null;\n\n';

  final raw = await _html(client, '${r.base}/spa');
  if (raw == null) {
    _warn('${r.slug}/spa khola jay nai');
    return '$getter => null;\n\n';
  }
  final main = _main(raw);
  final name = _h1(main);
  final info = _info(main);
  var about = '';
  final extras = <String>[];
  for (final s in _sections(main)) {
    final t = s.title.toLowerCase();
    if (t.contains('gallery')) continue;
    if (t.startsWith('about')) {
      about = s.paras.join('\n\n');
    } else if (s.items.isNotEmpty) {
      extras.add(_bullets(s.title, s.items));
    } else if (s.paras.isNotEmpty) {
      extras.add('${s.title}\n${s.paras.join('\n\n')}');
    }
  }
  final location = info['Location'] ?? '';
  final schedule = [
    for (final e in info.entries)
      if (e.key != 'Location') [e.key, e.value],
  ];
  final paths = await images.fetch(r.slug, _gallery(main, name));
  if (paths.isEmpty) {
    _warn('${r.slug}/spa image nai');
    return '$getter => null;\n\n';
  }
  stdout.writeln('  spa   ${r.slug} "$name" images=${paths.length}');
  return '$getter => PoolModel(\n'
      '    name: ${_q(name)},\n'
      '    location: ${_q(location)},\n'
      '    locationDetail: ${_q(location)},\n'
      '    about: ${_q([about, ...extras].where((s) => s.isNotEmpty).join('\n\n'))},\n'
      '    images: ${_strList(paths, '    ')},\n'
      '    schedule: ${_schedule(schedule, '    ')},\n'
      '  );\n\n';
}

// ---------------------------------------------------------------- Wellness

/// Resort page er "Wellness & Fitness" section:
/// <span title="description">Name</span> ... ar section er photo gulo.
Future<String> _wellness(
    _Images images, _Resort r, String resortHtml) async {
  final getter = '  static List<WellnessSection> get ${r.key}Wellness';
  final html = resortHtml
      .replaceAll(RegExp(r'<script[\s\S]*?</script>'), '')
      .replaceAll(RegExp(r'<!--[\s\S]*?-->'), '');
  final start = RegExp(r'<h2[^>]*>\s*Wellness &amp; Fitness\s*</h2>')
      .firstMatch(html);
  if (start == null) {
    _warn('${r.slug}: wellness section nai');
    return '$getter => const [];\n\n';
  }
  final end = html.indexOf('</section>', start.end);
  final sec = html.substring(start.end, end < 0 ? html.length : end);

  final items = <List<String>>[]; // [name, description]
  for (final m in RegExp(r'<span[^>]*\btitle="([^"]*)"[^>]*>([\s\S]*?)</span>')
      .allMatches(sec)) {
    final name = _text(m.group(2)!);
    if (name.isNotEmpty) items.add([name, _collapse(_decode(m.group(1)!))]);
  }
  final files = <String>[
    for (final i in _imgs(sec))
      if (!i.file.toLowerCase().contains('logo')) i.file,
  ].toSet().toList();
  final paths = await images.fetch(r.slug, files);
  if (items.isEmpty || paths.isEmpty) {
    _warn('${r.slug}: wellness item/image nai');
    return '$getter => const [];\n\n';
  }
  stdout.writeln('  well  ${r.slug} items=${items.length} images=${paths.length}');

  final b = StringBuffer('$getter => [\n')
    ..writeln('    WellnessSection(')
    ..writeln("      title: 'Wellness & Fitness',")
    ..writeln('      items: [');
  for (var i = 0; i < items.length; i++) {
    // Section e photo kom thakle ghuriye ghuriye use
    final img = paths[i % paths.length];
    b
      ..writeln('        WellnessItem(')
      ..writeln('          title: ${_q(items[i][0])},')
      ..writeln('          description: ${_q(items[i][1])},')
      ..writeln('          image: ${_q(img)},')
      ..writeln('          detail: PoolModel(')
      ..writeln('            name: ${_q(items[i][0])},')
      ..writeln("            location: '',")
      ..writeln("            locationDetail: '',")
      ..writeln('            about: ${_q(items[i][1])},')
      ..writeln('            images: ${_strList([img, ...paths.where((p) => p != img)], '            ')},')
      ..writeln('            schedule: const <ScheduleRow>[],')
      ..writeln('          ),')
      ..writeln('        ),');
  }
  b
    ..writeln('      ],')
    ..writeln('    ),')
    ..writeln('  ];\n');
  return b.toString();
}

// ---------------------------------------------------------------- main

Future<void> main() async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 20);
  final images = _Images(client);
  final out = StringBuffer()
    ..writeln('// GENERATED by tool/fetch_resort_pages.dart. Hate edit korbe na.')
    ..writeln('// Source: $_site')
    ..writeln("import 'package:diamond_club/data/models/amenity_models.dart';")
    ..writeln("import 'package:diamond_club/data/models/dining_models.dart';")
    ..writeln("import 'package:diamond_club/data/models/room_models.dart';")
    ..writeln()
    ..writeln('class ResortPagesData {')
    ..writeln('  ResortPagesData._();')
    ..writeln();

  for (final r in _resorts) {
    stdout.writeln('== ${r.program}/${r.slug}');
    final resortHtml = await _html(client, r.base);
    if (resortHtml == null) {
      _warn('${r.slug} resort page khola jay nai');
      continue;
    }
    out
      ..writeln('  // ---------------- ${r.slug}')
      ..write(await _rooms(client, images, r, resortHtml))
      ..write(await _dining(client, images, r))
      ..write(await _pools(client, images, r, resortHtml))
      ..write(await _spa(client, images, r, resortHtml))
      ..write(await _wellness(images, r, resortHtml));
  }
  out.writeln('}');
  client.close();

  File(_out).writeAsStringSync(out.toString());
  stdout.writeln('\nDone. images downloaded: ${images.downloaded}, '
      'image failures: ${images.failed}, warnings: $_warnings');
}
