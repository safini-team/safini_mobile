import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> main() => integrationDriver(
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
