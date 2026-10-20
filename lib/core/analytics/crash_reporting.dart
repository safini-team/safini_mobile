import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

/// Crash reporting (SAF-143): Sentry, only when a DSN is built in.
///
/// Without `SENTRY_DSN` the app runs exactly as before and nothing is sent.
/// With one, an event carries the stack, the app version, the OS and the
/// phone model. It never carries the account, the device's name, screenshots,
/// logs, network bodies or breadcrumbs: [scrubEvent] rebuilds every event
/// from that short list, and redacts the exception text.
Future<void> runWithCrashReporting({
  required String dsn,
  required String environment,
  required String? release,
  required FutureOr<void> Function() appRunner,
}) async {
  if (dsn.isEmpty) {
    await appRunner();
    return;
  }
  await SentryFlutter.init((options) {
    options
      ..dsn = dsn
      ..environment = environment
      ..release = release
      ..sendDefaultPii = false
      ..attachScreenshot = false
      ..attachThreads = false
      ..enablePrintBreadcrumbs = false
      ..enableAutoNativeBreadcrumbs = false
      ..enableUserInteractionBreadcrumbs = false
      ..enableAppLifecycleBreadcrumbs = false
      ..enableWindowMetricBreadcrumbs = false
      ..enableBrightnessChangeBreadcrumbs = false
      ..enableTextScaleChangeBreadcrumbs = false
      ..enableMemoryPressureBreadcrumbs = false
      ..maxBreadcrumbs = 0
      ..tracesSampleRate = 0
      ..beforeBreadcrumb = _dropBreadcrumb
      ..beforeSend = (event, hint) => scrubEvent(event);
  }, appRunner: appRunner);
}

Breadcrumb? _dropBreadcrumb(Breadcrumb? crumb, Hint hint) => null;

/// Strips anything personal from an event the Dart side is about to send.
@visibleForTesting
SentryEvent scrubEvent(SentryEvent event) {
  final contexts = event.contexts;
  final device = contexts.device;
  return SentryEvent(
    eventId: event.eventId,
    timestamp: event.timestamp,
    platform: event.platform,
    release: event.release,
    dist: event.dist,
    environment: event.environment,
    level: event.level,
    fingerprint: event.fingerprint,
    type: event.type,
    sdk: event.sdk,
    debugMeta: event.debugMeta,
    threads: event.threads,
    message: event.message == null
        ? null
        : SentryMessage(redact(event.message!.formatted)),
    exceptions: [
      for (final exception in event.exceptions ?? const <SentryException>[])
        SentryException(
          type: exception.type,
          value: exception.value == null ? null : redact(exception.value!),
          module: exception.module,
          stackTrace: exception.stackTrace,
          mechanism: exception.mechanism,
          threadId: exception.threadId,
        ),
    ],
    contexts: Contexts(
      app: contexts.app == null
          ? null
          : SentryApp(
              version: contexts.app!.version,
              build: contexts.app!.build,
              identifier: contexts.app!.identifier,
            ),
      operatingSystem: contexts.operatingSystem,
      runtimes: contexts.runtimes,
      device: device == null
          ? null
          : SentryDevice(
              model: device.model,
              manufacturer: device.manufacturer,
              family: device.family,
              arch: device.arch,
              simulator: device.simulator,
            ),
    ),
  );
}

final _patterns = <RegExp, String>{
  RegExp(r'[\w.+-]+@[\w-]+\.[\w.]+'): '<email>',
  RegExp(r'https?://\S+'): '<url>',
  RegExp(r'"[^"]*"'): '"<text>"',
  // Not after a letter, so "couldn't" is not the start of a quote.
  RegExp(r"(?<![A-Za-z])'[^']*'"): "'<text>'",
  RegExp(r'\b(Bearer|token|key)[=: ]+\S+', caseSensitive: false): r'<secret>',
  RegExp(r'\+?\d[\d -]{7,}\d'): '<number>',
};

/// Error texts can quote what the user typed or what the server said about
/// them (a child's name, a task title). Quoted parts, URLs, emails, tokens and
/// long numbers go; the shape of the error stays.
String redact(String text) {
  var out = text;
  _patterns.forEach((pattern, replacement) {
    out = out.replaceAll(pattern, replacement);
  });
  return out.length > 300 ? '${out.substring(0, 300)}...' : out;
}
