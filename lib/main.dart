import 'package:diamond_club/site/site_repository.dart';
import 'package:flutter/material.dart';
import 'app/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SiteRepository.instance.load();

  runApp(const MyApp());
}
