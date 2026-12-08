@Tags(['screens'])
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/features/create_room/controllers/create_room_controller.dart';
import 'package:vanglish/features/create_room/models/room_topic.dart';

import '../helpers/screen_harness.dart';

/// Saves PNGs of the create-room screens to build/screens/.
/// Run: flutter test --tags screens --run-skipped --update-goldens
void main() {
  final outDir = Directory('build/screens')..createSync(recursive: true);
  Uri out(String name) => Uri.file('${outDir.absolute.path}${Platform.pathSeparator}$name.png');

  setUp(ScreenHarness.setUp);
  tearDown(ScreenHarness.tearDown);

  final steps = <String, (double height, void Function(CreateRoomController) setUp)>{
    'create_room_1_language': (1230, (_) {}),
    'create_room_2_topic': (1000, (c) => c.goTo(CreateRoomStep.topic)),
    'create_room_3_settings': (1290, (c) => c.goTo(CreateRoomStep.settings)),
    'create_room_4_review': (
      940,
      (c) {
        c
          ..roomName.value = 'The Cinephile Hub'
          ..selectTopic(RoomTopic.movies)
          ..setPrivate(value: true)
          ..goTo(CreateRoomStep.review);
      },
    ),
  };

  for (final entry in steps.entries) {
    testWidgets(entry.key, (tester) async {
      final (height, prepare) = entry.value;
      debugDisableShadows = false;
      await ScreenHarness.pumpRoute(tester, AppRoutes.createRoom, height: height);
      prepare(Get.find<CreateRoomController>());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await ScreenHarness.settle(tester);
      await expectLater(find.byType(MaterialApp), matchesGoldenFile(out(entry.key)));
      debugDisableShadows = true;
    });
  }

  testWidgets('create_room_5_success', (tester) async {
    debugDisableShadows = false;
    await ScreenHarness.pumpRoute(
      tester,
      AppRoutes.createRoomSuccess,
      arguments: RoomModel(
        id: 'room_new',
        title: 'Linguists United',
        language: 'English',
        participantCount: 15,
        participantAvatars: MockImages.avatars.sublist(0, 3),
      ),
      height: 922,
    );
    await expectLater(find.byType(MaterialApp), matchesGoldenFile(out('create_room_5_success')));
    debugDisableShadows = true;
  });
}
