import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/notifications/notification_inbox.dart';
import 'package:safini/core/notifications/push_deep_links.dart';
import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/parent/presentation/screens/notifications/parent_notifications_screen.dart';

/// The bell on parent Today (October 2026): what the server sent, read state,
/// and a tap that goes where the push would have gone.
class _Service extends NotificationInboxService {
  _Service(this.items) : super(Dio());

  List<InboxItem> items;
  final marked = <List<String>?>[];

  int get _unread => items.where((item) => !item.read).length;

  @override
  Future<(List<InboxItem>, int)> list(String locale) async => (items, _unread);

  @override
  Future<int> unreadCount() async => _unread;

  @override
  Future<int> markRead([List<String>? ids]) async {
    marked.add(ids);
    items = [
      for (final item in items)
        ids == null || ids.contains(item.id) ? item.asRead() : item,
    ];
    return _unread;
  }
}

final _now = DateTime(2026, 10, 27, 20, 30);

InboxItem _item(String id, String type, DateTime at, {bool read = false}) =>
    InboxItem.fromJson({
      'id': id,
      'title': 'Title $id',
      'body': 'Body $id',
      'created_at': at.toUtc().toIso8601String(),
      'read': read,
      'data': {
        'type': type,
        'notification_id': id,
        'child_id': 'kid-1',
        'task_id': type == 'task_submitted' ? 'task-1' : '',
      },
    });

void main() {
  late PushDeepLinks links;

  setUp(() {
    links = PushDeepLinks();
    if (getIt.isRegistered<PushDeepLinks>()) getIt.unregister<PushDeepLinks>();
    getIt.registerSingleton<PushDeepLinks>(links);
  });

  test('a row routes like its push, and unknown types go nowhere', () {
    final task = _item('a', 'task_submitted', _now);
    expect(
      task.target,
      const PushTarget(
        PushDestination.parentTasks,
        childId: 'kid-1',
        taskId: 'task-1',
      ),
    );
    expect(_item('b', 'interview_invite_from_the_future', _now).target, isNull);
  });

  test('marking read shows at once and the server count wins', () async {
    final service = _Service([
      _item('a', 'task_submitted', _now),
      _item('b', 'weekly_digest', _now),
    ]);
    final cubit = NotificationInboxCubit(service);
    await cubit.refreshCount();
    expect(cubit.state.unread, 2);

    await cubit.load('en');
    await cubit.markRead(cubit.state.items.first);
    expect(cubit.state.items.map((item) => item.read), [true, false]);
    expect(cubit.state.unread, 1);
    expect(service.marked, [
      ['a'],
    ]);

    await cubit.markAllRead();
    expect(cubit.state.unread, 0);
    expect(service.marked.last, isNull);
    // Nothing left to mark: no call.
    await cubit.markAllRead();
    expect(service.marked, hasLength(2));
  });

  testWidgets('the list groups by day, marks read and opens the task', (
    tester,
  ) async {
    final service = _Service([
      _item('a', 'task_submitted', _now.subtract(const Duration(hours: 1))),
      _item(
        'b',
        'weekly_digest',
        _now.subtract(const Duration(days: 2)),
        read: true,
      ),
    ]);
    final cubit = NotificationInboxCubit(service);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: cubit,
                    child: ParentNotificationsScreen(now: _now),
                  ),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('TODAY'), findsOneWidget);
    expect(find.text('EARLIER'), findsOneWidget);
    expect(find.text('Title a'), findsOneWidget);
    expect(find.text('Mark all as read'), findsOneWidget);

    await tester.tap(find.text('Title a'));
    await tester.pumpAndSettle();
    expect(service.marked, [
      ['a'],
    ]);
    expect(cubit.state.unread, 0);
    // Back on the screen behind, with the shell told where to go.
    expect(find.text('open'), findsOneWidget);
    expect(links.pending?.destination, PushDestination.parentTasks);
    expect(links.pending?.taskId, 'task-1');
  });
}
