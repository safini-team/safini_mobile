import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:safini/core/app/app.dart';
import 'package:safini/core/di/injection.dart';

void main() {
  testWidgets('Loads basic Safini app', (WidgetTester tester) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await configureDependencies();
    await tester.pumpWidget(const MyApp());
    // Fini keeps waving on the splash, so it never settles; let it fade in.
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));

    // The splash wordmark follows the design's own casing.
    expect(find.text('Safini'), findsOneWidget);
  });
}
