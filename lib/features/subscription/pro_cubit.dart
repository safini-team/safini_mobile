import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/analytics/meta_app_events.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/features/subscription/family_plan.dart';
import 'package:safini/features/subscription/paywall_config.dart';
import 'package:safini/features/subscription/pro_store.dart';
import 'package:safini/features/subscription/web_offers.dart';

/// True where the app sells Pro itself (iPhone). There the App Store's free
/// trial is the one trial, so Fini's no-card trial is not offered (SAF-301).
bool sellsInApp() =>
    getIt.isRegistered<ProCubit>() && getIt<ProCubit>().canSell;

/// One-shot messages for the paywall; [ProState.noticeSeq] makes a repeat
/// of the same one show again.
enum ProNotice {
  none,
  welcome,
  restored,
  nothingToRestore,
  pending,
  failed,
  activating,
  promoApplied,
  discountApplied,
  giftApplied,
}

/// How taking the paywall gift went. [alreadyTried] is the API's 409: the
/// family had Pro before, so the paywall just closes.
enum GiftResult { taken, alreadyTried, failed }

/// Why a promo code did not work, from the API's 404, 409 or 429.
enum PromoError { invalid, usedUp, alreadyUsed, alreadyPro, tooMany, failed }

class ProState {
  const ProState({
    this.plan,
    this.offers = const [],
    this.placement,
    this.config = PaywallConfig.defaults,
    this.offering,
    this.loadingOffers = false,
    this.offersFailed = false,
    this.busy = false,
    this.awaitingConfirmation = false,
    this.notice = ProNotice.none,
    this.noticeSeq = 0,
  });

  /// Null until the server answered.
  final FamilyPlan? plan;
  final List<ProOffer> offers;

  /// The placement [offers] and [config] were loaded for; null before.
  final ProPlacement? placement;
  final PaywallConfig config;

  /// The store's offering behind [offers], for a RevenueCat-built paywall.
  final Object? offering;
  final bool loadingOffers;
  final bool offersFailed;

  /// A purchase or restore is in flight.
  final bool busy;
  final bool awaitingConfirmation;
  final ProNotice notice;
  final int noticeSeq;

  bool get isPro => plan?.isPro ?? false;

  ProOffer? offer(ProPeriod period) {
    for (final offer in offers) {
      if (offer.period == period) return offer;
    }
    return null;
  }

  /// How much the year saves against twelve months, in whole percent.
  int? get yearlySavingPercent {
    final month = offer(ProPeriod.month);
    final year = offer(ProPeriod.year);
    if (month == null || year == null || month.rawPrice <= 0) return null;
    final saving = 1 - year.rawPrice / (month.rawPrice * 12);
    return saving > 0 ? (saving * 100).round() : null;
  }

  ProState copyWith({
    FamilyPlan? plan,
    ProOffering? offering,
    ProPlacement? placement,
    bool? loadingOffers,
    bool? offersFailed,
    bool? busy,
    bool? awaitingConfirmation,
  }) => ProState(
    plan: plan ?? this.plan,
    offers: offering?.offers ?? offers,
    placement: placement ?? this.placement,
    config: offering?.config ?? config,
    offering: offering != null ? offering.handle : this.offering,
    loadingOffers: loadingOffers ?? this.loadingOffers,
    offersFailed: offersFailed ?? this.offersFailed,
    busy: busy ?? this.busy,
    awaitingConfirmation: awaitingConfirmation ?? this.awaitingConfirmation,
    notice: notice,
    noticeSeq: noticeSeq,
  );

  ProState withNotice(ProNotice notice, {FamilyPlan? plan}) => ProState(
    plan: plan ?? this.plan,
    offers: offers,
    placement: placement,
    config: config,
    offering: offering,
    loadingOffers: loadingOffers,
    offersFailed: offersFailed,
    awaitingConfirmation: awaitingConfirmation && !(plan?.isPro ?? isPro),
    notice: notice,
    noticeSeq: noticeSeq + 1,
  );
}

