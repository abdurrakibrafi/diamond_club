import 'package:diamond_club/feature/events/events_controller.dart';
import 'package:diamond_club/site/site_navigator.dart';
import 'package:diamond_club/site/site_page_screen.dart';
import 'package:diamond_club/site/site_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Weddings & Destination Events (website /weddings-events, the
/// "Weddings & Events" item in the website's menu).
class EventsScreen extends GetView<EventsController> {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: SiteColors.cream,
      body: SitePageView(path: SitePaths.events),
    );
  }
}
