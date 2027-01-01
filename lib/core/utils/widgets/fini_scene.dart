import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:safini/core/utils/widgets/fini_alive.dart';

/// What Fini is doing on the screen time card.
enum FiniMood {
  /// On the deck chair in the sun: there is time left.
  relax,

  /// Under the moon: the phone is paused.
  asleep,

  /// Standing with a phone: the limit is used up, or no phone is connected.
  waiting,

  /// Looking around: the child's phone went silent.
  lost,
}

/// Fini living on the screen time card.
///
/// The first time it is seen after the app starts, Fini walks in from the
/// edge, hops and lands on the deck chair. After that only a change of [mood]
/// moves it: it falls asleep, wakes up and hops back. Like the rest of
/// fini_alive.dart this only moves ready pictures.
class FiniScene extends StatefulWidget {
  const FiniScene({super.key, required this.mood, this.height = 98});

  final FiniMood mood;
  final double height;

  /// Fini walks in once per app start: on every visit it would get old.
  @visibleForTesting
  static bool greeted = false;

  @override
  State<FiniScene> createState() => _FiniSceneState();
}

enum _Move { none, arrive, change }

class _FiniSceneState extends State<FiniScene>
    with SingleTickerProviderStateMixin {
  static const double _side = 600;

  /// From outside the card to the foot of the chair.
  static const double _outside = 760;
  static const double _takeOff = 330;

  late final AnimationController _clock = AnimationController(
    vsync: this,
    value: FiniScene.greeted ? 1 : 0,
  );
  late FiniMood _from = widget.mood;
  late FiniMood _to = widget.mood;
  late _Move _move = FiniScene.greeted ? _Move.none : _Move.arrive;

  bool get _still => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (FiniScene.greeted || _move != _Move.arrive) return;
    if (_still) {
      _move = _Move.none;
    } else if (TickerMode.valuesOf(context).enabled) {
      // Not under the PIN, where nobody would see it.
      FiniScene.greeted = true;
      _arriveWhenReady();
    }
  }

  /// Every picture of the walk is decoded first: one that is still loading
  /// would leave the chair empty for a moment.
  Future<void> _arriveWhenReady() async {
    await Future.wait([
      for (final name in const [
        'fini-chair',
        'fini-sun',
        'fini-wave-arm',
        'fini-walk-body',
        'fini-walk-foot1',
        'fini-walk-foot2',
        'fini-jump',
        'fini-relax-body',
      ])
        precacheImage(AssetImage('assets/mascot/$name.png'), context),
    ]);
    if (!mounted) return;
    _play(const Duration(milliseconds: 1900));
    // For the first pause.
    for (final name in const ['fini-sleep-body', 'fini-moon', 'fini-z']) {
      unawaited(precacheImage(AssetImage('assets/mascot/$name.png'), context));
    }
  }

  @override
  void didUpdateWidget(FiniScene old) {
    super.didUpdateWidget(old);
    if (widget.mood == _to) return;
    if (_move == _Move.arrive) {
      // Still walking in: it ends up in the new mood.
      _to = widget.mood;
      return;
    }
    _from = _to;
    _to = widget.mood;
    if (_still) return;
    _move = _Move.change;
    _play(const Duration(milliseconds: 1100));
  }

  void _play(Duration duration) {
    _clock
      ..duration = duration
      ..forward(from: 0).whenComplete(() {
        if (mounted) setState(() => _move = _Move.none);
      });
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final edge = Directionality.of(context) == TextDirection.rtl ? -1.0 : 1.0;
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: widget.height,
        child: RepaintBoundary(
          child: FittedBox(
            child: SizedBox.square(
              dimension: _side,
              child: AnimatedBuilder(
                animation: _clock,
                builder: (context, _) =>
                    Stack(clipBehavior: Clip.none, children: _layers(edge)),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// [t] of the clock between [a] and [b], as 0 to 1.
  double _part(double a, double b, [Curve curve = Curves.linear]) =>
      curve.transform(((_clock.value - a) / (b - a)).clamp(0.0, 1.0));

  List<Widget> _layers(double edge) {
    return switch (_move) {
      _Move.none => [
        ..._sky(_to, 1),
        if (_to == FiniMood.relax) _chair(1),
        _figure(_to),
      ],
      _Move.arrive => _arrive(edge),
      _Move.change => _change(),
    };
  }

  List<Widget> _arrive(double edge) {
    final sits = _to == FiniMood.relax;
    final walk = _part(0, sits ? 0.55 : 0.72);
    final hop = _part(0.55, 0.78);
    final stop = sits ? _takeOff : 0.0;
    return [
      ..._sky(_to, _part(0, 0.4, Curves.easeOut)),
      if (sits) _chair(1, press: _bounce(_part(0.78, 1))),
      if (walk < 1)
        _WalkingFini(
          steps: walk * 6,
          dx: edge * (stop + (_outside - stop) * (1 - walk)),
        )
      else if (sits && hop < 1)
        _hop(hop, edge * _takeOff)
      else
        _land(_to, _part(sits ? 0.78 : 0.72, 1)),
    ];
  }

  List<Widget> _change() {
    final wasOnChair = _from == FiniMood.relax;
    final sits = _to == FiniMood.relax;
    final leave = _part(0, 0.3, Curves.easeIn);
    final hop = _part(0.25, 0.62);
    return [
      ..._sky(_from, 1 - _part(0, 0.45, Curves.easeIn)),
      ..._sky(_to, _part(0.4, 1, Curves.easeOut)),
      if (wasOnChair) _chair(1 - _part(0.15, 0.4)),
      if (sits) _chair(_part(0, 0.35), press: _bounce(_part(0.62, 1))),
      if (leave < 1)
        _squash(_figure(_from), leave * 0.16, opacity: 1 - _part(0.2, 0.3)),
      if (sits) ...[
        if (hop > 0 && hop < 1) _hop(hop, 0),
        if (hop >= 1) _land(_to, _part(0.62, 1)),
      ] else if (_clock.value > 0.25)
        _land(_to, _part(0.25, 0.85), opacity: _part(0.25, 0.4)),
    ];
  }

  /// Down, a little up, still.
  static double _bounce(double t) =>
      math.sin(t * 2.5 * math.pi) * (1 - t) * (1 - t);

  Widget _land(FiniMood mood, double t, {double opacity = 1}) =>
      _squash(_figure(mood), _bounce(t) * 0.2, opacity: opacity);

  Widget _squash(Widget child, double by, {double opacity = 1}) =>
      Positioned.fill(
        child: Opacity(
          opacity: opacity,
          child: Transform.scale(
            scaleX: 1 + by * 0.5,
            scaleY: 1 - by,
            alignment: const Alignment(0, 0.7),
            child: Stack(children: [child]),
          ),
        ),
      );

  Widget _hop(double t, double fromX) => Positioned.fill(
    child: Transform.translate(
      offset: Offset(fromX * (1 - t), -90 * math.sin(t * math.pi)),
      child: Transform.rotate(
        angle: -0.12 * math.sin(t * math.pi),
        // Standing Fini is taller than sitting: keep it below the button.
        child: Transform.scale(
          scale: 0.84,
          alignment: Alignment.bottomCenter,
          child: finiArt('fini-jump', fit: BoxFit.contain),
        ),
      ),
    ),
  );

  Widget _chair(double opacity, {double press = 0}) => Positioned.fill(
    child: Opacity(
      opacity: opacity,
      child: Transform.scale(
        scaleY: 1 - press * 0.06,
        alignment: Alignment.bottomCenter,
        child: finiArt('fini-chair', fit: BoxFit.contain),
      ),
    ),
  );

  /// The sun or the moon; it comes up and goes down with [up].
  List<Widget> _sky(FiniMood mood, double up) {
    if (up <= 0) return const [];
    final sun = mood == FiniMood.relax;
    if (!sun && mood != FiniMood.asleep) return const [];
    return [
      Positioned(
        left: sun ? 401 : 0,
        top: sun ? 14 : 0,
        width: sun ? 192 : 250,
        height: sun ? 192 : 133,
        child: Opacity(
          opacity: up,
          child: Transform.translate(
            offset: Offset(0, 150 * (1 - up)),
            child: sun ? const _Sun() : finiArt('fini-moon'),
          ),
        ),
      ),
    ];
  }

  Widget _figure(FiniMood mood) => Positioned.fill(
    key: ValueKey('fini-${mood.name}'),
    child: switch (mood) {
      FiniMood.relax => const _SunbathingFini(),
      FiniMood.asleep => const Align(
        alignment: Alignment.bottomCenter,
        child: SleepingFini(),
      ),
      FiniMood.waiting => RockingArt(
        child: finiArt('fini-wait', fit: BoxFit.contain),
      ),
      FiniMood.lost => RockingArt(
        child: finiArt('fini-oops', fit: BoxFit.contain),
      ),
    },
  );
}

/// Turns by one ray per loop, so the loop has no seam.
class _Sun extends StatelessWidget {
  const _Sun();

  @override
  Widget build(BuildContext context) => FiniLoop(
    period: const Duration(seconds: 6),
    builder: (context, clock) => AnimatedBuilder(
      animation: clock,
      child: finiArt('fini-sun'),
      builder: (context, child) =>
          Transform.rotate(angle: clock.value * math.pi / 4, child: child),
    ),
  );
}

class _SunbathingFini extends StatelessWidget {
  const _SunbathingFini();

  @override
  Widget build(BuildContext context) => FiniLoop(
    period: const Duration(milliseconds: 3600),
    builder: (context, clock) => AnimatedBuilder(
      animation: clock,
      child: finiArt('fini-relax-body', fit: BoxFit.contain),
      builder: (context, child) {
        final breath = math.sin(clock.value * 2 * math.pi);
        return Transform.scale(
          scaleX: 1 + breath * 0.006,
          scaleY: 1 + breath * 0.016,
          alignment: const Alignment(0, 0.6),
          child: child,
        );
      },
    ),
  );
}

/// A waddle: the body tips from foot to foot, and the free foot lifts.
class _WalkingFini extends StatelessWidget {
  const _WalkingFini({required this.steps, required this.dx});

  final double steps;
  final double dx;

  @override
  Widget build(BuildContext context) {
    final swing = math.sin(steps * math.pi);
    Widget foot(String name, double left, double top, Size size, double lift) =>
        Positioned(
          left: left,
          top: top - math.max(0, lift) * 34,
          width: size.width,
          height: size.height,
          child: finiArt(name),
        );
    return Positioned(
      left: 52,
      top: 0,
      width: 496,
      height: 600,
      child: Transform.translate(
        offset: Offset(dx, -swing.abs() * 12),
        child: Transform.rotate(
          angle: swing * 0.1,
          alignment: const Alignment(0, 0.95),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(child: finiArt('fini-wave-arm')),
              Positioned.fill(child: finiArt('fini-walk-body')),
              foot('fini-walk-foot1', 81, 542, const Size(114, 58), swing),
              foot('fini-walk-foot2', 286, 546, const Size(117, 54), -swing),
            ],
          ),
        ),
      ),
    );
  }
}