/// Safini Pro for the signed-in parent's family (SAF-213).
///
/// The store says what Apple charged; the server decides whether the family
/// is Pro. Apple tells the server about every purchase, renewal and refund
/// (through RevenueCat, SAF-295), so after a purchase the cubit only waits
/// for the server to see it. A purchase belongs to the parent who makes it
/// and makes whichever family they are in Pro.
class ProCubit extends Cubit<ProState> {
  ProCubit({
    required PlanApi api,
    required this.currentUserId,
    ProStore? store,
    this.preparationTimeout = const Duration(seconds: 30),
    this.discountWaits = const [Duration(seconds: 2), Duration(seconds: 3)],
    this.confirmWaits = const [
      Duration.zero,
      Duration(seconds: 1),
      Duration(seconds: 2),
      Duration(seconds: 3),
      Duration(seconds: 5),
      Duration(seconds: 8),
      Duration(seconds: 13),
    ],
  }) : _api = api,
       _store = store,
       super(const ProState()) {
    _accountId = currentUserId();
  }

  final PlanApi _api;

  /// Null where the app sells nothing (Android).
  final ProStore? _store;

  /// The signed-in parent, read at every purchase: the cubit outlives a
  /// sign-out, so it never keeps one.
  final String? Function() currentUserId;

  /// Pauses before each check that the server has seen a purchase.
  final List<Duration> confirmWaits;

  /// Pauses before asking RevenueCat again for a code's offering. Its
  /// targeting sees a new campaign 1-2 s after it is filed (measured
  /// 2026-10-23), and the first answer comes back sooner than that.
  final List<Duration> discountWaits;

  /// Store identity and catalog calls must release the paywall for retry.
  /// The native purchase/restore sheet can wait for the parent's response.
  final Duration preparationTimeout;

  String? _accountId;
  int _session = 0;
  int _offerRequest = 0;
  int _planRequest = 0;
  Timer? _confirmationTimer;

  /// Invalidate work still running for the previous parent, including a
  /// purchase sheet or a plan request that finishes after sign-out.
  void reset() {
    _confirmationTimer?.cancel();
    _session++;
    _offerRequest++;
    _planRequest++;
    _accountId = currentUserId();
    _discountCode = null;
    _shownOffering = null;
    if (!isClosed) emit(const ProState());
  }

  int _sessionNow() {
    if (_accountId != currentUserId()) reset();
    return _session;
  }

  bool _isCurrent(int session) =>
      !isClosed && session == _session && _accountId == currentUserId();

  int get sessionVersion => _session;

  bool isCurrentSession(int session) => _isCurrent(session);

  bool get canSell => _store != null;

  /// Called once at launch: starts the store before anyone signs in, so
  /// RevenueCat can put this phone in an experiment from the first screen.
  Future<void> boot() async {
    try {
      final store = _store;
      if (store == null) return;
      final userId = currentUserId();
      if (userId == null) {
        await store.start().timeout(preparationTimeout);
      } else {
        await store.useAccount(userId).timeout(preparationTimeout);
      }
    } catch (_) {
      // Paywalls retry when they open.
    }
  }

  /// Called when a parent's home opens.
  Future<void> start() => refresh();

  Future<void> refresh() async {
    final session = _sessionNow();
    final request = ++_planRequest;
    if (currentUserId() == null) return;
    try {
      final plan = await _api.current();
      if (_isCurrent(session) && request == _planRequest) {
        if (plan.isPro) _confirmationTimer?.cancel();
        emit(
          state.copyWith(
            plan: plan,
            awaitingConfirmation: state.awaitingConfirmation && !plan.isPro,
          ),
        );
      }
    } catch (_) {
      // The plan stays as it was; the next open tries again.
    }
  }

  /// The plans and paywall config for [placement]. Before sign-in they load
  /// on the anonymous id, so onboarding reads its config; buying still needs
  /// a signed-in parent.
  Future<void> loadOffers({
    ProPlacement placement = ProPlacement.settings,
  }) async {
    final session = _sessionNow();
    final store = _store;
    if (store == null) return;
    final request = ++_offerRequest;
    emit(
      state.copyWith(
        placement: placement,
        offering: ProOffering(
          config: state.placement == placement
              ? state.config
              : PaywallConfig.defaults,
        ),
        loadingOffers: true,
        offersFailed: false,
      ),
    );
    try {
      final userId = currentUserId();
      if (userId == null) {
        await store.start().timeout(preparationTimeout);
      } else {
        await store.useAccount(userId).timeout(preparationTimeout);
      }
      if (!_isCurrent(session) || request != _offerRequest) return;
      final offering = await store
          .offering(placement)
          .timeout(preparationTimeout);
      if (!_isCurrent(session) || request != _offerRequest) return;
      emit(
        state.copyWith(
          offering: offering,
          loadingOffers: false,
          offersFailed: offering.offers.isEmpty,
        ),
      );
    } catch (_) {
      if (_isCurrent(session) && request == _offerRequest) {
        emit(state.copyWith(loadingOffers: false, offersFailed: true));
      }
    }
  }

