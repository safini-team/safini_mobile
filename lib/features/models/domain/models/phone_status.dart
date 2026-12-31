/// Why the parent's Today has no apps to show for a child.
enum QuietReason {
  /// The phone reports in and nothing was opened today.
  notUsed,

  /// The phone stopped reporting: off, no internet, or Safini was stopped.
  lostContact,

  /// Someone signed out of Safini on the phone.
  signedOut,

  /// No phone is connected: never was, or a parent approved the sign-out.
  notConnected,

  /// The phone reports in but cannot measure app time.
  noAccess,
}

/// What `GET /children/{id}/enforcement/status` says about a child's phone.
class PhoneStatus {
  const PhoneStatus({
    required this.status,
    this.lastSeenAt,
    this.measuresUsage = true,
  });

  final String status;
  final DateTime? lastSeenAt;

  /// False only when the phone said it cannot count app time.
  final bool measuresUsage;

  /// The server calls a phone offline after three missed minutes, which a
  /// sleeping phone does all the time. The map waits this long too.
  static const Duration lostAfter = Duration(minutes: 15);

  factory PhoneStatus.fromJson(Map<String, dynamic>? json) => PhoneStatus(
    status: json?['status']?.toString() ?? '',
    lastSeenAt: DateTime.tryParse(
      json?['last_seen_at']?.toString() ?? '',
    )?.toLocal(),
    measuresUsage:
        json?['usage_access'] != false && json?['service_running'] != false,
  );

  /// Null when the status is not one we can explain.
  QuietReason? reason(DateTime now) {
    final seen = lastSeenAt;
    switch (status) {
      case 'signed_out':
        return QuietReason.signedOut;
      case 'not_configured':
        return QuietReason.notConnected;
      case 'offline' when seen == null || now.difference(seen) > lostAfter:
        return QuietReason.lostContact;
      case 'active' || 'attention_required' || 'offline':
        return measuresUsage ? QuietReason.notUsed : QuietReason.noAccess;
      default:
        return null;
    }
  }
}
