import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/features/child/data/services/app_block_service.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/app_icons/ios_app_metadata_cache.dart';
import 'package:safini/core/utils/constants/api_const.dart';
import 'package:safini/core/utils/constants/controlled_apps.dart';
import 'package:safini/core/utils/request_id.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_model.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_state.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';
import 'package:safini/features/prizes/prize.dart';

class RewardStoreCubit extends Cubit<RewardStoreState> {
  final CoinsCubit _coins;
  final Dio _dio;
  final ProfileController _profileController;
  final PrizeApi _prizes;
  final IosAppMetadataCache _iosMetadata;
  String? _childId;

  RewardStoreCubit(
    this._coins,
    this._dio,
    this._profileController, {
    PrizeApi? prizes,
    IosAppMetadataCache? iosMetadata,
  }) : _prizes = prizes ?? PrizeApi(_dio),
       _iosMetadata = iosMetadata ?? IosAppMetadataCache.shared,
       super(const RewardStoreState.initial()) {
    loadStore();
  }

  Future<void> loadStore() async {
    if (isClosed) return;
    emit(state.copyWith(isLoading: true, hasLoadError: false));
    final childId = await _resolveChildId();
    if (isClosed) return;
    if (childId == null) {
      emit(
        state.copyWith(
          appTimeItems: const [],
          avatarItems: const [],
          isLoading: false,
          hasLoadError: true,
        ),
      );
      return;
    }

    // Prizes load beside the store. An API without them (or a failed call)
    // leaves the Prizes tab empty rather than failing the whole store.
    final prizes = _prizes
        .list(childId)
        .then<PrizeList?>((list) => list)
        .catchError((Object _) => null);
    try {
      final response = await _dio.get(ApiConst.childStore(childId));
      if (isClosed) return;
      final data = _asMap(response.data);
      final balance = _intValue(data, ['balance', 'coins_balance']);
      if (balance != null) {
        _coins.set(balance);
      }
      final appTimeItems = await _withAppStoreLook(
        _parseAppTimeItems(data['app_time_offers']),
      );
      final prizeList = await prizes;
      if (isClosed) return;
      emit(
        state.copyWith(
          appTimeItems: appTimeItems,
          avatarItems: _parseAvatarItems(data['avatar_items']),
          prizes: prizeList?.prizes,
          openWishes: prizeList?.openWishes,
          isLoading: false,
          hasLoadError: false,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          appTimeItems: const [],
          avatarItems: const [],
          isLoading: false,
          hasLoadError: true,
        ),
      );
    }
  }

  Future<String?> _resolveChildId() async {
    if (_childId != null && _childId!.isNotEmpty) return _childId;
    final profileResult = await _profileController.fetchMe();
    _childId = profileResult.fold((_) => null, (profile) {
      final childId = profile.childId?.trim();
      return childId == null || childId.isEmpty ? null : childId;
    });
    return _childId;
  }

  List<AppTimeItem> _parseAppTimeItems(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((item) {
          final map = item.map((key, value) => MapEntry(key.toString(), value));
          final slug = _stringValue(map, ['app_slug', 'id', 'key']);
          final title = _stringValue(map, ['display_name', 'title', 'name']);
          final packageName = _stringValue(map, ['package_name']);
          final iconUrl = _stringValue(map, ['icon_url']);
          return AppTimeItem(
            id: slug,
            title: title.isEmpty ? slug : title,
            minutes: _intValue(map, ['redeem_reward_minutes', 'minutes']) ?? 0,
            icon: _iconForApp(slug),
            iconColor: AppColors.catLearn,
            iconBackground: AppColors.catLearnBg,
            cost:
                _intValue(map, ['redeem_coin_cost', 'coin_cost', 'cost']) ?? 0,
            // Absent/true → enabled; only an explicit false disables redemption.
            isEnabled: map['is_enabled'] != false && map['is_blocked'] != true,
            remainingMinutes:
                _intValue(map, [
                  'remaining_minutes',
                  'minutes_remaining',
                  'bonus_minutes_remaining',
                ]) ??
                0,
            // An API from before the store sent packages still maps by slug.
            packageName: packageName.isNotEmpty
                ? packageName
                : ControlledApps.packageFor(slug),
            iconUrl: iconUrl.isEmpty ? null : iconUrl,
          );
        })
        .where((item) => item.id.isNotEmpty)
        .toList();
  }