  Future<void> buy(ProPeriod period) async {
    final session = _sessionNow();
    final store = _store;
    final offer = state.offer(period);
    if (store == null ||
        offer == null ||
        state.busy ||
        state.isPro ||
        state.awaitingConfirmation ||
        state.loadingOffers ||
        state.offersFailed) {
      return;
    }
    emit(state.copyWith(busy: true));
    try {
      // A family may have become Pro on another parent's device while this
      // paywall was open. Check before asking Apple to charge again.
      final plan = await _api.current();
      if (!_isCurrent(session)) return;
      if (plan.isPro) {
        emit(state.copyWith(plan: plan, busy: false));
        return;
      }
      await _useAccount(store);
      if (!_isCurrent(session)) return;
      switch (await store.buy(offer)) {
        case PurchaseOutcome.purchased:
          if (_isCurrent(session)) await _confirm(ProNotice.welcome, session);
        case PurchaseOutcome.pending:
          if (_isCurrent(session)) emit(state.withNotice(ProNotice.pending));
        case PurchaseOutcome.canceled:
          if (_isCurrent(session)) emit(state.copyWith(busy: false));
      }
    } catch (_) {
      if (_isCurrent(session)) emit(state.withNotice(ProNotice.failed));
    }
  }

  Future<void> restore() async {
    final session = _sessionNow();
    final store = _store;
    if (store == null || state.busy) return;
    trackMetaEvent(MetaEvent.restoreStarted);
    emit(state.copyWith(busy: true));
    try {
      await _useAccount(store);
      if (!_isCurrent(session)) return;
      if (await store.restore()) {
        if (_isCurrent(session)) trackMetaEvent(MetaEvent.restoreCompleted);
        if (_isCurrent(session)) await _confirm(ProNotice.restored, session);
      } else if (_isCurrent(session)) {
        trackMetaEvent(MetaEvent.restoreEmpty);
        emit(state.withNotice(ProNotice.nothingToRestore));
      }
    } catch (_) {
      if (_isCurrent(session)) trackMetaEvent(MetaEvent.restoreFailed);
      if (_isCurrent(session)) emit(state.withNotice(ProNotice.failed));
    }
  }

  /// Opens Apple's subscription sheet in the app. False when there is no
  /// store or it could not open; the caller then falls back to the App
  /// Store link.
  Future<bool> manage() async {
    final session = _sessionNow();
    final store = _store;
    if (store == null) return false;
    try {
      await _useAccount(store);
      if (!_isCurrent(session)) return false;
      await store.manage();
      return true;
    } catch (_) {
      return false;
    } finally {
      // Back from the sheet: a cancel or resubscribe reaches the server
      // through Apple's notification within seconds.
      if (_isCurrent(session)) unawaited(_refreshSoon(session));
    }
  }

  Future<void> _refreshSoon(int session) async {
    for (final wait in const [Duration(seconds: 2), Duration(seconds: 6)]) {
      await Future<void>.delayed(wait);
      if (!_isCurrent(session)) return;
      await refresh();
    }
  }

  /// Android's onboarding paywall: the plans as safini.fun prices them for
  /// [lang], so it reads like the iPhone one. Buying opens the website.
  void showWebOffers(String lang) {
    if (canSell) return;
    emit(
      state.copyWith(
        placement: ProPlacement.onboarding,
        offering: ProOffering(offers: webOffers(lang)),
        loadingOffers: false,
        offersFailed: false,
      ),
    );
  }

  /// Android buys and manages Pro on safini.fun (SAF-216). With [period]
  /// the page opens checkout for that plan right after sign-in. Null when
  /// the link could not be made.
  Future<String?> webLink({
    required bool manage,
    required String lang,
    ProPeriod? period,
  }) async {
    final session = _sessionNow();
    if (state.busy) return null;
    emit(state.copyWith(busy: true));
    try {
      final url = await _api.webLink(manage: manage, lang: lang);
      if (!_isCurrent(session)) return null;
      if (period == null) return url;
      final uri = Uri.parse(url);
      return uri
          .replace(
            queryParameters: {...uri.queryParameters, 'plan': webPlan(period)},
          )
          .toString();
    } catch (_) {
      return null;
    } finally {
      if (_isCurrent(session)) emit(state.copyWith(busy: false));
    }
  }

