import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds_button.dart';
import 'package:safini/core/utils/widgets/ds/ds_sheet.dart';

const _minuteStep = 10;

/// The iOS wheel in a sheet: 24 hours, minutes in steps of ten. Null when
/// the sheet is swiped away.
Future<TimeOfDay?> showDsTimeWheel({
  required BuildContext context,
  required TimeOfDay initial,
}) {
  return showDsSheet<TimeOfDay>(
    context: context,
    builder: (context) => DsTimeWheel(initial: initial),
  );
}

class DsTimeWheel extends StatefulWidget {
  const DsTimeWheel({super.key, required this.initial});

  final TimeOfDay initial;

  @override
  State<DsTimeWheel> createState() => _DsTimeWheelState();
}

class _DsTimeWheelState extends State<DsTimeWheel> {
  late int _hour = widget.initial.hour;
  late int _minute = (widget.initial.minute / _minuteStep).round().clamp(
    0,
    60 ~/ _minuteStep - 1,
  );

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 216,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: _itemExtent,
                decoration: BoxDecoration(
                  color: AppColors.fillAlt,
                  borderRadius: BorderRadius.circular(AppRadius.control),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: _Wheel(
                      key: const ValueKey('timeWheel.hour'),
                      count: 24,
                      initial: _hour,
                      alignment: Alignment.centerRight,
                      label: (index) => '$index'.padLeft(2, '0'),
                      onChanged: (index) => _hour = index,
                    ),
                  ),
                  Text(':', style: _digits),
                  Expanded(
                    child: _Wheel(
                      key: const ValueKey('timeWheel.minute'),
                      count: 60 ~/ _minuteStep,
                      initial: _minute,
                      alignment: Alignment.centerLeft,
                      label: (index) =>
                          '${index * _minuteStep}'.padLeft(2, '0'),
                      onChanged: (index) => _minute = index,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        DsPrimaryButton(
          key: const ValueKey('timeWheel.done'),
          label: s.save,
          onTap: () => Navigator.of(
            context,
          ).pop(TimeOfDay(hour: _hour, minute: _minute * _minuteStep)),
        ),
      ],
    );
  }
}

const double _itemExtent = 44;

final TextStyle _digits = AppText.title2.copyWith(
  fontFeatures: AppText.tabular,
  fontWeight: FontWeight.w600,
);

class _Wheel extends StatefulWidget {
  const _Wheel({
    super.key,
    required this.count,
    required this.initial,
    required this.alignment,
    required this.label,
    required this.onChanged,
  });

  final int count;
  final int initial;
  final Alignment alignment;
  final String Function(int index) label;
  final ValueChanged<int> onChanged;

  @override
  State<_Wheel> createState() => _WheelState();
}

class _WheelState extends State<_Wheel> {
  late final _controller = FixedExtentScrollController(
    initialItem: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPicker(
      scrollController: _controller,
      itemExtent: _itemExtent,
      diameterRatio: 1.3,
      squeeze: 1.1,
      looping: true,
      selectionOverlay: const SizedBox.shrink(),
      onSelectedItemChanged: (index) => widget.onChanged(index % widget.count),
      children: [
        for (var index = 0; index < widget.count; index++)
          Align(
            alignment: widget.alignment,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Text(widget.label(index), style: _digits),
            ),
          ),
      ],
    );
  }
}
