import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/interview/interview_offer.dart';
import 'package:safini/features/onboarding/fini.dart';

/// Opens the form. Without [offer] (from a push or the bell) it asks the
/// server first, so a parent who already sent a number sees the thanks.
Future<void> openInterviewOffer(
  BuildContext context, {
  InterviewOffer? offer,
  InterviewOfferService? service,
}) async {
  final api = service ?? InterviewOfferService(getIt<Dio>());
  InterviewOffer? shown = offer;
  if (shown == null) {
    try {
      shown = await api.fetch();
    } catch (_) {
      shown = const InterviewOffer();
    }
  }
  if (!context.mounted) return;
  await Navigator.of(context).push(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => InterviewOfferScreen(offer: shown!, service: api),
    ),
  );
}

/// "Hi Dilnoza! Leave your WhatsApp for a 5-minute call, get a month of Pro."
class InterviewOfferScreen extends StatefulWidget {
  const InterviewOfferScreen({
    super.key,
    required this.offer,
    required this.service,
  });

  final InterviewOffer offer;
  final InterviewOfferService service;

  @override
  State<InterviewOfferScreen> createState() => _InterviewOfferScreenState();
}

class _InterviewOfferScreenState extends State<InterviewOfferScreen> {
  final _number = TextEditingController(text: '+');
  late bool _sent = widget.offer.submitted;
  bool _busy = false;
  InterviewSendError? _error;

  @override
  void dispose() {
    _number.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _error = null;
    });
    final error = await widget.service.submit(_number.text);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
      _sent = error == null;
    });
  }

  void _close() {
    // Closing without a number ends the offer; the server keeps a sent one.
    if (!_sent) widget.service.dismiss();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final name = widget.offer.name;
    return Scaffold(
      backgroundColor: AppColors.bgParent,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Pressable(
                key: const ValueKey('interview-close'),
                onTap: _close,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Semantics(
                    label: s.close,
                    button: true,
                    child: AppIcons.close(size: 16),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.gutter,
                  0,
                  AppSpacing.gutter,
                  24,
                ),
                children: [
                  Center(
                    child: Fini(
                      size: 132,
                      pose: _sent ? FiniPose.cheer : FiniPose.gift,
                      cheer: _sent,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    _sent
                        ? s.interviewThanksTitle
                        : name == null
                        ? s.interviewHiNoName
                        : s.interviewHi(name),
                    textAlign: TextAlign.center,
                    style: AppText.title2,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _sent
                        ? s.interviewThanksBody
                        : widget.offer.hasPro
                        ? s.interviewBodyPro
                        : s.interviewBodyFree,
                    textAlign: TextAlign.center,
                    style: AppText.bodyRegular.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  if (!_sent) ...[
                    const SizedBox(height: 24),
                    DsCard(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: DsFieldRow(
                        label: 'WhatsApp',
                        labelWidth: 86,
                        child: TextField(
                          key: const ValueKey('interview-number'),
                          controller: _number,
                          keyboardType: TextInputType.phone,
                          autofillHints: const [AutofillHints.telephoneNumber],
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9+()\- ]'),
                            ),
                          ],
                          cursorColor: AppColors.primary,
                          style: AppText.rowTitleLg,
                          decoration: DsFieldRow.decoration('+996 555 123 456'),
                          onSubmitted: (_) => _send(),
                        ),
                      ),
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        _error == InterviewSendError.badNumber
                            ? s.interviewBadNumber
                            : s.networkError,
                        textAlign: TextAlign.center,
                        style: AppText.meta.copyWith(color: AppColors.danger),
                      ),
                    ],
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                0,
                AppSpacing.gutter,
                12,
              ),
              child: _sent
                  ? DsPrimaryButton(
                      key: const ValueKey('interview-done'),
                      label: s.close,
                      onTap: () => Navigator.of(context).pop(),
                    )
                  : Column(
                      children: [
                        DsPrimaryButton(
                          key: const ValueKey('interview-send'),
                          label: s.interviewSend,
                          busy: _busy,
                          onTap: _send,
                        ),
                        const SizedBox(height: 10),
                        DsPrimaryButton.secondary(
                          key: const ValueKey('interview-not-now'),
                          label: s.interviewNotNow,
                          onTap: _close,
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
