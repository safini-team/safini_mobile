import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/features/subscription/pro_store.dart';

Map<String, Object> _customer({String? entitlement}) {
  final active = <String, Object>{
    ?entitlement: {
      'identifier': entitlement,
      'isActive': true,
      'willRenew': true,
      'latestPurchaseDate': '2026-10-19T00:00:00Z',
      'originalPurchaseDate': '2026-10-19T00:00:00Z',
      'productIdentifier': 'pro.yearly',
      'isSandbox': true,
    },
  };
  return {
    'entitlements': {'all': active, 'active': active},
    'allPurchaseDates': <String, String>{},
    // An active subscription alone is insufficient: it must grant Safini Pro.
    'activeSubscriptions': ['some.subscription'],
    'allPurchasedProductIdentifiers': ['some.subscription'],
    'nonSubscriptionTransactions': [],
    'firstSeen': '2026-10-19T00:00:00Z',
    'originalAppUserId': 'parent-a',
    'allExpirationDates': <String, String>{},
    'requestDate': '2026-10-19T00:00:00Z',
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('purchases_flutter');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('signed-out startup drops a persisted RevenueCat parent', () async {
    final calls = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return switch (call.method) {
        'isConfigured' => true,
        'isAnonymous' => false,
        'logOut' => _customer(),
        _ => null,
      };
    });
    await RevenueCatProStore('test_qa').start();
    expect(calls, ['isConfigured', 'isAnonymous', 'logOut']);
  });

  test(
    'concurrent identities are applied in order and logout invalidates cache',
    () async {
      final first = Completer<void>();
      final logins = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'isConfigured') return true;
        if (call.method == 'isAnonymous') return false;
        if (call.method == 'logOut') return _customer();
        if (call.method == 'logIn') {
          final id = (call.arguments as Map)['appUserID'] as String;
          logins.add(id);
          if (id == 'parent-a' && logins.length == 1) await first.future;
          return {'customerInfo': _customer(), 'created': false};
        }
        return null;
      });
      final store = RevenueCatProStore('test_qa');
      final a = store.useAccount('parent-a');
      final b = store.useAccount('parent-b');
      await Future<void>.delayed(Duration.zero);
      expect(logins, ['parent-a']);
      first.complete();
      await Future.wait([a, b]);
      await store.start();
      await store.useAccount('parent-b');
      expect(logins, ['parent-a', 'parent-b', 'parent-b']);
    },
  );

  test('restore requires the safini_pro entitlement', () async {
    String? entitlement;
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => call.method == 'restorePurchases'
          ? _customer(entitlement: entitlement)
          : null,
    );
    final store = RevenueCatProStore('test_qa');
    expect(await store.restore(), isFalse);
    entitlement = 'another_entitlement';
    expect(await store.restore(), isFalse);
    entitlement = 'safini_pro';
    expect(await store.restore(), isTrue);
  });
}