  /// iPhone offers arrive as bundle ids with no icon. Give them the App
  /// Store name and artwork the parent and Today already show, so the tile
  /// matches Android's launcher icon. A failed lookup keeps the API row.
  Future<List<AppTimeItem>> _withAppStoreLook(List<AppTimeItem> items) async {
    final onIphone =
        defaultTargetPlatform == TargetPlatform.iOS ||
        items.any((item) => item.id.startsWith('ios:'));
    if (!onIphone) return items;
    final bundles = {
      for (final item in items)
        if (_iosMetadata.bundleForRule(item.id) case final String bundle)
          item.id: bundle,
    };
    if (bundles.isEmpty) return items;
    try {
      final decorated = await _iosMetadata.enrich(
        IosAppInventory(
          apps: [
            for (final entry in bundles.entries)
              InstalledApp(
                packageName: entry.value,
                appName: entry.value,
                appSlug: entry.key,
              ),
          ],
        ),
      );
      final bySlug = {for (final app in decorated.apps) app.appSlug: app};
      return [
        for (final item in items)
          if (bySlug[item.id] case final InstalledApp known)
            item.copyWith(
              title:
                  known.appName != known.packageName &&
                      (item.title == item.id ||
                          item.title == known.packageName)
                  ? known.appName
                  : null,
              iconUrl: item.iconUrl ?? known.iconUrl,
            )
          else
            item,
      ];
    } catch (_) {
      return items;
    }
  }

  List<AvatarItem> _parseAvatarItems(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((item) {
          final map = item.map((key, value) => MapEntry(key.toString(), value));
          final key = _stringValue(map, ['item_key', 'id', 'avatar_item_id']);
          final assetKey = _stringValue(map, ['asset_key', 'asset_id']);
          final slot = _stringValue(map, ['slot', 'category']);
          final owned = map['is_owned'] == true || map['owned'] == true;
          final equipped =
              map['is_equipped'] == true || map['equipped'] == true;
          final locked = map['is_locked'] == true || map['locked'] == true;
          return AvatarItem(
            id: key,
            name: _stringValue(map, ['name', 'display_name']),
            assetKey: assetKey.isEmpty ? null : assetKey,
            slot: slot.isEmpty ? null : slot,
            emoji: _emojiForAvatarKey(key),
            cost: owned ? null : _intValue(map, ['coin_cost', 'cost']),
            isEquipped: equipped,
            isLocked: locked,
            lockLabel: map['lock_label']?.toString(),
          );
        })
        .where((item) => item.id.isNotEmpty)
        .toList();
  }

  IconData _iconForApp(String slug) {
    final value = slug.toLowerCase();
    if (value.contains('game') || value.contains('roblox')) {
      return Icons.sports_esports_rounded;
    }
    if (value.contains('video') || value.contains('youtube')) {
      return Icons.play_circle_filled_rounded;
    }
    return Icons.apps_rounded;
  }

  String _emojiForAvatarKey(String key) {
    final value = key.toLowerCase();
    if (value.contains('cape') || value.contains('hero')) return '🦸';
    if (value.contains('rocket')) return '🚀';
    if (value.contains('sword')) return '⚔️';
    if (value.contains('robot')) return '🤖';
    if (value.contains('star')) return '🤩';
    if (value.contains('cool')) return '😎';
    if (value.contains('hair')) return '👦';
    if (value.contains('shirt') || value.contains('outfit')) return '👕';
    return '😊';
  }

  void selectTab(StoreTab tab) => emit(state.copyWith(selectedTab: tab));

  /// Shows [tab] and asks the Store to open [id]'s sheet, e.g. for a reward
  /// tapped on Today.
  void openItem(StoreTab tab, String id) =>
      emit(state.copyWith(selectedTab: tab, openItemId: id));

  void clearOpenItem() => emit(state.copyWith(clearOpenItem: true));

