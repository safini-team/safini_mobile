import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/features/subscription/family_plan.dart';
import 'package:safini/features/subscription/pro_store.dart';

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
}

/// Why a promo code did not work, from the API's 404, 409 or 429.
enum PromoError { invalid, usedUp, alreadyUsed, alreadyPro, tooMany, failed }

class ProState {
  const ProState({
    this.plan,
    this.offers = const [],
    this.loadingOffers = false,
    this.offersFailed = false,
    this.busy = false,
    this.notice = ProNotice.none,
    this.noticeSeq = 0,
  });

  /// Null until the server answered.
  final FamilyPlan? plan;
  final List<ProOffer> offers;
  final bool loadingOffers;
  final bool offersFailed;

  /// A purchase or restore is in flight.
  final bool busy;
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
    List<ProOffer>? offers,
    bool? loadingOffers,
    bool? offersFailed,
    bool? busy,
  }) => ProState(
    plan: plan ?? this.plan,
    offers: offers ?? this.offers,
    loadingOffers: loadingOffers ?? this.loadingOffers,
    offersFailed: offersFailed ?? this.offersFailed,
    busy: busy ?? this.busy,
    notice: notice,
    noticeSeq: noticeSeq,
  );

  ProState withNotice(ProNotice notice, {FamilyPlan? plan}) => ProState(
    plan: plan ?? this.plan,
    offers: offers,
    loadingOffers: loadingOffers,
    offersFailed: offersFailed,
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
       super(const ProState());

  final PlanApi _api;

  /// Null where the app sells nothing (Android).
  final ProStore? _store;

  /// The signed-in parent, read at every purchase: the cubit outlives a
  /// sign-out, so it never keeps one.
  final String? Function() currentUserId;

  /// Pauses before each check that the server has seen a purchase.
  final List<Duration> confirmWaits;

  bool get canSell => _store != null;

  /// Called when a parent's home opens.
  Future<void> start() => refresh();

  Future<void> refresh() async {
    try {
      final plan = await _api.current();
      if (!isClosed) emit(state.copyWith(plan: plan));
    } catch (_) {
      // The plan stays as it was; the next open tries again.
    }
  }

  Future<void> loadOffers() async {
    final store = _store;
    if (store == null || state.loadingOffers) return;
    emit(state.copyWith(loadingOffers: true, offersFailed: false));
    try {
      await _useAccount(store);
      final offers = await store.offers();
      if (isClosed) return;
      emit(
        state.copyWith(
          offers: offers,
          loadingOffers: false,
          offersFailed: offers.isEmpty,
        ),
      );
    } catch (_) {
      if (!isClosed) {
        emit(state.copyWith(loadingOffers: false, offersFailed: true));
      }
    }
  }

  Future<void> buy(ProPeriod period) async {
    final store = _store;
    final offer = state.offer(period);
    if (store == null || offer == null || state.busy) return;
    emit(state.copyWith(busy: true));
    try {
      await _useAccount(store);
      switch (await store.buy(offer)) {
        case PurchaseOutcome.purchased:
          await _confirm(ProNotice.welcome);
        case PurchaseOutcome.pending:
          if (!isClosed) emit(state.withNotice(ProNotice.pending));
        case PurchaseOutcome.canceled:
          if (!isClosed) emit(state.copyWith(busy: false));
      }
    } catch (_) {
      if (!isClosed) emit(state.withNotice(ProNotice.failed));
    }
  }

  Future<void> restore() async {
    final store = _store;
    if (store == null || state.busy) return;
    emit(state.copyWith(busy: true));
    try {
      await _useAccount(store);
      if (await store.restore()) {
        await _confirm(ProNotice.restored);
      } else if (!isClosed) {
        emit(state.withNotice(ProNotice.nothingToRestore));
      }
    } catch (_) {
      if (!isClosed) emit(state.withNotice(ProNotice.failed));
    }
  }

  /// Android buys and manages Pro on safini.fun (SAF-216). Null when the
  /// link could not be made.
  Future<String?> webLink({required bool manage, required String lang}) async {
    if (state.busy) return null;
    emit(state.copyWith(busy: true));
    try {
      return await _api.webLink(manage: manage, lang: lang);
    } catch (_) {
      return null;
    } finally {
      if (!isClosed) emit(state.copyWith(busy: false));
    }
  }

  /// Works on every platform: the code gives the family Pro on the server,
  /// so nothing goes through a store. Null means it worked.
  Future<PromoError?> redeemPromo(String code) async {
    if (state.busy) return null;
    if (code.trim().isEmpty) return PromoError.invalid;
    emit(state.copyWith(busy: true));
    try {
      final plan = await _api.redeemPromo(code.trim());
      if (!isClosed) emit(state.withNotice(ProNotice.promoApplied, plan: plan));
      return null;
    } on DioException catch (error) {
      if (!isClosed) emit(state.copyWith(busy: false));
      return _promoError(error);
    } catch (_) {
      if (!isClosed) emit(state.copyWith(busy: false));
      return PromoError.failed;
    }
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

  Future<void> _useAccount(ProStore store) async {
    final userId = currentUserId();
    if (userId == null) throw StateError('No parent is signed in');
    await store.useAccount(userId);
  }

  /// Waits for Apple's notification to reach the server. It usually takes a
  /// few seconds; past [confirmWaits] the parent is told Pro is on its way
  /// and the next refresh picks it up.
  Future<void> _confirm(ProNotice success) async {
    for (final wait in confirmWaits) {
      await Future<void>.delayed(wait);
      if (isClosed) return;
      try {
        final plan = await _api.current();
        if (plan.isPro) {
          if (!isClosed) emit(state.withNotice(success, plan: plan));
          return;
        }
      } catch (_) {
        // A missed check is retried at the next pause.
      }
    }
    if (!isClosed) emit(state.withNotice(ProNotice.activating));
  }
}
