import 'dart:convert';
import 'dart:io';
import 'package:integration_test/integration_test_driver.dart';

Future<void> main() => integrationDriver(
  responseDataCallback: (data) async {
    if (data == null) throw StateError('Missing parent QA report');
    final report = Map<String, dynamic>.of(data);
    final png = report.remove('screenshot_png') as String;
    final familyPng = report.remove('family_screenshot_png') as String;
    final output = Directory('artifacts/screenshots/ios-child-parent');
    await output.create(recursive: true);
    final platform = report['platform'];
    await File(
      '${output.path}/${platform}_parent_limits.png',
    ).writeAsBytes(base64Decode(png));
    await File(
      '${output.path}/${platform}_parent_family.png',
    ).writeAsBytes(base64Decode(familyPng));
    await File(
      '${output.path}/${platform}_parent_report.json',
    ).writeAsString(const JsonEncoder.withIndent('  ').convert(report));
  },
);
