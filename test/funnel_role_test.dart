import 'package:flutter_test/flutter_test.dart';
import 'package:safini/features/intro/after_sign_in.dart';

void main() {
  test('a signed-in account is labelled by what it is', () {
    expect(funnelRole('child', wantsChild: false, hasAnswers: false), 'child');
    expect(funnelRole('parent', wantsChild: true, hasAnswers: false), 'parent');
  });

  test('a new account is labelled by the way it came in', () {
    // "I'm a child" on the welcome, before the parent's code.
    expect(funnelRole(null, wantsChild: true, hasAnswers: false), 'child');
    // The parent's plan, before the family exists.
    expect(funnelRole('none', wantsChild: false, hasAnswers: true), 'parent');
    expect(funnelRole(null, wantsChild: false, hasAnswers: false), isNull);
  });
}
