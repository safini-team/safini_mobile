import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/utils/widgets/fini_alive.dart';

/// Fini on the rocket that brings an update. The rocket hangs in the air and
/// its flame flickers; the first time it shows, it flies in from below.
class UpdateRocket extends StatelessWidget {
  const UpdateRocket({super.key});

  static const Size _canvas = Size(494, 512);

  /// Where the flame leaves the rocket.
  static const Alignment _nozzle = Alignment(
    205 / 494 * 2 - 1,
    408 / 512 * 2 - 1,
  );

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final body = _art('fini-rocket');
    final flame = _art('fini-rocket-flame');
    return FittedBox(
      child: SizedBox.fromSize(
        size: _canvas,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: still ? 1 : 0, end: 1),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeOutBack,
          builder: (context, arrived, child) => Transform.translate(
            offset: Offset(-260, 300) * (1 - arrived),
            child: Opacity(opacity: arrived.clamp(0, 1), child: child),
          ),
          child: FiniLoop(
            period: const Duration(milliseconds: 3000),
            builder: (context, clock) => AnimatedBuilder(
              animation: clock,
              builder: (context, _) {
                final turn = clock.value * 2 * math.pi;
                return Transform.translate(
                  offset: Offset(5 * math.sin(turn), -9 * math.sin(turn * 2)),
                  child: Transform.rotate(
                    angle: 0.022 * math.sin(turn),
                    child: Stack(
                      fit: StackFit.expand,
                      clipBehavior: Clip.none,
                      children: [
                        // Behind the drawing, which has a flame of its own:
                        // this one only ever reaches past it.
                        Transform.scale(
                          scale: 1.14 + 0.13 * math.sin(turn * 9),
                          alignment: _nozzle,
                          child: flame,
                        ),
                        body,
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  static Widget _art(String name) => Image.asset(
    'assets/mascot/$name.webp',
    fit: BoxFit.fill,
    filterQuality: FilterQuality.medium,
    excludeFromSemantics: true,
  );
}

/// The night sky the rocket flies through: stars that twinkle and streaks
/// that rush past it.
class UpdateSky extends StatelessWidget {
  const UpdateSky({super.key});

  @override
  Widget build(BuildContext context) => FiniLoop(
    period: const Duration(seconds: 6),
    builder: (context, clock) =>
        CustomPaint(painter: _SkyPainter(clock), size: Size.infinite),
  );
}

class _SkyPainter extends CustomPainter {
  _SkyPainter(this.clock) : super(repaint: clock);

  final Animation<double> clock;

  static final List<(double, double, double, int)> _streaks = () {
    final random = math.Random(7);
    return [
      for (var i = 0; i < 12; i++)
        (
          random.nextDouble(),
          random.nextDouble(),
          0.5 + random.nextDouble() * 0.5,
          // Whole laps, so the loop has no seam.
          2 + random.nextInt(3),
        ),
    ];
  }();

  static final List<(double, double, double)> _stars = () {
    final random = math.Random(21);
    return [
      for (var i = 0; i < 16; i++)
        (random.nextDouble(), random.nextDouble(), random.nextDouble()),
    ];
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final t = clock.value;
    canvas.clipRect(Offset.zero & size);
    final line = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2;
    // The rocket flies up and to the right, so the sky runs down to the left.
    const run = Offset(-0.62, 0.78);
    final path = size.height * 1.35;
    for (final (x, start, depth, laps) in _streaks) {
      final along = (start + t * laps) % 1;
      final head =
          Offset(size.width * x * 1.5, -size.height * 0.15) +
          run * (path * along);
      line.color = Colors.white.withValues(alpha: 0.13 * depth);
      canvas.drawLine(head, head - run * (44 * depth), line);
    }
    final star = Paint();
    for (final (x, y, phase) in _stars) {
      final glow = 0.5 + 0.5 * math.sin((t * 3 + phase) * 2 * math.pi);
      star.color = (phase > 0.6 ? AppColors.coin : Colors.white).withValues(
        alpha: 0.15 + 0.5 * glow,
      );
      _sparkle(
        canvas,
        Offset(x * size.width, y * size.height),
        2 + 3 * phase * (0.6 + 0.4 * glow),
        star,
      );
    }
  }

  /// The four-point star of the Fini drawings.
  void _sparkle(Canvas canvas, Offset c, double r, Paint paint) {
    canvas.drawPath(
      Path()
        ..moveTo(c.dx, c.dy - r)
        ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
        ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
        ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
        ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r),
      paint,
    );
  }

  @override
  bool shouldRepaint(_SkyPainter old) => old.clock != clock;
}
