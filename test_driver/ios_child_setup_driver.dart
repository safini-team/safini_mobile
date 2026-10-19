import 'dart:convert';
import 'dart:io';
import 'package:integration_test/integration_test_driver.dart';

Future<void> main() => integrationDriver(
  responseDataCallback: (data) async {
    if (data?['passed'] != true) {
      throw StateError('Missing completed child QA report');
    }
    final output = Directory('artifacts/screenshots/ios-child-parent');
    await output.create(recursive: true);
    await File(
      '${output.path}/ios_child_setup_report.json',
    ).writeAsString(const JsonEncoder.withIndent('  ').convert(data));
  },
);
