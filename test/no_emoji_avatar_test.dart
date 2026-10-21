import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/utils/child_avatar_look.dart';
import 'package:safini/core/utils/widgets/ds/ds_avatar.dart';
import 'package:safini/features/child/presentation/widgets/safini_avatar.dart';

/// Kids are always penguins: an emoji face is never drawn, even for a child
/// whose saved avatar still holds one or no character at all.
void main() {
  Future<SafiniAvatar> render(WidgetTester tester, ChildAvatarLook look) async {
    await tester.pumpWidget(
      MaterialApp(
        home: DsChildAvatar.fromLook(look: look, color: Colors.teal),
      ),
    );
    expect(find.text('😊'), findsNothing);
    expect(find.text('😎'), findsNothing);
    return tester.widget<SafiniAvatar>(find.byType(SafiniAvatar));
  }

  testWidgets('a saved character is drawn', (tester) async {
    final avatar = await render(
      tester,
      ChildAvatarLook.fromAvatarState({'character_id': 'char_14'}),
    );
    expect(avatar.characterId, 'char_14');
  });

  testWidgets('an old emoji face draws the fallback penguin', (tester) async {
    final avatar = await render(
      tester,
      ChildAvatarLook.fromAvatarState({
        'emojis': {'face': '😎'},
      }),
    );
    expect(avatar.characterId, 'char_02');
  });

  testWidgets('no avatar at all draws the fallback penguin', (tester) async {
    final avatar = await render(tester, const ChildAvatarLook());
    expect(avatar.characterId, 'char_02');
  });
}
