import 'dart:convert';
import 'dart:io';
import 'package:integration_test/integration_test_driver.dart';

Future<void> main() async {
  const device = '4B3B552D-7290-43BC-A544-A550855D0F97';
  if (Platform.environment['SCREEN_TIME_QA_SIMULATOR'] != device) {
    throw StateError('Run only on the designated parent-only QA simulator');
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
    throw StateError('The designated parent simulator must be booted');
  }
  await integrationDriver(
    responseDataCallback: (data) async {
      if (data?['passed'] != true) {
        throw StateError('Missing completed inventory observation');
      }
      final output = Directory('artifacts/screenshots/ios-child-parent');
      await output.create(recursive: true);
      final report = Map<String, dynamic>.of(data!);
      final reported = (report.remove('comparison_bundle_identifiers') as List)
          .cast<String>()
          .toSet();
      const child = '4E941E3B-D8DA-40EB-A30C-E032EDD62FFD';
      final apps = await Process.run('xcrun', ['simctl', 'listapps', child]);
      if (apps.exitCode != 0) {
        throw StateError('Child simulator inventory comparison failed');
      }
      final temporary = File('${output.path}/inventory-comparison.plist');
      try {
        await temporary.writeAsString(apps.stdout as String);
        final converted = await Process.run('plutil', [
          '-convert',
          'json',
          '-o',
          '-',
          temporary.path,
        ]);
        if (converted.exitCode != 0) {
          throw StateError('Unable to decode simulator app inventory');
        }
        final installed = jsonDecode(converted.stdout as String) as Map;
        final userApps = installed.entries
            .where((entry) => entry.value['ApplicationType'] == 'User')
            .map((entry) => entry.key as String)
            .toSet();
        final missing = userApps.difference(reported);
        report['simulator_app_records'] = installed.length;
        report['simulator_user_app_count'] = userApps.length;
        report['missing_user_apps'] = missing.toList();
        report['apple_system_records_not_reported'] = installed.keys
            .where((key) => !reported.contains(key) && !userApps.contains(key))
            .toList();
        if (missing.isNotEmpty) {
          throw StateError('Apple inventory omitted an installed user app');
        }
      } finally {
        if (await temporary.exists()) {
          await temporary.delete();
        }
      }
      await File(
        '${output.path}/ios_parent_inventory_report.json',
      ).writeAsString(const JsonEncoder.withIndent('  ').convert(report));
    },
  );
}
