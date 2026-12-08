@Tags(['screens'])
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/features/dashboard/controllers/dashboard_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/controllers/active_people_controller.dart';
import 'package:vanglish/features/profile/services/profile_mock_data.dart';
import 'package:vanglish/features/profile/sub_features/overview/controllers/profile_controller.dart';
import 'package:vanglish/features/store/controllers/pricing_controller.dart';

import '../helpers/screen_harness.dart';

/// Saves PNGs of messages, people, profile and store screens to build/screens/.
/// Run: flutter test --tags screens --run-skipped --update-goldens
void main() {
  final outDir = Directory('build/screens')..createSync(recursive: true);
  Uri out(String name) => Uri.file('${outDir.absolute.path}${Platform.pathSeparator}$name.png');

  setUp(ScreenHarness.setUp);
  tearDown(ScreenHarness.tearDown);

  Future<void> shot(WidgetTester tester, String name) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await ScreenHarness.settle(tester);
    await expectLater(find.byType(MaterialApp), matchesGoldenFile(out(name)));
  }

  Future<void> closeOverlay(WidgetTester tester) async {
    Get.back<void>();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  final profile = ProfileMockData.profile;

  final simple = <String, (String route, Object? args, double height)>{
    'direct_chat': (
      AppRoutes.directChat,
      const MemberModel(id: 'u_safa', name: 'Safa Rahman', isOnline: true),
      844,
    ),
    'profile': (AppRoutes.profile, null, 1100),
    'edit_profile': (AppRoutes.editProfile, profile, 1000),
    'personal_info': (AppRoutes.personalInfo, profile, 1000),
    'interested_languages': (AppRoutes.interestedLanguages, profile, 1000),
    'change_password': (AppRoutes.changePassword, null, 844),
    'pricing': (AppRoutes.pricing, null, 1500),
  };

  for (final entry in simple.entries) {
    testWidgets(entry.key, (tester) async {
      final (route, args, height) = entry.value;
      debugDisableShadows = false;
      await ScreenHarness.pumpRoute(tester, route, arguments: args, height: height);
      await shot(tester, entry.key);
      debugDisableShadows = true;
    });
  }

  for (final (name, tab) in [
    ('messages_tab', AppNavTab.message),
    ('active_people_tab', AppNavTab.active),
  ]) {
    testWidgets(name, (tester) async {
      debugDisableShadows = false;
      await ScreenHarness.pumpRoute(tester, AppRoutes.home, height: 1000);
      Get.find<DashboardController>().selectTab(tab);
      await shot(tester, name);
      debugDisableShadows = true;
    });
  }

  testWidgets('partner_filter_sheet', (tester) async {
    debugDisableShadows = false;
    await ScreenHarness.pumpRoute(tester, AppRoutes.home);
    Get.find<DashboardController>().selectTab(AppNavTab.active);
    await tester.pump();
    Get.find<ActivePeopleController>().openFilters();
    await shot(tester, 'partner_filter_sheet');
    await closeOverlay(tester);
    debugDisableShadows = true;
  });

  testWidgets('delete_account_dialog', (tester) async {
    debugDisableShadows = false;
    await ScreenHarness.pumpRoute(tester, AppRoutes.profile);
    Get.find<ProfileController>().confirmDelete();
    await shot(tester, 'delete_account_dialog');
    await closeOverlay(tester);
    debugDisableShadows = true;
  });

  testWidgets('confirm_purchase_sheet', (tester) async {
    debugDisableShadows = false;
    await ScreenHarness.pumpRoute(tester, AppRoutes.pricing);
    final controller = Get.find<PricingController>();
    controller.choose(controller.plans[1]);
    await shot(tester, 'confirm_purchase_sheet');
    await closeOverlay(tester);
    debugDisableShadows = true;
  });
}
