import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/core/utils/constants/api_const.dart';

/// One row behind the bell on parent Today: a notification Safini sent this
/// account, whether or not the push reached the phone.
///
/// The server renders [title] and [body] in the app's language and drops a row
/// once it stops being true (a task sent for review leaves once reviewed), so
/// the app only shows and routes. [data] is the push payload itself, so a tap
/// here opens the same screen a tap on the push does.
class InboxItem {
  const InboxItem({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.read,
    this.data = const {},
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool read;
  final Map<String, dynamic> data;

  /// Where a tap goes; null for a type this build does not know.
  PushTarget? get target => PushEvent.fromData(data)?.target;

  InboxItem asRead() => InboxItem(
    id: id,
    title: title,
    body: body,
    createdAt: createdAt,
    read: true,
    data: data,
  );

  factory InboxItem.fromJson(Map<String, dynamic> json) => InboxItem(
    id: '${json['id']}',
    title: '${json['title'] ?? ''}',
    body: '${json['body'] ?? ''}',
    createdAt:
        DateTime.tryParse('${json['created_at']}')?.toLocal() ?? DateTime.now(),
    read: json['read'] == true,
    data: json['data'] is Map
        ? Map<String, dynamic>.from(json['data'] as Map)
        : const {},
  );
}

class NotificationInboxService {
  const NotificationInboxService(this._dio);

  final Dio _dio;

  Future<(List<InboxItem>, int)> list(String locale) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConst.notifications,
      queryParameters: {'locale': locale},
    );
    final json = response.data ?? const {};
    final items = [
      for (final item in (json['items'] as List? ?? const []))
        if (item is Map) InboxItem.fromJson(Map<String, dynamic>.from(item)),
    ];
    return (items, (json['unread_count'] as num?)?.toInt() ?? 0);
  }

  Future<int> unreadCount() async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConst.notificationsUnread,
    );
    return (response.data?['unread_count'] as num?)?.toInt() ?? 0;
  }

  /// Marks [ids], or everything when null. Returns the new unread count.
  Future<int> markRead([List<String>? ids]) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConst.notificationsRead,
      data: ids == null ? const <String, dynamic>{} : {'ids': ids},
    );
    return (response.data?['unread_count'] as num?)?.toInt() ?? 0;
  }
}

class NotificationInboxState {
  const NotificationInboxState({
    this.items = const [],
    this.unread = 0,
    this.loaded = false,
    this.failed = false,
  });

  final List<InboxItem> items;
  final int unread;
  final bool loaded;
  final bool failed;

  NotificationInboxState copyWith({
    List<InboxItem>? items,
    int? unread,
    bool? loaded,
    bool failed = false,
  }) => NotificationInboxState(
    items: items ?? this.items,
    unread: unread ?? this.unread,
    loaded: loaded ?? this.loaded,
    failed: failed,
  );
}

/// The bell's badge for the whole parent session, and its list once opened.
/// A failed refresh keeps what is on screen.
class NotificationInboxCubit extends Cubit<NotificationInboxState> {
  NotificationInboxCubit(this._service) : super(const NotificationInboxState());

  final NotificationInboxService _service;

  Future<void> refreshCount() async {
    try {
      final unread = await _service.unreadCount();
      if (!isClosed) emit(state.copyWith(unread: unread));
    } catch (_) {}
  }

  Future<void> load(String locale) async {
    try {
      final (items, unread) = await _service.list(locale);
      if (!isClosed) {
        emit(state.copyWith(items: items, unread: unread, loaded: true));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(loaded: true, failed: true));
    }
  }

  /// Shown as read at once; the server's count wins when it answers.
  Future<void> markRead(InboxItem item) async {
    if (item.read) return;
    emit(
      state.copyWith(
        items: [
          for (final each in state.items)
            each.id == item.id ? each.asRead() : each,
        ],
        unread: (state.unread - 1).clamp(0, state.unread),
      ),
    );
    await _sync(() => _service.markRead([item.id]));
  }

  Future<void> markAllRead() async {
    if (state.unread == 0) return;
    emit(
      state.copyWith(
        items: [for (final each in state.items) each.asRead()],
        unread: 0,
      ),
    );
    await _sync(_service.markRead);
  }

  Future<void> _sync(Future<int> Function() call) async {
    try {
      final unread = await call();
      if (!isClosed) emit(state.copyWith(unread: unread));
    } catch (_) {}
  }
}
