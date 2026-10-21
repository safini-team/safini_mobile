import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/art/safini_art.dart';
import 'package:safini/features/onboarding/fini.dart';

/// Safini draws its own pictures; an emoji is only ever a stored key.
void main() {
  test('every picture ships as an asset', () {
    for (final art in SafiniArt.values) {
      expect(File(art.asset).existsSync(), isTrue, reason: art.asset);
    }
    for (final pose in FiniPose.values) {
      expect(File(pose.asset).existsSync(), isTrue, reason: pose.asset);
    }
  });

  test('stored emoji keys map to pictures, with or without the selector', () {
    expect(SafiniArt.forEmoji('🛏️'), SafiniArt.bed);
    expect(SafiniArt.forEmoji('🛏'), SafiniArt.bed);
    expect(SafiniArt.forEmoji('🎁'), SafiniArt.gift);
    expect(SafiniArt.forEmoji('1️⃣'), SafiniArt.once);
    expect(SafiniArt.forEmoji('🦄'), isNull);
    expect(SafiniArt.forEmoji(null), isNull);
  });

  test('every emoji the app offers or stores has a picture', () {
    // Each emoji literal in app code is a key some screen may draw.
    final emoji = RegExp(
      '[\u{1F300}-\u{1FAFF}\u{2600}-\u{27BF}\u{2B50}\u{23F1}]',
      unicode: true,
    );
    const ignored = [
      'lib/core/translation/generated/',
      'lib/design_preview',
      '/dev/',
      // Legacy avatar keys: the avatar is always a penguin now.
      'child_avatar_look.dart',
      'profile_cubit.dart',
      'profile_state.dart',
      'reward_store_cubit.dart',
    ];
    // Plain glyphs, and keys drawn as their own widget: the coin token and
    // the warning icon.
    const handled = {'✕', '✓', '★', '⚠', '🪙'};
    final missing = <String>{};
    for (final file in Directory('lib').listSync(recursive: true)) {
      if (file is! File || !file.path.endsWith('.dart')) continue;
      if (ignored.any(file.path.contains)) continue;
      for (final line in file.readAsLinesSync()) {
        final code = line.trimLeft();
        if (code.startsWith('//')) continue;
        for (final match in emoji.allMatches(line)) {
          final key = match.group(0)!;
          if (!handled.contains(key) && SafiniArt.forEmoji(key) == null) {
            missing.add('$key in ${file.path}');
          }
        }
      }
    }
    expect(missing, isEmpty);
  });
}
