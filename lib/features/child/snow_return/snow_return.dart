import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/core/utils/widgets/fini_alive.dart';
import 'package:safini/features/child/snow_return/snow_visits.dart';
import 'package:safini/features/onboarding/fini.dart';

/// `--dart-define=SNOW_DEMO=true` greets on every start, to try the screen
/// without waiting three days.
const bool _snowDemo = bool.fromEnvironment('SNOW_DEMO');

/// Puts [SnowReturn] over the child's app after a long break.
class SnowReturnHost extends StatefulWidget {
  const SnowReturnHost({
    super.key,
    required this.userId,
    required this.visits,
    required this.child,
    this.now = DateTime.now,
  });

  final String? userId;
  final SnowVisits? visits;
  final Widget child;
  final DateTime Function() now;

  @override
  State<SnowReturnHost> createState() => _SnowReturnHostState();
}

class _SnowReturnHostState extends State<SnowReturnHost>
    with WidgetsBindingObserver {
  late bool _snowed = _arrive() || _snowDemo;

  bool _arrive() {
    final userId = widget.userId;
    if (userId == null) return false;
    return widget.visits?.arrive(userId, widget.now()) ?? false;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  /// Safini can sit in memory for days, so coming back counts as a visit too.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _arrive() && !_snowed) {
      setState(() => _snowed = true);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      widget.child,
      if (_snowed)
        SnowReturn(
          key: const ValueKey('snow-return'),
          onDone: () => setState(() => _snowed = false),
        ),
    ],
  );
}

/// Fini got snowed in while the child was away. The child wipes the frost off
/// the screen with a finger, Fini wakes up, and Safini opens.
class SnowReturn extends StatefulWidget {
  const SnowReturn({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<SnowReturn> createState() => _SnowReturnState();
}

class _SnowReturnState extends State<SnowReturn> with TickerProviderStateMixin {
  late final AnimationController _snowfall = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 9),
  )..repeat();

