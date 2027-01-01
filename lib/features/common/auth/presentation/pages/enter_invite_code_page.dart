import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/features/common/auth/presentation/cubit/child_claim_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/child_claim_state.dart';

/// The Join family artboard: the code the parent read out, nothing else. No
/// sign-up wall on the kid side.
class EnterInviteCodePage extends StatefulWidget {
  const EnterInviteCodePage({super.key});

  @override
  State<EnterInviteCodePage> createState() => _EnterInviteCodePageState();
}

class _EnterInviteCodePageState extends State<EnterInviteCodePage> {
  final _code = TextEditingController();

  /// The backend issues four-character codes without ambiguous characters.
  static const int _length = 4;

  @override
  void initState() {
    super.initState();
    _code.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  bool get _canSubmit => _code.text.trim().length == _length;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChildClaimCubit, ChildClaimState>(
      listener: (context, state) {
        if (state.status == ChildClaimStatus.success && state.child != null) {
          _onClaimed();
        }
      },
      builder: (context, state) {
        final s = S.of(context);
        final loading = state.status == ChildClaimStatus.loading;

        return Scaffold(
          backgroundColor: AppColors.bgParent,
          resizeToAvoidBottomInset: true,
          body: DsScreenEntrance(
            child: SafeArea(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.only(
                  bottom: 40 + MediaQuery.viewInsetsOf(context).bottom,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Expanded(child: DsBackButton()),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 14, 8),
                          child: Pressable(
                            key: const ValueKey('code-where'),
                            onTap: () => _showWhereIsCode(context),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              child: Text(
                                s.whereIsCode,
                                style: AppText.meta.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 8, 22, 0),
                      child: Text(s.childCodeTitle, style: AppText.title1),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 8, 22, 0),
                      child: Text(s.childCodeSub, style: AppText.subtitle),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 30, 22, 0),
                      child: DsCodeField(
                        controller: _code,
                        length: _length,
                        enabled: !loading,
                        // The last character sends it: no button to find.
                        onCompleted: (_) => _submit(loading),
                      ),
                    ),
                    if (loading)
                      const Padding(
                        padding: EdgeInsets.only(top: 22),
                        child: Center(
                          child: SizedBox(
                            width: 26,
                            height: 26,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    if (state.errorMessage != null && !loading) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
                        child: Text(
                          state.errorMessage!,
                          textAlign: TextAlign.center,
                          style: AppText.metaSm.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.dangerDeep,
                          ),
                        ),
                      ),
                      // After a failed try the full code can be sent again
                      // without retyping it (a dropped connection, say).
                      if (_canSubmit)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
                          child: DsPrimaryButton(
                            key: const ValueKey('code-retry'),
                            label: s.joinFamilyAction,
                            onTap: () => _submit(loading),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showWhereIsCode(BuildContext context) {
    final s = S.of(context);
    showDsSheet<void>(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // What the parent's phone shows, so the child knows what to
            // look for.
            Container(
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: AppColors.primaryDeep,
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              child: Column(
                children: [
                  Text(
                    s.pairingCodeCaption.toUpperCase(),
                    style: AppText.metaSm.copyWith(
                      color: AppColors.primaryPale,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'K7PW',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 6,
                      color: AppColors.textOnPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(s.whereIsCode, style: AppText.title2),
            const SizedBox(height: 8),
            Text(s.whereIsCodeBody, style: AppText.subtitle),
            const SizedBox(height: 22),
            DsPrimaryButton(
              key: const ValueKey('code-where-ok'),
              label: s.gotIt,
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit(bool loading) async {
    if (loading || !_canSubmit) return;
    FocusScope.of(context).unfocus();
    await context.read<ChildClaimCubit>().claimChild(
      _code.text.trim().toUpperCase(),
    );
  }

  Future<void> _onClaimed() async {
    final authCubit = context.read<AuthSessionCubit>();
    final router = context.router;

    await authCubit.retryFetchProfile();
    if (!mounted) return;

    final auth = authCubit.state;
    if (auth.status == AuthSessionStatus.unauthenticated &&
        auth.isUnauthorized) {
      return;
    }

    // The backend can lag on `account_type`, but the claim itself succeeded,
    // so let the child through either way.
    router.replace(const NamedRoute('childHome'));
  }
}
