import 'dart:convert';
import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> main() => integrationDriver(
  writeResponseOnFailure: true,
  responseDataCallback: (data) async {
    final result = data?['onboarding'];
    final directory = Directory(
      Platform.environment['PAYMENT_E2E_OUTPUT'] ?? 'build/payment-e2e',
    );
    await directory.create(recursive: true);
    await File(
      '${directory.path}/results.json',
    ).writeAsString(jsonEncode(result));
    // A framework timeout can report before the asynchronous body finishes.
    // Never accept a driver success without the test's completed assertions
    // and successful account deletion.
    if (result is! Map ||
        result['passed'] != true ||
        result['finished'] != true ||
        result['account_deleted'] != true) {
      throw StateError(
        'Onboarding E2E did not finish and clean up successfully',
      );
    }
  },
  onScreenshot: (name, bytes, [args]) async {
    final directory = Directory(
      Platform.environment['PAYMENT_E2E_OUTPUT'] ?? 'build/payment-e2e',
    );
    await directory.create(recursive: true);
    if (!RegExp(r'^[a-z0-9_-]+$').hasMatch(name)) {
      throw ArgumentError('Invalid screenshot name');
    }
    await File('${directory.path}/$name.png').writeAsBytes(bytes);
    return true;
  },
);
