import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:safini/core/code_push/code_push_info.dart';
import 'package:safini/core/utils/widgets/app_version_label.dart';

PackageInfo _info() => PackageInfo(
  appName: 'Safini',
  packageName: 'com.safini.app',
  version: '1.0.9',
  buildNumber: '34',
);

void main() {
  group('CodePushInfo', () {
    test('reads the patch number once per process', () async {
      var reads = 0;
      final info = CodePushInfo(
        readPatchNumber: () async {
          reads++;
          return 2;
        },
      );

      expect(await info.currentPatchNumber(), 2);
      expect(await info.currentPatchNumber(), 2);
      expect(reads, 1);
    });

    test('base release (no patch) is null', () async {
      final info = CodePushInfo(readPatchNumber: () async => null);
      expect(await info.currentPatchNumber(), isNull);
    });

    test('a failing engine read never throws', () async {
      final info = CodePushInfo(
        readPatchNumber: () async => throw StateError('no updater'),
      );
      expect(await info.currentPatchNumber(), isNull);
    });
  });

  group('AppVersionLabel', () {
    test('format without a patch is the store version only', () {
      expect(AppVersionLabel.format(_info()), 'Safini 1.0.9 (34)');
    });

    test('format with a patch appends it', () {
      expect(
        AppVersionLabel.format(_info(), patch: 2),
        'Safini 1.0.9 (34) · p2',
      );
    });

    testWidgets('shows the running patch', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppVersionLabel(
              info: Future.value(_info()),
              patchNumber: Future<int?>.value(3),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Safini 1.0.9 (34) · p3'), findsOneWidget);
    });

    testWidgets('no CodePushInfo registered falls back to the store version', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: AppVersionLabel(info: Future.value(_info()))),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Safini 1.0.9 (34)'), findsOneWidget);
    });
  });
}
