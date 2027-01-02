import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/features/location/map_marks.dart';
import 'package:safini/features/location/map_style.dart';

Future<ui.Image> decode(MapMark mark) async {
  final codec = await ui.instantiateImageCodec(mark.png);
  return (await codec.getNextFrame()).image;
}

Future<int> alphaAt(ui.Image image, double x, double y) async {
  final data = await image.toByteData();
  final offset = ((y.floor() * image.width) + x.floor()) * 4;
  return data!.getUint8(offset + 3);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every map style rule is one the map understands', () {
    final rules = jsonDecode(safiniMapStyle) as List;
    expect(rules, isNotEmpty);
    for (final rule in rules.cast<Map<String, dynamic>>()) {
      for (final styler in (rule['stylers'] as List).cast<Map>()) {
        final color = styler['color'];
        if (color == null) {
          expect(styler['visibility'], 'off');
        } else {
          expect(color, matches(RegExp(r'^#[0-9a-f]{6}$')));
        }
      }
    }
  });

  testWidgets('the tip of the child mark is its anchor', (tester) async {
    await tester.runAsync(() async {
      final mark = await drawChildMark('char_01', 3);
      final image = await decode(mark);
      expect(image.width, mark.size.width * 3);
      expect(image.height, mark.size.height * 3);
      final tip = childMarkAnchor.dy * image.height;
      expect(await alphaAt(image, image.width / 2, tip - 9), 255);
      expect(await alphaAt(image, 1, 1), 0);
    });
  });

  testWidgets('an unknown or missing penguin still gives a mark', (
    tester,
  ) async {
    await tester.runAsync(() async {
      expect((await drawChildMark(null, 2)).png, isNotEmpty);
      expect((await drawChildMark('char_99', 2)).png, isNotEmpty);
    });
  });

  testWidgets('a place label keeps the middle of the zone free and a long '
      'name short', (tester) async {
    await tester.runAsync(() async {
      final short = await drawPlaceMark('Home', 2);
      final long = await drawPlaceMark('A very long name of a place ' * 4, 2);
      expect(long.size.width, lessThanOrEqualTo(154));
      expect(short.size.width, lessThan(long.size.width));
      final image = await decode(short);
      expect(await alphaAt(image, image.width / 2, 4), 0);
      final data = await image.toByteData();
      final at = ((image.height ~/ 2 + 8) * image.width + 12) * 4;
      expect(
        Color.fromARGB(
          data!.getUint8(at + 3),
          data.getUint8(at),
          data.getUint8(at + 1),
          data.getUint8(at + 2),
        ),
        AppColors.primary,
      );
    });
  });
}
