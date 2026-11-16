import 'package:flutter/material.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/constants/app_constants.dart';
import 'package:safini/features/share_win/win.dart';

/// The three looks a card can take. Which one a win gets follows from its
/// key, so the preview and the shared picture always match, and two wins in
/// a row rarely look the same.
enum WinCardLayout {
  /// Words on the left, Fini in the bottom-right corner.
  side,

  /// The number and Fini side by side, the words under both.
  row,

  /// Fini in a circle on top, everything centred.
  centre;

  static WinCardLayout of(Win win) {
    // String.hashCode is not stable across runs; this is.
    var h = 0;
    for (final unit in win.key.codeUnits) {
      h = (h * 31 + unit) & 0x7fffffff;
    }
    return values[h % values.length];
  }
}

/// Side of the square card in logical pixels. Captured at 3x for 1080 px.
const winCardSide = 360.0;

/// What a card says, resolved from a [Win] in the current language.
class WinCardText {
  const WinCardText({
    required this.number,
    required this.unit,
    required this.note,
  });

  final String number;
  final String unit;
  final String note;

  factory WinCardText.of(S s, Win win) => switch (win.kind) {
    WinKind.streak => WinCardText(
      number: '${win.count}',
      unit: s.winStreakUnit(win.count),
      note: s.winStreakNote,
    ),
    WinKind.firstTask => WinCardText(
      number: '1',
      unit: s.winFirstUnit,
      note: s.winFirstNote,
    ),
    WinKind.week => WinCardText(
      number: '${win.count}',
      unit: s.winWeekUnit(win.count),
      note: s.winWeekNote(win.coins),
    ),
  };
}

/// The square picture a parent shares: pine, a big number, Fini cheering, and
/// the Safini name with where to get it. [showName] hides the child's name.
class WinCard extends StatelessWidget {
  const WinCard({
    super.key,
    required this.win,
    this.showName = true,
    this.layout,
  });

  final Win win;
  final bool showName;

  /// Null picks the layout from the win.
  final WinCardLayout? layout;

  @override
  Widget build(BuildContext context) {
    final text = WinCardText.of(S.of(context), win);
    final name = showName && win.childName.trim().isNotEmpty
        ? win.childName.trim()
        : null;
    final body = switch (layout ?? WinCardLayout.of(win)) {
      WinCardLayout.side => _Side(text: text, name: name),
      WinCardLayout.row => _Row(text: text, name: name),
      WinCardLayout.centre => _Centre(text: text, name: name),
    };
    // A fixed size and text scale: the picture must not change with the
    // phone's font settings.
    return MediaQuery.withNoTextScaling(
      child: SizedBox.square(
        dimension: winCardSide,
        child: ColoredBox(
          color: AppColors.primary,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 26, 28, 22),
            child: body,
          ),
        ),
      ),
    );
  }
}

const _fini = 'assets/mascot/fini-cheer.png';

TextStyle _style(double size, FontWeight weight, Color color, {double? h}) =>
    TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: h,
      letterSpacing: 0,
      decoration: TextDecoration.none,
    );

/// The number, shrunk to fit when it runs long (a 250-day streak).
class _Number extends StatelessWidget {
  const _Number(this.value, {required this.size, this.width});

  final String value;
  final double size;
  final double? width;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        value,
        maxLines: 1,
        style: _style(size, FontWeight.w900, Colors.white, h: 1.0),
      ),
    ),
  );
}

class _NamePill extends StatelessWidget {
  const _NamePill(this.name);

  final String name;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(maxWidth: 220),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
    decoration: BoxDecoration(
      color: AppColors.coin,
      borderRadius: BorderRadius.circular(99),
    ),
    child: Text(
      name.toUpperCase(),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: _style(14, FontWeight.w800, AppColors.coinInk),
    ),
  );
}

class _Unit extends StatelessWidget {
  const _Unit(this.text, {this.size = 28});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
    text,
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    style: _style(size, FontWeight.w800, Colors.white, h: 1.05),
  );
}

class _Note extends StatelessWidget {
  const _Note(this.text, {this.align});

  final String text;
  final TextAlign? align;

  @override
  Widget build(BuildContext context) => Text(
    text,
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    textAlign: align,
    style: _style(15, FontWeight.w500, AppColors.primaryPale, h: 1.25),
  );
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) => Row(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(9),
        child: Image.asset('assets/logo/app_icon.png', width: 34, height: 34),
      ),
      const SizedBox(width: 10),
      Text('Safini', style: _style(20, FontWeight.w800, Colors.white)),
      const SizedBox(width: 12),
      Expanded(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerEnd,
          child: Text(
            AppConstants.shareUrl.replaceFirst(RegExp('^https?://'), ''),
            maxLines: 1,
            style: _style(15, FontWeight.w600, AppColors.primaryPale),
          ),
        ),
      ),
    ],
  );
}

/// Everything above the footer. Long words in some languages shrink the
/// whole block a little instead of running off the card.
class _Body extends StatelessWidget {
  const _Body({required this.children, this.centred = false});

  final List<Widget> children;
  final bool centred;

  @override
  Widget build(BuildContext context) => Expanded(
    child: FittedBox(
      fit: BoxFit.scaleDown,
      alignment: centred ? Alignment.topCenter : AlignmentDirectional.topStart,
      child: SizedBox(
        width: winCardSide - 56,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: centred
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: children,
        ),
      ),
    ),
  );
}

class _Side extends StatelessWidget {
  const _Side({required this.text, required this.name});

  final WinCardText text;
  final String? name;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      PositionedDirectional(
        end: 0,
        bottom: 56,
        child: Image.asset(_fini, height: 150),
      ),
      Column(
        children: [
          _Body(
            children: [
              if (name != null)
                _NamePill(name!)
              else
                const SizedBox(height: 28),
              const SizedBox(height: 12),
              _Number(text.number, size: 120, width: 180),
              SizedBox(width: 180, child: _Unit(text.unit, size: 26)),
              const SizedBox(height: 8),
              SizedBox(width: 180, child: _Note(text.note)),
            ],
          ),
          const SizedBox(height: 14),
          const _Footer(),
        ],
      ),
    ],
  );
}

class _Row extends StatelessWidget {
  const _Row({required this.text, required this.name});

  final WinCardText text;
  final String? name;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      _Body(
        children: [
          if (name != null) _NamePill(name!) else const SizedBox(height: 28),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: _Number(text.number, size: 124)),
              Image.asset(_fini, height: 136),
            ],
          ),
          _Unit(text.unit, size: 30),
          const SizedBox(height: 6),
          _Note(text.note),
        ],
      ),
      const SizedBox(height: 14),
      const _Footer(),
    ],
  );
}

class _Centre extends StatelessWidget {
  const _Centre({required this.text, required this.name});

  final WinCardText text;
  final String? name;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      _Body(
        centred: true,
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryDeep,
            ),
            alignment: Alignment.center,
            child: Image.asset(_fini, height: 118),
          ),
          const SizedBox(height: 10),
          if (name != null) _NamePill(name!),
          const SizedBox(height: 6),
          Text.rich(
            TextSpan(
              text: '${text.number} ',
              children: [TextSpan(text: text.unit)],
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: _style(30, FontWeight.w900, Colors.white, h: 1.05),
          ),
          const SizedBox(height: 4),
          _Note(text.note, align: TextAlign.center),
        ],
      ),
      const SizedBox(height: 14),
      const _Footer(),
    ],
  );
}