  /// 0 frosted, 1 melted. Runs once enough is wiped.
  late final AnimationController _melt = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  );
  late final AnimationController _leave = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );

  final _wiped = _Wiped();
  ui.Image? _frost;
  Timer? _hintTimer;
  Timer? _doneTimer;
  bool _hint = false;
  bool _awake = false;

  @override
  void initState() {
    super.initState();
    _hintTimer = Timer(const Duration(milliseconds: 1700), _showHint);
    unawaited(_loadFrost());
  }

  Future<void> _loadFrost() async {
    try {
      final data = await rootBundle.load('assets/splash/frost.webp');
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      codec.dispose();
      if (!mounted) return frame.image.dispose();
      setState(() => _frost = frame.image);
    } catch (_) {
      // The ice is still there without its crystals.
    }
  }

  @override
  void dispose() {
    _hintTimer?.cancel();
    _doneTimer?.cancel();
    _snowfall.dispose();
    _melt.dispose();
    _leave.dispose();
    _wiped.dispose();
    _frost?.dispose();
    super.dispose();
  }

  void _showHint() {
    if (mounted && !_hint) setState(() => _hint = true);
  }

  void _wipe(Offset at, {bool start = false}) {
    if (_awake) return;
    _showHint();
    _wiped.add(at, MediaQuery.sizeOf(context), start: start);
    if (_wiped.share >= _Wiped.enough) _wake();
  }

  void _wake() {
    HapticFeedback.mediumImpact();
    setState(() => _awake = true);
    _melt.forward();
    _doneTimer = Timer(const Duration(milliseconds: 2400), _finish);
  }

  Future<void> _finish() async {
    _doneTimer?.cancel();
    if (_leave.isAnimating) return;
    await _leave.forward();
    if (mounted) widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final size = MediaQuery.sizeOf(context);
    final h = size.height;
    return FadeTransition(
      opacity: ReverseAnimation(_leave),
      child: Material(
        type: MaterialType.transparency,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Nothing under the ice can be tapped; the finger only wipes.
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              excludeFromSemantics: true,
              onTap: _awake ? _finish : null,
              onPanStart: (d) => _wipe(d.localPosition, start: true),
              onPanUpdate: (d) => _wipe(d.localPosition),
              child: FadeTransition(
                opacity: ReverseAnimation(_melt),
                child: RepaintBoundary(
                  child: CustomPaint(
                    size: Size.infinite,
                    painter: _IcePainter(_wiped, _frost),
                  ),
                ),
              ),
            ),
            // A light mist stays behind Fini once the ice is gone.
            IgnorePointer(
              child: FadeTransition(
                opacity: _melt,
                child: const ColoredBox(color: Color(0xB8DCEDE5)),
              ),
            ),
            IgnorePointer(
              child: RepaintBoundary(
                child: CustomPaint(painter: _SnowfallPainter(_snowfall)),
              ),
            ),
            const IgnorePointer(
              child: RepaintBoundary(
                child: CustomPaint(painter: _DriftPainter(front: false)),
              ),
            ),
            IgnorePointer(
              child: _awake ? _awakeFini(h) : _asleepFini(h),
            ),
            // The drift in front sinks as the ice goes, and digs Fini out.
            IgnorePointer(
              child: RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _wiped,
                  child: const CustomPaint(
                    size: Size.infinite,
                    painter: _DriftPainter(front: true),
                  ),
                  builder: (context, child) => Transform.translate(
                    offset: Offset(0, h * 0.045 * _wiped.progress),
                    child: child,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 24,
              right: 24,
              top: h * 0.27,
              child: IgnorePointer(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _awake
                      ? _Bubble(
                          key: const ValueKey('snow-back'),
                          title: s.snowBackTitle,
                          body: s.snowBackBody,
                        )
                      : _hint
                      ? _Words(
                          key: const ValueKey('snow-wipe'),
                          title: s.snowWipeTitle,
                          body: s.snowWipeBody,
                        )
                      : _Words(
                          key: const ValueKey('snow-away'),
                          title: s.snowAwayTitle,
                          body: s.snowAwayBody,
                        ),
                ),
              ),
            ),
            if (!_awake)
              Positioned(
                right: 14,
                top: MediaQuery.paddingOf(context).top + 10,
                child: Semantics(
                  button: true,
                  child: Pressable(
                    key: const ValueKey('snow-skip'),
                    onTap: _finish,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xD9FFFFFF),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        s.obSkip,
                        style: AppText.meta.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _asleepFini(double h) => Stack(
    children: [
      Positioned(
        left: 0,
        right: 0,
        top: h * 0.685,
        height: h * 0.21,
        child: Center(
          child: AspectRatio(
            aspectRatio: 600 / 576,
            child: Stack(
              fit: StackFit.expand,
              children: [
                const SleepingFini(),
                // Snow on the cap, gone by the time Fini wakes.
                FractionallySizedBox(
                  alignment: const Alignment(-0.42, -0.62),
                  widthFactor: 0.56,
                  heightFactor: 0.26,
                  child: AnimatedBuilder(
                    animation: _wiped,
                    child: const CustomPaint(painter: _CapSnowPainter()),
                    builder: (context, child) => Transform.scale(
                      scale: 1 - _wiped.progress * 0.75,
                      alignment: const Alignment(0, 0.5),
                      child: child,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );

  Widget _awakeFini(double h) => Stack(
    children: [
      Positioned(
        left: 0,
        right: 0,
        top: h * 0.46,
        height: h * 0.37,
        child: Center(
          child: Fini(size: h * 0.37, cheer: true, pose: FiniPose.cheer),
        ),
      ),
    ],
  );
}

/// What the finger has wiped: the line to cut out of the ice, and how much of
/// the screen it covers, counted on a coarse grid.
class _Wiped extends ChangeNotifier {
  static const double brush = 78;
  static const double enough = 0.42;
  static const int _cols = 10;
  static const int _rows = 20;

  final Path path = Path();
  final Set<int> _cells = {};
  Offset? _last;

  double get share => _cells.length / (_cols * _rows);

  /// 0 to 1 on the way to [enough].
  double get progress => (share / enough).clamp(0, 1).toDouble();

  void add(Offset at, Size size, {required bool start}) {
    final from = start ? at : (_last ?? at);
    if (start || _last == null) {
      path
        ..moveTo(at.dx, at.dy)
        // A dot, so a single touch already leaves a mark.
        ..lineTo(at.dx + 0.1, at.dy);
    } else {
      if ((at - from).distanceSquared < 9) return;
      path.lineTo(at.dx, at.dy);
    }
    _last = at;
    // A fast finger jumps far between two reports; count what it crossed.
    final steps = math.max(1, ((at - from).distance / (brush / 3)).ceil());
    for (var i = 0; i <= steps; i++) {
      _mark(Offset.lerp(from, at, i / steps)!, size);
    }
    notifyListeners();
  }

  void _mark(Offset p, Size size) {
    final w = size.width / _cols;
    final h = size.height / _rows;
    const r = brush / 2;
    for (
      var y = ((p.dy - r) / h).floor().clamp(0, _rows - 1);
      y <= ((p.dy + r) / h).floor().clamp(0, _rows - 1);
      y++
    ) {
      for (
        var x = ((p.dx - r) / w).floor().clamp(0, _cols - 1);
        x <= ((p.dx + r) / w).floor().clamp(0, _cols - 1);
        x++
      ) {
        final centre = Offset((x + 0.5) * w, (y + 0.5) * h);
        if ((centre - p).distance <= r) _cells.add(y * _cols + x);
      }
    }
  }
}

class _IcePainter extends CustomPainter {
  _IcePainter(this.wiped, this.frost) : super(repaint: wiped);

  final _Wiped wiped;
  final ui.Image? frost;

  @override
  void paint(Canvas canvas, Size size) {
    final all = Offset.zero & size;
    canvas.saveLayer(all, Paint());
    // No blur: blurring the live screen each frame is what makes cheap
    // phones stutter. Nearly solid ice hides it just as well.
    canvas.drawRect(
      all,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xF5BEDED8), Color(0xFAE0F0EC), Color(0xF7C4E2DC)],
          stops: [0, 0.4, 1],
        ).createShader(all),
    );
    final image = frost;
    if (image != null) {
      canvas.drawImageRect(
        image,
        Offset.zero & Size(image.width.toDouble(), image.height.toDouble()),
        all,
        Paint()..filterQuality = FilterQuality.medium,
      );
    }
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    // Snow pushed aside, then the clean track through it.
    canvas
      ..drawPath(
        wiped.path,
        line
          ..color = Colors.white
          ..strokeWidth = _Wiped.brush + 10,
      )
      ..drawPath(
        wiped.path,
        line
          ..blendMode = BlendMode.clear
          ..strokeWidth = _Wiped.brush,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_IcePainter old) => old.frost != frost;
}

class _SnowfallPainter extends CustomPainter {
  _SnowfallPainter(this.clock) : super(repaint: clock);

  final Animation<double> clock;

  static final List<(double, double, double, int)> _flakes = () {
    final random = math.Random(3);
    return [
      for (var i = 0; i < 34; i++)
        (
          random.nextDouble(),
          random.nextDouble(),
          1.4 + random.nextDouble() * 2.4,
          1 + random.nextInt(2),
        ),
    ];
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xE6FFFFFF);
    for (final (x, y, r, speed) in _flakes) {
      final fall = (y + clock.value * speed) % 1;
      final sway = math.sin((clock.value + x) * 2 * math.pi * speed) * 8;
      canvas.drawCircle(
        Offset(x * size.width + sway, fall * size.height * 0.95),
        r,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_SnowfallPainter old) => false;
}

class _DriftPainter extends CustomPainter {
  const _DriftPainter({required this.front});

  final bool front;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 390, size.height / 844);
    if (!front) {
      canvas.drawPath(
        Path()
          ..moveTo(-10, 690)
          ..cubicTo(60, 640, 130, 632, 195, 640)
          ..cubicTo(260, 648, 340, 650, 400, 690)
          ..lineTo(400, 860)
          ..lineTo(-10, 860)
          ..close(),
        Paint()..color = const Color(0xFFEDF6F3),
      );
      return;
    }
    // Drawn past the bottom edge, since the drift slides down.
    canvas
      ..drawPath(
        Path()
          ..moveTo(-10, 726)
          ..cubicTo(50, 700, 95, 706, 140, 722)
          ..cubicTo(185, 738, 250, 736, 300, 714)
          ..cubicTo(330, 700, 370, 700, 400, 710)
          ..lineTo(400, 920)
          ..lineTo(-10, 920)
          ..close(),
        Paint()..color = Colors.white,
      )
      ..drawPath(
        Path()
          ..moveTo(-10, 782)
          ..cubicTo(80, 758, 190, 790, 400, 768)
          ..lineTo(400, 920)
          ..lineTo(-10, 920)
          ..close(),
        Paint()..color = const Color(0xFFE3F0EC),
      );
  }

  @override
  bool shouldRepaint(_DriftPainter old) => old.front != front;
}

class _CapSnowPainter extends CustomPainter {
  const _CapSnowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(size.width / 130, size.height / 62)
      ..translate(64, 34)
      ..drawPath(
        Path()
          ..moveTo(-58, 16)
          ..cubicTo(-64, -2, -44, -10, -34, -12)
          ..cubicTo(-28, -30, 4, -34, 14, -22)
          ..cubicTo(34, -28, 54, -12, 54, 2)
          ..cubicTo(66, 8, 58, 20, 48, 17)
          ..cubicTo(40, 26, 28, 14, 18, 20)
          ..cubicTo(6, 28, -8, 16, -20, 21)
          ..cubicTo(-32, 28, -50, 26, -58, 16)
          ..close(),
        Paint()..color = Colors.white,
      );
  }

  @override
  bool shouldRepaint(_CapSnowPainter old) => false;
}

class _Words extends StatelessWidget {
  const _Words({super.key, required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        title,
        textAlign: TextAlign.center,
        style: AppText.title1.copyWith(fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 8),
      Text(
        body,
        textAlign: TextAlign.center,
        style: AppText.bodyRegular.copyWith(
          color: AppColors.primaryDeep,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}

class _Bubble extends StatelessWidget {
  const _Bubble({super.key, required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.card),
    ),
    child: _Words(title: title, body: body),
  );
}
