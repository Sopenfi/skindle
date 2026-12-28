import 'dart:convert';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skindle/classes/player.dart';
import 'package:skindle/main.dart';
import 'package:skindle/widgets/typefield/smarttextfieldplayer.dart';

void main() {
  // Cached asset loads don't complete in a later test's zone.
  setUp(rootBundle.clear);

  testWidgets('home page shows both game modes', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    expect(find.text('PLAYERDLE'), findsOneWidget);
    expect(find.text('PLAYERDLE Infinite'), findsOneWidget);
  });

  for (final button in ['PLAYERDLE', 'PLAYERDLE Infinite']) {
    testWidgets('$button opens a loaded game', (tester) async {
      await tester.pumpWidget(const ProviderScope(child: MyApp()));
      await tester.tap(find.text(button));
      await tester.pump();
      // The player list is read from a real asset, outside the fake clock.
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 500)));
      await tester.pumpAndSettle();

      expect(find.byType(SmartFieldPlayer), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);

      // Typing shows the suggestions with a scrollbar that follows the list.
      await tester.enterText(find.byType(TextField), 's');
      await tester.pumpAndSettle();
      final scrollbar =
          tester.widget<RawScrollbar>(find.byType(RawScrollbar).last);
      expect(scrollbar.thumbColor, const Color(0xFFE38617));
      final list = tester.getRect(find.byType(ListView));
      final mouse = await tester.startGesture(
          list.topRight + const Offset(-5, 15),
          kind: PointerDeviceKind.mouse);
      await tester.pump(const Duration(milliseconds: 200));
      await mouse.moveBy(const Offset(0, 40));
      await tester.pump();
      await mouse.moveBy(const Offset(0, 40));
      await mouse.up();
      await tester.pumpAndSettle();
      expect(scrollbar.controller!.offset, greaterThan(0));

      // A short list fits, so there is nothing to scroll.
      await tester.enterText(find.byType(TextField), 'kar');
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsOneWidget);
      expect(scrollbar.controller!.position.maxScrollExtent, 0);
    });
  }

  test('player data parses and every country has a flag', () {
    final json =
        jsonDecode(File('assets/playersSpring2026.json').readAsStringSync())
            as List;
    final players = json.map((p) => Player.fromJson(p)).toList();

    expect(players, isNotEmpty);
    expect(players.where((p) => p.flag.contains('null')).map((p) => p.country),
        isEmpty);
  });
}
