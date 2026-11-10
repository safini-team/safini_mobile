import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/notifications/notification_inbox.dart';
import 'package:safini/core/notifications/push_deep_links.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';

Future<void> openParentNotifications(BuildContext context) =>
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<NotificationInboxCubit>(),
          child: const ParentNotificationsScreen(),
        ),
      ),
    );

/// Everything Safini sent this parent in the last 30 days, newest first.
/// Opening a row marks it read and goes where its push would have gone.
class ParentNotificationsScreen extends StatefulWidget {
  const ParentNotificationsScreen({super.key, this.now});

  /// Injected by tests and previews; the app uses the clock.
  final DateTime? now;

  @override
  State<ParentNotificationsScreen> createState() =>
      _ParentNotificationsScreenState();
}

class _ParentNotificationsScreenState extends State<ParentNotificationsScreen> {
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _load();
  }

  Future<void> _load() => context.read<NotificationInboxCubit>().load(
    Localizations.localeOf(context).languageCode,
  );

  void _open(InboxItem item) {
    context.read<NotificationInboxCubit>().markRead(item);
    final target = item.target;
    if (target == null || !target.destination.isParent) return;
    Navigator.of(context).pop();
    getIt<PushDeepLinks>().open(target);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final state = context.watch<NotificationInboxCubit>().state;
    final now = widget.now ?? DateTime.now();
    bool isToday(InboxItem item) =>
        item.createdAt.year == now.year &&
        item.createdAt.month == now.month &&
        item.createdAt.day == now.day;
    final today = state.items.where(isToday).toList();
    final earlier = state.items.where((item) => !isToday(item)).toList();

    return Scaffold(
      backgroundColor: AppColors.bgParent,
      body: Column(
        children: [
          DsNavBar(title: s.notificationsTitle, backLabel: s.tabToday),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _load,
              color: AppColors.primary,
              backgroundColor: AppColors.surface,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                padding: EdgeInsets.only(
                  bottom: 40 + MediaQuery.viewPaddingOf(context).bottom,
                ),
                children: [
                  if (state.unread > 0)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.gutter,
                        6,
                        AppSpacing.gutter,
                        0,
                      ),
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: DsInlineButton.quiet(
                          key: const ValueKey('notifications-read-all'),
                          label: s.notificationsReadAll,
                          onTap: () => context
                              .read<NotificationInboxCubit>()
                              .markAllRead(),
                        ),
                      ),
                    ),
                  if (!state.loaded)
                    const Padding(
                      padding: EdgeInsets.only(top: 48),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  else if (state.items.isEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.gutter,
                        20,
                        AppSpacing.gutter,
                        0,
                      ),
                      child: DsCard(
                        child: Text(
                          state.failed ? s.networkError : s.notificationsEmpty,
                          style: AppText.body,
                        ),
                      ),
                    ),
                  for (final (title, list) in [
                    (s.finiDayToday, today),
                    (s.finiDayEarlier, earlier),
                  ])
                    if (list.isNotEmpty) ...[
                      DsOverline(title, top: 22),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.gutter,
                        ),
                        child: DsGroup(
                          children: [
                            for (final item in list)
                              _Row(
                                item: item,
                                today: isToday(item),
                                onTap: () => _open(item),
                              ),
                          ],
                        ),
                      ),
                    ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.item, required this.today, required this.onTap});

  final InboxItem item;
  final bool today;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final when = today
        ? DateFormat.Hm(locale).format(item.createdAt)
        : DateFormat.MMMd(locale).format(item.createdAt);
    return Pressable(
      key: ValueKey('notification-${item.id}'),
      onTap: onTap,
      scale: 0.99,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 14, 16, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 16,
              child: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: item.read
                    ? const SizedBox.shrink()
                    : Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.danger,
                          shape: BoxShape.circle,
                        ),
                      ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: item.read
                        ? AppText.rowTitle
                        : AppText.rowTitleStrong,
                  ),
                  if (item.body.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(item.body, style: AppText.meta),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 10),
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(when, style: AppText.metaSm),
            ),
          ],
        ),
      ),
    );
  }
}
