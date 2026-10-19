import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/models/domain/models/family_model.dart';
import 'package:safini/features/parent/presentation/screens/family/parent_family_view.dart';
import 'package:safini/features/parent/presentation/widgets/family/family_sheets.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('owner-only co-parent action in EN and RU', (tester) async {
    final family = FamilyModel.fromJson({
      'id': 'preview',
      'owner_user_id': 'owner',
      'parents': [
        {'user_id': 'owner'},
        {'user_id': 'coparent'},
      ],
    });
    if (defaultTargetPlatform == TargetPlatform.android) {
      await binding.convertFlutterSurfaceToImage();
    }
    for (final language in ['en', 'ru']) {
      for (final viewer in ['owner', 'coparent']) {
        await tester.pumpWidget(
          MaterialApp(
            key: ValueKey('$language-$viewer'),
            theme: AppTheme.light,
            locale: Locale(language),
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            home: Scaffold(
              body: Builder(
                builder: (context) => Center(
                  child: TextButton(
                    onPressed: () {
                      showParentSheet(
                        context,
                        parent: const FamilyParentRow(
                          id: 'coparent',
                          name: 'Alex',
                          subtitle: 'Demo family',
                          color: AppColors.primary,
                        ),
                        role: S.of(context).roleParent,
                        since: '2026',
                        canRemove: family.canRemoveParent(viewer, 'coparent'),
                        onCreateCode: () async => null,
                      );
                    },
                    child: const Text('Open parent'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Open parent'));
        await tester.pumpAndSettle();
        expect(
          find.text(S.current.removeFromFamily),
          viewer == 'owner' ? findsOneWidget : findsNothing,
        );
        await binding.takeScreenshot('coparent_${language}_$viewer');
      }
    }
    binding.reportData = {
      ...?binding.reportData,
      'passed': true,
      'scope': 'fictional UI fixtures; backend authorization tested separately',
    };
  });
}
