@Tags(['screens'])
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/report_args_model.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/features/report/models/report_category.dart';
import 'package:vanglish/features/report/models/report_draft_model.dart';
import 'package:vanglish/features/room_call/sub_features/call/controllers/room_call_controller.dart';

import '../helpers/screen_harness.dart';

/// Saves PNGs of the room screens to build/screens/.
/// Run: flutter test --tags screens --run-skipped --update-goldens
void main() {
  final outDir = Directory('build/screens')..createSync(recursive: true);
  Uri out(String name) => Uri.file('${outDir.absolute.path}${Platform.pathSeparator}$name.png');

  setUp(ScreenHarness.setUp);
  tearDown(ScreenHarness.tearDown);

  final room = RoomModel(
    id: 'room_1',
    title: "Akatsuki's World",
    language: 'Bengali',
    participantCount: 34,
    participantAvatars: MockImages.avatars.sublist(0, 2),
    coverImage: MockImages.avatars[2],
  );
  const reportArgs = ReportArgsModel(
    target: ReportTarget.message,
    targetId: 'm_1',
    roomName: "Akatsuki's World",
    reportedUserName: 'Priyam Das',
  );

  final screens = <String, (String route, Object? args, double height)>{
    'room_call': (AppRoutes.roomCall, room, 884),
    'call_participants': (AppRoutes.callParticipants, room, 884),
    'my_rooms': (AppRoutes.home, AppNavTab.myRooms, 1103),
    'room_chat': (AppRoutes.roomChat, room, 884),
    'room_info': (AppRoutes.roomInfo, room, 1640),
    'room_members': (AppRoutes.roomMembers, room, 1000),
    'pending_members': (AppRoutes.roomPendingMembers, room, 884),
    'report_type': (AppRoutes.report, reportArgs, 884),
    'report_details': (
      AppRoutes.reportDetails,
      const ReportDraftModel(args: reportArgs, category: ReportCategory.spam),
      1000,
    ),
    'report_success': (AppRoutes.reportSuccess, reportArgs, 884),
    'room_reported': (
      AppRoutes.reportSuccess,
      const ReportArgsModel(
        target: ReportTarget.room,
        targetId: 'room_1',
        roomName: "Akatsuki's World",
      ),
      884,
    ),
  };

  for (final entry in screens.entries) {
    testWidgets(entry.key, (tester) async {
      final (route, args, height) = entry.value;
      debugDisableShadows = false;
      await ScreenHarness.pumpRoute(tester, route, arguments: args, height: height);
      await expectLater(find.byType(MaterialApp), matchesGoldenFile(out(entry.key)));
      debugDisableShadows = true;
    });
  }

  // States reached through taps on the call screen.
  final callStates = <String, void Function(RoomCallController)>{
    'call_screen_sharing': (c) => c.toggleScreenShare(),
    'call_options': (c) => c.openOptions(),
  };
  for (final entry in callStates.entries) {
    testWidgets(entry.key, (tester) async {
      debugDisableShadows = false;
      await ScreenHarness.pumpRoute(tester, AppRoutes.roomCall, arguments: room, height: 884);
      entry.value(Get.find<RoomCallController>());
      await tester.pump(const Duration(milliseconds: 500));
      await ScreenHarness.settle(tester);
      await expectLater(find.byType(MaterialApp), matchesGoldenFile(out(entry.key)));
      debugDisableShadows = true;
      // Close sheets so no animation ticker outlives the test.
      if (Get.isBottomSheetOpen ?? false) Get.back<void>();
      await tester.pump(const Duration(seconds: 1));
    });
  }
}
