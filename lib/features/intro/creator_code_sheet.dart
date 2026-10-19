import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:safini/core/analytics/creator_attribution.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';

/// "Have a code from a blogger?" on the welcome (SAF-143). The code is
/// checked, kept on the phone, and sent with the parent's account after
/// sign-in. On Android a creator's Play link usually fills it already.
Future<void> showCreatorCodeSheet(
  BuildContext context, {
  Future<bool?> Function(String code)? check,
}) => showDsSheet<void>(
  context: context,
  builder: (sheetContext) => _CreatorCodeSheet(check: check ?? _checkWithApi),
);

/// True or false from the API; null when it could not answer (offline).
Future<bool?> _checkWithApi(String code) async {
  if (!getIt.isRegistered<Dio>()) return null;
  try {
    final response = await getIt<Dio>().get<Map<String, dynamic>>(
      '/v1/creator-codes/$code',
    );
    return response.data?['valid'] == true;
  } catch (_) {
    return null;
  }
}

class _CreatorCodeSheet extends StatefulWidget {
  const _CreatorCodeSheet({required this.check});

  final Future<bool?> Function(String code) check;

  @override
  State<_CreatorCodeSheet> createState() => _CreatorCodeSheetState();
}

class _CreatorCodeSheetState extends State<_CreatorCodeSheet> {
  final _code = TextEditingController();
  bool _busy = false;
  bool _unknown = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final code = CreatorAttribution.normalize(_code.text);
    if (code == null) {
      setState(() => _unknown = true);
      return;
    }
    setState(() => _busy = true);
    final valid = await widget.check(code);
    if (!mounted) return;
    if (valid == false) {
      setState(() {
        _busy = false;
        _unknown = true;
      });
      return;
    }
    // Offline: keep it anyway, the server checks again after sign-in.
    if (getIt.isRegistered<CreatorAttribution>()) {
      await getIt<CreatorAttribution>().saveTyped(code);
    }
    FunnelAnalytics.shared?.creatorCode = code;
    if (!mounted) return;
    final s = S.of(context);
    Navigator.of(context).pop();
    AppSnackBar.success(context, s.creatorCodeSaved);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(s.creatorCodeTitle, style: AppText.title3),
        const SizedBox(height: 8),
        Text(s.creatorCodeBody, style: AppText.lede),
        const SizedBox(height: 16),
        TextField(
          key: const ValueKey('creatorCode.field'),
          controller: _code,
          autofocus: true,
          decoration: DsFieldRow.decoration(s.creatorCodeHint),
          style: AppText.rowTitleLg,
          textCapitalization: TextCapitalization.characters,
          autocorrect: false,
          enableSuggestions: false,
          textInputAction: TextInputAction.done,
          onChanged: (_) {
            if (_unknown) setState(() => _unknown = false);
          },
          onSubmitted: _busy ? null : (_) => _save(),
        ),
        if (_unknown) ...[
          const SizedBox(height: 8),
          Text(
            s.creatorCodeUnknown,
            style: AppText.footnote.copyWith(color: AppColors.danger),
          ),
        ],
        const SizedBox(height: 20),
        DsPrimaryButton(
          key: const ValueKey('creatorCode.save'),
          label: s.creatorCodeSave,
          onTap: _busy ? null : _save,
        ),
      ],
    );
  }
}
