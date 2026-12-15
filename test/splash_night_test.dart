import 'package:flutter_test/flutter_test.dart';
import 'package:safini/features/common/splash/splash_screen.dart';

void main() {
  test('Fini sleeps from 21:00 to 7:00 and waves the rest of the day', () {
    DateTime at(int hour) => DateTime(2026, 12, 14, hour, 30);
    expect(SplashScreen.isNight(at(20)), isFalse);
    expect(SplashScreen.isNight(at(21)), isTrue);
    expect(SplashScreen.isNight(at(2)), isTrue);
    expect(SplashScreen.isNight(at(6)), isTrue);
    expect(SplashScreen.isNight(at(7)), isFalse);
    expect(SplashScreen.isNight(at(13)), isFalse);
  });
}
