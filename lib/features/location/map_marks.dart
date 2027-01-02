import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/features/child/presentation/widgets/utils/avatar_character_catalog.dart';

/// A picture for the map, which takes bitmaps and not widgets.
class MapMark {
  const MapMark(this.png, this.size);

  final Uint8List png;

  /// In logical pixels.
  final Size size;
}

/// The child's penguin in a round frame; the tip at the bottom middle is the
/// place itself.
Future<MapMark> drawChildMark(String? characterId, double pixelRatio) async {
  const size = Size(68, 80);
  const centre = Offset(34, 34);
  const radius = 30.0;
  final file = await rootBundle.load(resolvedCharacter(characterId).assetPath);
  final codec = await ui.instantiateImageCodec(
    file.buffer.asUint8List(file.offsetInBytes, file.lengthInBytes),
    targetWidth: (52 * pixelRatio).round(),
  );
  final penguin = (await codec.getNextFrame()).image;
  codec.dispose();
  final shape = Path.combine(
    PathOperation.union,
    Path()..addOval(Rect.fromCircle(center: centre, radius: radius)),
    Path()..addPolygon(const [
      Offset(24, 60),
      Offset(44, 60),
      Offset(34, 76),
    ], true),
  );
  final mark = await _draw(size, pixelRatio, (canvas) {
    canvas
      ..drawShadow(shape, AppColors.ink, 3, false)
      ..drawPath(shape, Paint()..color = AppColors.primary)
      ..drawCircle(centre, radius - 3.5, Paint()..color = AppColors.surface)
      ..clipPath(
        Path()..addOval(Rect.fromCircle(center: centre, radius: radius - 3.5)),
      );
    paintImage(
      canvas: canvas,
      rect: Rect.fromCenter(center: centre, width: 48, height: 48),
      image: penguin,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
    );
  });
  penguin.dispose();
  return mark;
}

/// Where the tip of [drawChildMark] is, as a share of the picture.
const Offset childMarkAnchor = Offset(0.5, 76 / 80);

/// The name of a place on a green label. It hangs under the middle of the
/// zone, so a child who is there does not cover it.
Future<MapMark> drawPlaceMark(
  String name,
  double pixelRatio, {
  TextDirection direction = TextDirection.ltr,
}) async {
  const gap = 8.0;
  final text = TextPainter(
    text: TextSpan(
      text: name,
      style: AppText.meta.copyWith(
        color: AppColors.textOnPrimary,
        fontWeight: FontWeight.w700,
      ),
    ),
    textDirection: direction,
    maxLines: 1,
    ellipsis: '…',
  )..layout(maxWidth: 130);
  final size = Size(
    (text.width + 24).ceilToDouble(),
    (text.height + 10 + gap).ceilToDouble(),
  );
  final mark = await _draw(size, pixelRatio, (canvas) {
    canvas.drawRRect(
      RRect.fromLTRBR(
        0,
        gap,
        size.width,
        size.height,
        Radius.circular((size.height - gap) / 2),
      ),
      Paint()..color = AppColors.primary,
    );
    text.paint(canvas, const Offset(12, gap + 5));
  });
  text.dispose();
  return mark;
}

Future<MapMark> _draw(
  Size size,
  double pixelRatio,
  void Function(Canvas canvas) paint,
) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..scale(pixelRatio);
  paint(canvas);
  final picture = recorder.endRecording();
  final image = await picture.toImage(
    (size.width * pixelRatio).ceil(),
    (size.height * pixelRatio).ceil(),
  );
  picture.dispose();
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return MapMark(data!.buffer.asUint8List(), size);
}
