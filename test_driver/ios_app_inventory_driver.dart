import 'dart:convert';
import 'dart:io';
import 'package:integration_test/integration_test_driver.dart';

Future<void> main() async {
  const device = '4E941E3B-D8DA-40EB-A30C-E032EDD62FFD';
  if (Platform.environment['SCREEN_TIME_QA_SIMULATOR'] != device) {
    throw StateError('Run only on the designated 14 PM QA simulator');
  }
  final result = await Process.run('xcrun', [
    'simctl',
    'list',
    'devices',
    '--json',
  ]);
  final devices = (jsonDecode(result.stdout as String)['devices'] as Map).values
      .expand((list) => list as List);
  if (!devices.any(
    (item) => item['udid'] == device && item['state'] == 'Booted',
  )) {
    throw StateError('The designated child simulator must be booted');
  }
  await integrationDriver(
    responseDataCallback: (data) async {
    if (data?['passed'] != true) {
        throw StateError('Missing completed inventory observation');
    }
      final output = Directory('artifacts/screenshots/ios-child-parent');
      await output.create(recursive: true);
      await File(
        '${output.path}/ios_app_inventory_report.json',
      ).writeAsString(const JsonEncoder.withIndent('  ').convert(data));
    },
  );
}