  /// Just the prizes, e.g. when a push says a parent changed them.
  Future<void> reloadPrizes() async {
    final childId = await _resolveChildId();
    if (childId == null) return;
    try {
      final list = await _prizes.list(childId);
      if (list.balance != null) _coins.set(list.balance!);
      if (!isClosed) {
        emit(state.copyWith(prizes: list.prizes, openWishes: list.openWishes));
      }
    } catch (_) {}
  }

  /// Ask a parent for a prize. Its price is held until they answer.
  Future<void> askForPrize(String id, {required String notice}) async {
    final prize = state.prizes.firstWhere((p) => p.id == id);
    if (prize.isWaiting) return;
    if (_coins.state < prize.coinCost) {
      emit(state.copyWith(missingCoins: prize.coinCost - _coins.state));
      return;
    }
    if (!_beginPurchase(id)) return;
    try {
      final result = await _prizes.ask(prize);
      _applyBalanceAfter({
        'balance_after': result.balanceAfter,
      }, fallbackCost: prize.coinCost);
      final updated = [
        for (final p in state.prizes)
          p.id == id
              ? Prize(
                  id: p.id,
                  childId: p.childId,
                  title: p.title,
                  emoji: p.emoji,
                  note: p.note,
                  coinCost: p.coinCost,
                  templateKey: p.templateKey,
                  pendingRequestId: result.request.id,
                )
              : p,
      ];
      emit(state.copyWith(prizes: updated, notice: notice));
    } catch (e) {
      emit(state.copyWith(purchaseError: _purchaseErrorMessage(e)));
      await reloadPrizes();
    } finally {
      _endPurchase(id);
    }
  }

  /// Wish for something that is not in the store. Returns false on failure,
  /// so the sheet can stay open with what the child typed.
  Future<bool> sendWish({
    required String title,
    required int coinCost,
    String? emoji,
    required String notice,
  }) async {
    final childId = await _resolveChildId();
    if (childId == null) return false;
    try {
      final result = await _prizes.wish(
        childId,
        title: title,
        coinCost: coinCost,
        emoji: emoji,
      );
      emit(
        state.copyWith(
          openWishes: [result.request, ...state.openWishes],
          notice: notice,
        ),
      );
      return true;
    } catch (e) {
      emit(state.copyWith(purchaseError: _purchaseErrorMessage(e)));
      return false;
    }
  }

  void clearNotice() => emit(state.copyWith(clearNotice: true));

  /// Marks an item busy. Returns false when a purchase for it is already in
  /// flight, which is the whole guard: the sheet can be reopened and confirmed
  /// again while the first request is still out (SAF-132).
  bool _beginPurchase(String id) {
    if (isClosed || state.pendingPurchases.contains(id)) return false;
    emit(state.copyWith(pendingPurchases: {...state.pendingPurchases, id}));
    return true;
  }

  void _endPurchase(String id) {
    if (isClosed) return;
    emit(
      state.copyWith(pendingPurchases: {...state.pendingPurchases}..remove(id)),
    );
  }

