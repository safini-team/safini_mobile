import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

enum MetaEvent {
  onboardingStep,
  onboardingCompleted,
  registrationCompleted,
  paywallViewed,
  checkoutStarted,
  authStarted,
  authCompleted,
  authCancelled,
  authFailed,
  onboardingBack,
  paywallExposure,
  paywallClosed,
  planSelected,
  checkoutCancelled,
  checkoutFailed,
  checkoutPending,
  restoreStarted,
  restoreCompleted,
  restoreEmpty,
  restoreFailed,
}

/// Parent conversion signals only. No family data or funnel answers.
/// Unknown/child sessions never initialize the SDK.
class MetaAppEvents extends WidgetsBindingObserver {
  static MetaAppEvents? shared;
  static const _channel = MethodChannel('com.safini.app/meta_app_events');

  bool _parentMode = false;
  int _sessionGeneration = 0;
  int get sessionGeneration => _sessionGeneration;
  Map<String, String> _paywallContext = {};
  final Map<String, Map<String, String>> _checkoutContexts = {};

  void attach() => WidgetsBinding.instance.addObserver(this);
  void dispose() => WidgetsBinding.instance.removeObserver(this);

  bool get _supported => !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  Future<void> setParentMode(bool enabled) async {
    if (!_supported || enabled == _parentMode) return;
    _sessionGeneration++;
    _parentMode = enabled;
    _paywallContext = {};
    _checkoutContexts.clear();
    await _invoke('setParentMode', enabled);
  }

  static const onboardingSteps = {
    'welcome',
    'child',
    'screenTime',
    'pain',
    'truth',
    'goals',
    'pace',
    'building',
    'plan',
    'howItWorks',
    'signIn',
  };

  void clearPaywallContext() => _paywallContext = {};

  void paywallExposure({
    required String offering,
    required String placement,
    required String layout,
    required String renderer,
  }) {
    if (!_supported || !_parentMode) return;
    _paywallContext = {
      if (RegExp(r'^[A-Za-z0-9._-]{1,100}$').hasMatch(offering))
        'offering': offering,
      if (const {
        'onboarding',
        'free_limit',
        'settings',
        'fini_paused',
      }.contains(placement))
        'placement': placement,
      if (const {'long', 'short'}.contains(layout)) 'layout': layout,
      if (const {'native', 'revenueCat'}.contains(renderer))
        'renderer': renderer,
    };
    unawaited(track(MetaEvent.paywallExposure));
  }

  static bool _isPaywallEvent(MetaEvent event) => const {
    MetaEvent.paywallExposure,
    MetaEvent.paywallClosed,
    MetaEvent.planSelected,
    MetaEvent.checkoutStarted,
    MetaEvent.checkoutCancelled,
    MetaEvent.checkoutFailed,
    MetaEvent.checkoutPending,
    MetaEvent.restoreStarted,
    MetaEvent.restoreCompleted,
    MetaEvent.restoreEmpty,
    MetaEvent.restoreFailed,
  }.contains(event);

  Future<void> track(
    MetaEvent event, {
    String? step,
    String? productId,
    String? method,
    int? expectedSession,
  }) async {
    if (!_supported ||
        !_parentMode ||
        (expectedSession != null && expectedSession != _sessionGeneration)) {
      return;
    }
    if ((event == MetaEvent.onboardingStep ||
            event == MetaEvent.onboardingBack) &&
        !onboardingSteps.contains(step)) {
      return;
    }
    if ((event == MetaEvent.checkoutStarted ||
            event == MetaEvent.planSelected) &&
        (productId == null || !_validProduct(productId))) {
      return;
    }
    if (event == MetaEvent.checkoutStarted) {
      _checkoutContexts[productId!] = Map.of(_paywallContext);
    }
    await _invoke('logEvent', {
      'event': event.name,
      if (event == MetaEvent.onboardingStep ||
          event == MetaEvent.onboardingBack)
        'step': step,
      if (event == MetaEvent.checkoutStarted || event == MetaEvent.planSelected)
        'productId': productId,
      if (const {'google', 'apple', 'email'}.contains(method)) 'method': method,
      if (_isPaywallEvent(event)) ..._paywallContext,
    });
  }

  /// Native StoreKit verifies the receipt and reads the actual charged price.
  /// Neither a displayed price nor an entitlement refresh proves payment.
  Future<void> trackTransaction({
    required String productId,
    required String transactionId,
    int? expectedSession,
  }) async {
    if (!_supported ||
        !_parentMode ||
        !_validProduct(productId) ||
        (expectedSession != null && expectedSession != _sessionGeneration) ||
        !RegExp(r'^[0-9]{1,32}$').hasMatch(transactionId)) {
      return;
    }
    await _invoke('reportTransaction', {
      'productId': productId,
      'transactionId': transactionId,
      ...?_checkoutContexts[productId],
    });
  }

  static bool _validProduct(String id) =>
      RegExp(r'^[A-Za-z0-9._-]{1,200}$').hasMatch(id);

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_supported && _parentMode && state == AppLifecycleState.resumed) {
      unawaited(_invoke('activateApp'));
    }
  }

  Future<void> _invoke(String method, [Object? arguments]) async {
    try {
      await _channel.invokeMethod<void>(method, arguments);
    } on MissingPluginException {
      // Other platforms and older native builds keep onboarding working.
    } on PlatformException catch (error) {
      debugPrint('Meta app measurement unavailable: ${error.code}');
    }
  }
}

void setMetaParentMode(bool enabled) {
  final events = MetaAppEvents.shared;
  if (events != null) unawaited(events.setParentMode(enabled));
}

void trackMetaEvent(
  MetaEvent event, {
  String? step,
  String? productId,
  String? method,
  int? expectedSession,
}) {
  final events = MetaAppEvents.shared;
  if (events != null) {
    unawaited(
      events.track(
        event,
        step: step,
        productId: productId,
        method: method,
        expectedSession: expectedSession,
      ),
    );
  }
}

void trackMetaTransaction({
  required String productId,
  required String transactionId,
  int? expectedSession,
}) {
  final events = MetaAppEvents.shared;
  if (events != null) {
    unawaited(
      events.trackTransaction(
        productId: productId,
        transactionId: transactionId,
        expectedSession: expectedSession,
      ),
    );
  }
}