  /// Works on every platform: the code gives the family Pro on the server,
  /// so nothing goes through a store. On iPhone a code the server does not
  /// know may still be a RevenueCat discount code. Null means it worked.
  Future<PromoError?> redeemPromo(String code) async {
    final session = _sessionNow();
    if (state.busy) return PromoError.failed;
    final trimmed = code.trim();
    if (trimmed.isEmpty) return PromoError.invalid;
    emit(state.copyWith(busy: true));
    PromoError error;
    try {
      final plan = await _api.redeemPromo(trimmed);
      if (!_isCurrent(session)) return PromoError.failed;
      emit(state.withNotice(ProNotice.promoApplied, plan: plan));
      return null;
    } on DioException catch (failure) {
      error = _promoError(failure);
    } catch (_) {
      error = PromoError.failed;
    }
    if (error == PromoError.invalid && _isCurrent(session)) {
      return _discount(trimmed.toUpperCase(), session);
    }
    if (_isCurrent(session)) emit(state.copyWith(busy: false));
    return error;
  }

  /// [days] of free Pro from the onboarding paywall's gift. The server
  /// decides whether this family may have it.
  Future<GiftResult> takeGift(int days) async {
    final session = _sessionNow();
    if (state.busy) return GiftResult.failed;
    emit(state.copyWith(busy: true));
    try {
      final plan = await _api.takeGift(days);
      if (!_isCurrent(session)) return GiftResult.failed;
      emit(state.withNotice(ProNotice.giftApplied, plan: plan));
      return GiftResult.taken;
    } on DioException catch (failure) {
      if (_isCurrent(session)) emit(state.copyWith(busy: false));
      return failure.response?.statusCode == 409
          ? GiftResult.alreadyTried
          : GiftResult.failed;
    } catch (_) {
      if (_isCurrent(session)) emit(state.copyWith(busy: false));
      return GiftResult.failed;
    }
  }

  /// The last code RevenueCat served a discount for in this session, put
  /// back when a later code turns out unknown. Before one, the discount the
  /// paywall already shows (from an earlier session) counts.
  String? _discountCode;

  /// Files [code] as the parent's `promo_code` and reloads the plans. A
  /// targeting rule on it in RevenueCat decides which codes exist and what
  /// they give, so new codes need no app release (only App Store products
  /// for each discount).
  Future<PromoError?> _discount(String code, int session) async {
    final store = _store;
    final placement = state.placement ?? ProPlacement.settings;
    final earlier = _discountCode ?? state.config.promo;
    if (store == null) {
      emit(state.copyWith(busy: false));
      return PromoError.invalid;
    }
    try {
      await _useAccount(store);
      await store.useCode(code).timeout(preparationTimeout);
      if (!_isCurrent(session)) return PromoError.failed;
      bool served(ProOffering offering) =>
          offering.config.promo != null && offering.offers.isNotEmpty;
      var offering = await store
          .offering(placement)
          .timeout(preparationTimeout);
      for (final wait in discountWaits) {
        if (!_isCurrent(session)) return PromoError.failed;
        if (served(offering)) break;
        await Future<void>.delayed(wait);
        await store.refreshOfferings().timeout(preparationTimeout);
        offering = await store.offering(placement).timeout(preparationTimeout);
      }
      if (!_isCurrent(session)) return PromoError.failed;
      if (served(offering)) {
        _discountCode = code;
        _offerRequest++;
        unawaited(store.attributeCode(code).catchError((Object _) {}));
        emit(
          state
              .copyWith(
                offering: offering,
                loadingOffers: false,
                offersFailed: false,
              )
              .withNotice(ProNotice.discountApplied),
        );
        return null;
      }
      // Unknown here too: no code stays filed under a typo, and an earlier
      // code's discount comes back.
      await store.useCode(earlier ?? '').timeout(preparationTimeout);
      if (_isCurrent(session)) emit(state.copyWith(busy: false));
      return PromoError.invalid;
    } catch (_) {
      if (_isCurrent(session)) emit(state.copyWith(busy: false));
      return PromoError.failed;
    }
  }

