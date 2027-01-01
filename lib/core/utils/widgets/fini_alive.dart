import 'dart:math' as math;

import 'package:flutter/material.dart';

/// One looping clock for a Fini that moves.
///
/// Everything here only moves pictures that are already decoded (slide, turn,
/// scale), which the GPU does on its own layer: nothing is laid out or drawn
/// again per frame, so it stays smooth on a cheap phone. It stops with
/// reduced motion and while its tab or screen is hidden.
class FiniLoop extends StatefulWidget {
  const FiniLoop({super.key, required this.period, required this.builder});

  final Duration period;
  final Widget Function(BuildContext context, Animation<double> clock) builder;

  @override
  State<FiniLoop> createState() => _FiniLoopState();
}

class _FiniLoopState extends State<FiniLoop> with SingleTickerProviderStateMixin {
  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: widget.period,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      _clock
        ..stop()
        ..value = 0;
    } else if (!_clock.isAnimating) {
      _clock.repeat();
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      RepaintBoundary(child: widget.builder(context, _clock));
}

/// A layer of Fini from `assets/mascot/`.
Widget finiArt(String name, {BoxFit fit = BoxFit.fill}) => Image.asset(
  'assets/mascot/$name.png',
  fit: fit,
  filterQuality: FilterQuality.medium,
  excludeFromSemantics: true,
);

/// Fini waves a flipper: two waves, then a short rest.
class WavingFini extends StatelessWidget {
  const WavingFini({super.key});

  /// Size of the art both layers are cut from.
  static const Size _canvas = Size(496, 600);

  /// The shoulder, as a fraction of the canvas.
  static const Alignment _shoulder = Alignment(
    122 / 496 * 2 - 1,
    330 / 600 * 2 - 1,
  );

  /// The flipper only swings away from the head: the other way would open a
  /// gap at the shoulder.
  static double angleAt(double t) {
    if (t >= 0.7) return 0;
    final swing = math.sin(t / 0.7 * 3 * math.pi);
    return -0.24 * swing * swing;
  }

  @override
  Widget build(BuildContext context) {
    final arm = finiArt('fini-wave-arm');
    final body = finiArt('fini-wave-body');
    return FittedBox(
      child: SizedBox.fromSize(
        size: _canvas,
        child: FiniLoop(
          period: const Duration(milliseconds: 2000),
          builder: (context, clock) => Stack(
            clipBehavior: Clip.none,
            fit: StackFit.expand,
            children: [
              AnimatedBuilder(
                animation: clock,
                child: arm,
                builder: (context, child) => Transform.rotate(
                  angle: angleAt(clock.value),
                  alignment: _shoulder,
                  child: child,
                ),
              ),
              body,
            ],
          ),
        ),
      ),
    );
  }
}

/// Fini asleep: the back rises and falls, and Z's drift up one by one.
class SleepingFini extends StatelessWidget {
  const SleepingFini({super.key});

  static const Size _canvas = Size(600, 576);

  @override
  Widget build(BuildContext context) {
    final body = finiArt('fini-sleep-body');
    final z = finiArt('fini-z');
    return FittedBox(
      child: SizedBox.fromSize(
        size: _canvas,
        child: FiniLoop(
          period: const Duration(milliseconds: 3600),
          builder: (context, clock) => Stack(
            clipBehavior: Clip.none,
            fit: StackFit.expand,
            children: [
              AnimatedBuilder(
                animation: clock,
                child: body,
                builder: (context, child) {
                  final breath = math.sin(clock.value * 2 * math.pi);
                  return Transform.scale(
                    scaleX: 1 - breath * 0.006,
                    scaleY: 1 + breath * 0.02,
                    alignment: Alignment.bottomCenter,
                    child: child,
                  );
                },
              ),
              for (var i = 0; i < 3; i++)
                Positioned(
                  left: 360,
                  top: 150,
                  width: 96,
                  height: 98,
                  child: AnimatedBuilder(
                    animation: clock,
                    child: z,
                    builder: (context, child) {
                      final t = (clock.value + i / 3) % 1;
                      return Opacity(
                        opacity: (math.sin(t * math.pi) * 1.5).clamp(0, 1),
                        child: Transform.translate(
                          offset: Offset(
                            t * 130 + math.sin(t * 2 * math.pi) * 10,
                            -t * 170,
                          ),
                          child: Transform.scale(
                            scale: 0.55 + t * 0.7,
                            child: child,
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A flat picture that rocks on its feet, for the child's avatar.
class RockingArt extends StatelessWidget {
  const RockingArt({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => FiniLoop(
    period: const Duration(milliseconds: 2800),
    builder: (context, clock) => AnimatedBuilder(
      animation: clock,
      child: child,
      builder: (context, child) {
        final t = clock.value * 2 * math.pi;
        return Transform.rotate(
          angle: math.sin(t) * 0.055,
          alignment: const Alignment(0, 0.6),
          child: Transform.scale(
            scaleY: 1 + math.sin(t * 2) * 0.018,
            alignment: const Alignment(0, 0.6),
            child: child,
          ),
        );
      },
    ),
  );
}