  Future<void> purchaseAppTimeItem(String id) async {
    if (isClosed) return;
    final item = state.appTimeItems.firstWhere((i) => i.id == id);
    if (_coins.state < item.cost) {
      emit(state.copyWith(missingCoins: item.cost - _coins.state));
      return;
    }
    if (!_beginPurchase(id)) return;
    final childId = await _resolveChildId();
    if (isClosed) return;
    if (childId == null) {
      _endPurchase(id);
      return;
    }

    try {
      final ios = getIt.isRegistered<IosScreenTimeCubit>()
          ? getIt<IosScreenTimeCubit>()
          : null;
      if (ios?.native.isSupported == true) await ios!.refresh();
      if (isClosed) return;
      if (ios?.native.isSupported == true && !ios!.canPurchase(childId, id)) {
        throw StateError(
          'Screen Time must be configured and the daily cap must allow more time.',
        );
      }
      final native = getIt.isRegistered<AppBlockService>()
          ? getIt<AppBlockService>()
          : null;
      int? remaining;
      if (native?.isSupported == true) {
        final result = await native!.purchaseTime(id, item.cost, item.minutes);
        _applyBalanceAfter({
          'balance_after': result['balance'],
        }, fallbackCost: item.cost);
        final apps = (result['apps'] as List).whereType<Map>();
        final app = apps.where((a) => a['app_slug'] == id).firstOrNull;
        remaining = (app?['remaining_minutes_today'] as num?)?.toInt();
      } else {
        final response = await _dio.post(
          ApiConst.redeemAppTime(childId),
          // One key per attempt: if this request is retried the server replays
          // the original grant instead of charging a second time.
          data: {'app_slug': id, 'client_request_id': newRequestId()},
        );
        _applyBalanceAfter(response.data, fallbackCost: item.cost);
        remaining = _grantRemainingMinutes(response.data);
        // A successful purchase remains successful even if syncing fails. The
        // setup screen exposes retry; re-purchasing must not be the remedy.
        if (ios?.native.isSupported == true) await ios!.refresh();
      }
      if (isClosed) return;
      final updated = state.appTimeItems
          .map(
            (i) => i.id == id
                ? i.copyWith(remainingMinutes: remaining ?? i.minutes)
                : i,
          )
          .toList();
      emit(state.copyWith(appTimeItems: updated));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(purchaseError: _purchaseErrorMessage(e)));
    } finally {
      _endPurchase(id);
    }
  }

  /// Reads the redeemed minutes still available from a redeem response's grant.
  int? _grantRemainingMinutes(dynamic raw) {
    final data = _asMap(raw);
    final grant = _asMap(data['grant']);
    return _intValue(grant, ['remaining_minutes', 'granted_minutes']);
  }

  Future<void> purchaseAvatarItem(String id) async {
    final item = state.avatarItems.firstWhere((i) => i.id == id);
    if (item.isEquipped || item.isFree || item.isLocked) return;
    final cost = item.cost;
    if (cost == null) return;
    if (_coins.state < cost) {
      emit(state.copyWith(missingCoins: cost - _coins.state));
      return;
    }
    if (!_beginPurchase(id)) return;
    final childId = await _resolveChildId();
    if (childId == null) {
      _endPurchase(id);
      return;
    }

    try {
      final response = await _dio.post(
        ApiConst.redeemAvatarItem(childId),
        data: {'item_key': id},
      );
      _applyBalanceAfter(response.data, fallbackCost: cost);
      final updated = state.avatarItems
          .map((i) => i.id == id ? i.copyWith(clearCost: true) : i)
          .toList();
      emit(state.copyWith(avatarItems: updated));
    } catch (e) {
      emit(state.copyWith(purchaseError: _purchaseErrorMessage(e)));
    } finally {
      _endPurchase(id);
    }
  }

  void _applyBalanceAfter(dynamic raw, {required int fallbackCost}) {
    if (isClosed) return;
    final data = _asMap(raw);
    final balanceAfter = _intValue(data, ['balance_after', 'balance']);
    if (balanceAfter != null) {
      _coins.set(balanceAfter);
    } else {
      _coins.subtract(fallbackCost);
    }
  }

  void clearInsufficientCoinsError() =>
      emit(state.copyWith(clearMissingCoins: true));

  void clearPurchaseError() => emit(state.copyWith(clearPurchaseError: true));

  /// Extracts a human-readable message from a failed redeem request.
  String _purchaseErrorMessage(Object error) {
    if (error is StateError) return error.message;
    if (error is DioException) {
      final data = error.response?.data;
      final map = _asMap(data);
      final detail = map['detail'] ?? map['message'] ?? map['error'];
      if (detail is String && detail.trim().isNotEmpty) {
        return detail.trim();
      }
      if (error.response?.statusCode == 401) {
        return 'Your session expired. Please sign in again.';
      }
    }
    return 'Purchase failed. Please try again.';
  }

  Map<String, dynamic> _asMap(dynamic raw) {
    if (raw is Map<String, dynamic>) {
      return raw;
    }
    if (raw is Map) {
      return raw.map((key, value) => MapEntry(key.toString(), value));
    }
    return const {};
  }

  String _stringValue(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key]?.toString().trim();
      if (value != null && value.isNotEmpty) {
        return value;
      }
    }
    return '';
  }

  int? _intValue(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value is int) {
        return value;
      }
      if (value is num) {
        return value.toInt();
      }
      final parsed = int.tryParse(value?.toString() ?? '');
      if (parsed != null) {
        return parsed;
      }
    }
    return null;
  }
}
