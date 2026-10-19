import 'dart:io';
import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> main() => integrationDriver(
  responseDataCallback: (data) async {
    if (data?['passed'] != true) {
      throw StateError('Account trust UI preview did not finish');
    }
  },
  onScreenshot: (name, bytes, [args]) async {
    final directory = Directory(Platform.environment['ACCOUNT_TRUST_SHOTS']!);
    await directory.create(recursive: true);
    await File('${directory.path}/$name.png').writeAsBytes(bytes);
    return true;
  },
);
