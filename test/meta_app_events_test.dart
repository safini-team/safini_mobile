import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/analytics/meta_app_events.dart';
import 'package:safini/features/intro/intro_cubit.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.safini.app/meta_app_events');
  final calls = <MethodCall>[];
  late MetaAppEvents events;

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    calls.clear();
    events = MetaAppEvents();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return null;
        });
  });

  tearDown(() {
    events.dispose();
    MetaAppEvents.shared = null;
    debugDefaultTargetPlatformOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('unknown and child sessions do not contact the native SDK', () async {
    events.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await events.setParentMode(false);
    expect(calls, isEmpty);
  });

  test('welcome waits for the explicit parent onboarding choice', () async {
    MetaAppEvents.shared = events;
    SharedPreferences.setMockInitialValues({});
    final intro = IntroCubit(IntroStore(await SharedPreferences.getInstance()));
    expect(calls, isEmpty);
    intro.next();
    await Future<void>.delayed(Duration.zero);
    expect(calls.first.method, 'setParentMode');
    expect(calls.first.arguments, true);
    expect(calls.skip(1).map((call) => call.arguments), [
      {'event': 'onboardingStep', 'step': 'welcome'},
      {'event': 'onboardingStep', 'step': 'child'},
    ]);
    await intro.close();
  });

  test('parent activates once on selection, then again on resume', () async {
    await events.setParentMode(true);
    await events.setParentMode(true);
    events.didChangeAppLifecycleState(AppLifecycleState.paused);
    events.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await Future<void>.delayed(Duration.zero);
    expect(calls.map((call) => call.method), ['setParentMode', 'activateApp']);
    expect(calls.first.arguments, true);
  });

  test('switching to child disables subsequent activations', () async {
    await events.setParentMode(true);
    await events.setParentMode(false);
    events.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await Future<void>.delayed(Duration.zero);
    expect(calls.map((call) => call.arguments), [true, false]);
  });

  test(
    'only parent conversions with whitelisted metadata are bridged',
    () async {
      await events.track(MetaEvent.registrationCompleted);
      await events.trackTransaction(
        productId: 'pro.yearly',
        transactionId: '123',
      );
      expect(calls, isEmpty);
      await events.setParentMode(true);
      calls.clear();
      await events.track(MetaEvent.onboardingStep, step: 'child name');
      await events.track(MetaEvent.onboardingStep, step: 'child');
      await events.track(MetaEvent.registrationCompleted, step: 'private data');
      await events.track(MetaEvent.checkoutStarted, productId: 'pro.yearly');
      await events.trackTransaction(
        productId: 'pro.yearly',
        transactionId: '123',
      );
      expect(calls.map((call) => call.arguments), [
        {'event': 'onboardingStep', 'step': 'child'},
        {'event': 'registrationCompleted'},
        {'event': 'checkoutStarted', 'productId': 'pro.yearly'},
        {'productId': 'pro.yearly', 'transactionId': '123'},
      ]);
    },
  );

  test('purchase completing after an account switch is dropped', () async {
    await events.setParentMode(true);
    final originalSession = events.sessionGeneration;
    await events.setParentMode(false);
    await events.setParentMode(true);
    calls.clear();
    await events.trackTransaction(
      productId: 'pro.yearly',
      transactionId: '123',
      expectedSession: originalSession,
    );
    await events.setParentMode(false);
    await events.track(MetaEvent.registrationCompleted);
    await events.trackTransaction(
      productId: 'pro.yearly',
      transactionId: '124',
    );
    expect(calls.map((call) => call.method), ['setParentMode']);
  });

  test(
    'purchase bridge rejects arbitrary text and missing transaction IDs',
    () async {
      await events.setParentMode(true);
      calls.clear();
      await events.trackTransaction(
        productId: 'child name',
        transactionId: '123',
      );
      await events.trackTransaction(productId: 'pro.yearly', transactionId: '');
      expect(calls, isEmpty);
    },
  );

  test('configuration failure does not break parent onboarding', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (_) async {
          throw PlatformException(code: 'meta_configuration_missing');
        });
    await expectLater(events.setParentMode(true), completes);
    await expectLater(events.setParentMode(false), completes);
  });

  test('payment keeps the offering variant shown at checkout', () async {
    await events.setParentMode(true);
    events.paywallExposure(
      offering: 'trial_A',
      placement: 'onboarding',
      layout: 'short',
      renderer: 'native',
    );
    await events.track(MetaEvent.checkoutStarted, productId: 'pro.yearly');
    events.paywallExposure(
      offering: 'trial_B',
      placement: 'settings',
      layout: 'long',
      renderer: 'revenueCat',
    );
    await events.trackTransaction(
      productId: 'pro.yearly',
      transactionId: '123',
    );
    expect(calls.last.arguments, {
      'productId': 'pro.yearly',
      'transactionId': '123',
      'offering': 'trial_A',
      'placement': 'onboarding',
      'layout': 'short',
      'renderer': 'native',
    });
  });

  test(
    'experiment metadata and auth method cannot carry arbitrary text',
    () async {
      await events.setParentMode(true);
      calls.clear();
      events.paywallExposure(
        offering: 'name@email.com',
        placement: 'child name',
        layout: 'anything',
        renderer: 'anything',
      );
      await events.track(MetaEvent.authFailed, method: 'name@email.com');
      expect(calls.map((call) => call.arguments), [
        {'event': 'paywallExposure'},
        {'event': 'authFailed'},
      ]);
      await events.setParentMode(false);
      await events.setParentMode(true);
      calls.clear();
      await events.track(MetaEvent.checkoutStarted, productId: 'pro.monthly');
      expect(calls.single.arguments, {
        'event': 'checkoutStarted',
        'productId': 'pro.monthly',
      });
    },
  );

  test('other platforms do not invoke Meta', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await events.setParentMode(true);
    events.didChangeAppLifecycleState(AppLifecycleState.resumed);
    expect(calls, isEmpty);
  });
}
