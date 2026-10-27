import 'package:dio/dio.dart';
import 'package:safini/core/utils/constants/api_const.dart';

/// The family's Safini Pro plan as the server sees it (SAF-208). The family is
/// Pro when any of its parents pays (SAF-295) or it holds a grant, so every
/// parent reads the same plan; each sees their own subscription first.
class FamilyPlan {
  const FamilyPlan({
    required this.isPro,
    this.status,
    this.source,
    this.productId,
    this.isTrial = false,
    this.expiresAt,
    this.willRenew = false,
    this.manageUrl,
    this.payer,
  });

  static const FamilyPlan free = FamilyPlan(isPro: false);

  final bool isPro;

  /// `active`, `in_grace_period`, `in_billing_retry`, `expired`, `revoked`.
  final String? status;

  /// `apple`, `paddle`, `promo` or `manual`.
  final String? source;
  final String? productId;
  final bool isTrial;
  final DateTime? expiresAt;
  final bool willRenew;

  /// Set only for App Store purchases the viewer can manage: Apple's own
  /// subscriptions page.
  final String? manageUrl;

  /// Whose subscription this is: `you`, `other_parent` or `family` (a grant
  /// or an older purchase).
  final String? payer;

  /// Another parent's App Store subscription: only they can change it.
  bool get paidByOtherParent => payer == 'other_parent';

  /// The card failed and Apple is retrying: Pro is off until it is fixed.
  bool get needsPaymentFix => status == 'in_billing_retry';

  factory FamilyPlan.fromJson(Map<String, dynamic> json) {
    final expires = json['expires_at'];
    return FamilyPlan(
      isPro: json['plan'] == 'pro',
      status: json['status'] as String?,
      source: json['source'] as String?,
      productId: json['product_id'] as String?,
      isTrial: json['is_trial'] == true,
      expiresAt: expires is String ? DateTime.tryParse(expires) : null,
      willRenew: json['will_renew'] == true,
      manageUrl: json['manage_url'] as String?,
      payer: json['payer'] as String?,
    );
  }
}

/// The server's word on whether a purchase happened. The app never decides
/// that a family is Pro on its own.
class PlanApi {
  PlanApi(this._dio);

  final Dio _dio;

  Future<FamilyPlan> current() async {
    final response = await _dio.get(ApiConst.familySubscription);
    return FamilyPlan.fromJson(_map(response.data));
  }

  /// Redeems a promo code for the family. The plan comes back with
  /// `source: promo` and `isTrial`, ending at `expiresAt`.
  Future<FamilyPlan> redeemPromo(String code) async {
    final response = await _dio.post(
      ApiConst.promoRedeem,
      data: {'code': code},
    );
    return FamilyPlan.fromJson(_map(response.data));
  }

  /// [days] of free Pro for a family that closed the onboarding paywall.
  /// 409 when the family already had Pro of any kind.
  Future<FamilyPlan> takeGift(int days) async {
    final response = await _dio.post(ApiConst.proGift, data: {'days': days});
    return FamilyPlan.fromJson(_map(response.data));
  }

  /// A one-time link that opens safini.fun signed in as this parent, for
  /// buying ([manage] false) or managing a website subscription.
  Future<String> webLink({required bool manage, required String lang}) async {
    final response = await _dio.post(
      ApiConst.webLink,
      data: {'purpose': manage ? 'manage' : 'buy', 'lang': lang},
    );
    return _map(response.data)['url'] as String;
  }

  static Map<String, dynamic> _map(dynamic raw) =>
      raw is Map ? Map<String, dynamic>.from(raw) : <String, dynamic>{};
}
