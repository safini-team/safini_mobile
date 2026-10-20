import 'package:flutter_test/flutter_test.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';

void main() {
  test(
    'a complete list includes every app and sends only approved metadata',
    () {
      final inventory = IosAppInventory.fromJson({
        'availability': 'available',
        'apps': List.generate(
          27,
          (index) => {
            'bundle_identifier': 'com.example.game$index',
            'app_name': 'Game $index',
            'token': 'must-stay-native',
          },
        ),
      });
      expect(inventory.apps, hasLength(27));
      final body = inventory.toRequest();
      expect(body['apps'], hasLength(27));
      expect((body['apps'] as List).first, {
        'bundle_identifier': 'com.example.game0',
        'app_name': 'Game 0',
      });
      expect(body.toString(), isNot(contains('must-stay-native')));
    },
  );

  test('a failed read never turns into a fresh empty snapshot', () {
    final inventory = IosAppInventory.fromJson({
      'availability': 'permission_required',
    });
    expect(inventory.available, isFalse);
    expect(inventory.toRequest(), {'availability': 'permission_required'});
    expect(
      () => IosAppInventory.fromJson({'availability': 'available'}),
      throwsFormatException,
    );
    expect(
      () => IosAppInventory.fromJson({
        'availability': 'available',
        'apps': [{}],
      }),
      throwsFormatException,
    );
  });

  test('partial, oversized and duplicate snapshots are refused', () {
    for (final apps in [
      [
        {'bundle_identifier': 'com.example.valid'},
        {'bundle_identifier': ''},
      ],
      [
        {'bundle_identifier': 'com.example.same'},
        {'bundle_identifier': 'com.example.same'},
      ],
      List.generate(
        1001,
        (index) => {'bundle_identifier': 'com.example.$index'},
      ),
    ]) {
      expect(
        () => IosAppInventory.fromJson({
          'availability': 'available',
          'apps': apps,
        }),
        throwsFormatException,
      );
    }
  });

  test('server names, rule slugs and last successful time survive parsing', () {
    final inventory = IosAppInventory.fromJson({
      'availability': 'permission_required',
      'updated_at': '2026-10-20T12:00:00Z',
      'apps': [
        {
          'bundle_identifier': 'com.example.game',
          'app_name': 'Game',
          'app_slug': 'ios:com.example.game',
        },
      ],
    });
    expect(inventory.apps.single.ruleSlug, 'ios:com.example.game');
    expect(inventory.updatedAt, DateTime.utc(2026, 10, 20, 12));
    expect(inventory.available, isFalse);
  });
}