  /// Apple's offer code sheet. A redeemed code is a purchase like any
  /// other: Apple tells the server, and the plan is read again after.
  Future<void> redeemOfferCode() async {
    final session = _sessionNow();
    final store = _store;
    if (store == null || state.busy) return;
    try {
      await _useAccount(store);
      if (!_isCurrent(session)) return;
      await store.redeemOfferCode();
    } catch (_) {
      if (_isCurrent(session)) emit(state.withNotice(ProNotice.failed));
    } finally {
      if (_isCurrent(session)) unawaited(_refreshSoon(session));
    }
  }

  Object? _shownOffering;

  void paywallOpened() {
    _shownOffering = null;
    MetaAppEvents.shared?.clearPaywallContext();
  }

  /// Our own paywall shows the loaded plans: RevenueCat counts one view per
  /// loaded offering, so reopening the paywall or a code's discount is a
  /// new view and a rebuild is not.
  void paywallShown() {
    final store = _store;
    final handle = state.offering;
    if (store == null || handle == null || identical(handle, _shownOffering)) {
      return;
    }
    _shownOffering = handle;
    unawaited(
      store
          .paywallShown(
            ProOffering(
              offers: state.offers,
              config: state.config,
              placement: state.placement?.id,
              handle: handle,
            ),
          )
          .catchError((Object _) {}),
    );
  }

  static PromoError _promoError(DioException error) {
    final response = error.response;
    final data = response?.data;
    final detail = data is Map ? '${data['detail']}' : '';
    return switch (response?.statusCode) {
      400 || 404 || 422 => PromoError.invalid,
      429 => PromoError.tooMany,
      // The API's three 409 sentences (app/services/promo_codes.py).
      409 when detail.contains('already has') => PromoError.alreadyPro,
      409 when detail.contains('already used') => PromoError.alreadyUsed,
      409 => PromoError.usedUp,
      _ => PromoError.failed,
    };
  }

  /// A RevenueCat-built paywall bought or restored on its own; wait for the
  /// server like after our own purchase.
  Future<void> purchasedOnPaywall() =>
      _confirm(ProNotice.welcome, _sessionNow());

  Future<void> restoredOnPaywall({bool hasPro = true}) async {
    if (!hasPro) {
      emit(state.withNotice(ProNotice.nothingToRestore));
      return;
    }
    await _confirm(ProNotice.restored, _sessionNow());
  }

  void paywallFailed() => emit(state.withNotice(ProNotice.failed));

  void paywallPending() => emit(state.withNotice(ProNotice.pending));

  void paywallPurchaseStarted() => emit(state.copyWith(busy: true));

  void paywallPurchaseCancelled() => emit(state.copyWith(busy: false));

  Future<void> _useAccount(ProStore store) async {
    final userId = currentUserId();
    if (userId == null) throw StateError('No parent is signed in');
    await store.useAccount(userId).timeout(preparationTimeout);
  }

  /// Waits for Apple's notification to reach the server. It usually takes a
  /// few seconds; past [confirmWaits] the parent is told Pro is on its way
  /// and the next refresh picks it up.
  Future<void> _confirm(ProNotice success, int session) async {
    if (!_isCurrent(session)) return;
    emit(state.copyWith(busy: true, awaitingConfirmation: true));
    for (final wait in confirmWaits) {
      await Future<void>.delayed(wait);
      if (!_isCurrent(session)) return;
      if (state.isPro) {
        emit(state.withNotice(success));
        return;
      }
      try {
        final plan = await _api.current();
        if (plan.isPro) {
          if (_isCurrent(session)) {
            _planRequest++;
            emit(state.withNotice(success, plan: plan));
          }
          return;
        }
      } catch (_) {
        // A missed check is retried at the next pause.
      }
    }
    if (_isCurrent(session)) {
      emit(state.withNotice(ProNotice.activating));
      _confirmationTimer?.cancel();
      // Keep reconciling after the parent leaves the paywall. A slow webhook
      // must not leave an already-paid family showing Free until relaunch.
      _confirmationTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
        if (!_isCurrent(session) ||
            !state.awaitingConfirmation ||
            timer.tick >= 24) {
          timer.cancel();
          return;
        }
        unawaited(refresh());
      });
    }
  }

  @override
  Future<void> close() {
    _confirmationTimer?.cancel();
    return super.close();
  }
}
