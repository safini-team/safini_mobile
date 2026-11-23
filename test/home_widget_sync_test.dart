import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/home_widgets/home_widget_sync.dart';
import 'package:safini/core/home_widgets/parent_widget_refresh.dart';

void main() {
  String day({String childId = 'c1', int pending = 1}) =>
      HomeWidgetSync.parentDayJson(
        childId: childId,
        name: 'Ali',
        pending: pending,
        usedMinutes: 80,
        limitMinutes: 120,
        streak: 5,
      );

  test('the parent day is what HomeWidgets.kt reads', () {
    expect(jsonDecode(day()), {
      'child_id': 'c1',
      'name': 'Ali',
      'pending': 1,
      'used_minutes': 80,
      'limit_minutes': 120,
      'streak': 5,
      'today_done': false,
    });
    final noCap = HomeWidgetSync.parentDayJson(
      childId: 'c1',
      name: 'Ali',
      pending: 0,
      usedMinutes: 0,
      limitMinutes: null,
      streak: 0,
    );
    expect((jsonDecode(noCap) as Map)['limit_minutes'], isNull);
  });

  test('a task push bumps the count for the child on the widget only', () {
    final bumped = HomeWidgetSync.bumpedParentDay(day(pending: 2), 'c1');
    expect((jsonDecode(bumped!) as Map)['pending'], 3);
    expect(HomeWidgetSync.bumpedParentDay(day(), 'other-child'), isNull);
    expect(HomeWidgetSync.bumpedParentDay(null, 'c1'), isNull);
    expect(HomeWidgetSync.bumpedParentDay('not json', 'c1'), isNull);
  });

  test('nothing is written off Android', () async {
    HomeWidgetSync.enabled = false;
    await HomeWidgetSync.saveChildName('Ali');
    await HomeWidgetSync.bumpParentPending('c1');
    expect(await HomeWidgetSync.canPin(), isFalse);
  });

  test('the background refresh follows the child the widget shows', () {
    expect(ParentWidgetRefresh.childIdOf(day(childId: 'c7')), 'c7');
    expect(ParentWidgetRefresh.childIdOf(null), isNull);
    expect(ParentWidgetRefresh.childIdOf('{"child_id": ""}'), isNull);
    expect(ParentWidgetRefresh.childIdOf('not json'), isNull);
  });

  test('with no cap the widget counts every app, with one the cap', () {
    expect(
      HomeWidgetSync.widgetMinutes(
        limitMinutes: null,
        budgetUsed: 0,
        deviceTotal: 21,
      ),
      21,
    );
    expect(
      HomeWidgetSync.widgetMinutes(
        limitMinutes: 60,
        budgetUsed: 15,
        deviceTotal: 40,
      ),
      15,
    );
    expect(
      HomeWidgetSync.widgetMinutes(
        limitMinutes: null,
        budgetUsed: 5,
        deviceTotal: null,
      ),
      5,
    );
  });
}
