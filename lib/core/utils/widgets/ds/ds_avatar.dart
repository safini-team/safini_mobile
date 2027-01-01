import 'package:flutter/material.dart';
import 'package:safini/core/art/safini_art.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/utils/child_avatar_look.dart';
import 'package:safini/features/child/presentation/widgets/safini_avatar.dart';
import 'package:safini/features/child/presentation/widgets/utils/avatar_character_catalog.dart';

/// Round initial badge - the design's stand-in for a photo everywhere a person
/// appears. White bold initial on the child's own colour.
class DsInitialAvatar extends StatelessWidget {
  const DsInitialAvatar({
    super.key,
    required this.name,
    this.color,
    this.imageUrl,
    this.size = 38,
    this.fontSize,
    this.label,
  });

  final String name;
  final Color? color;
  final String? imageUrl;
  final double size;
  final double? fontSize;

  /// Rendered verbatim instead of the derived initial - the "Everyone" entry
  /// in the kid picker uses a middot.
  final String? label;

  static String initialOf(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return '?';
    return trimmed.characters.first.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color ?? AppColors.kidColor(name),
        shape: BoxShape.circle,
      ),
      child: Text(
        label ?? initialOf(name),
        style: TextStyle(
          fontSize: fontSize ?? size * 0.395,
          fontWeight: FontWeight.w700,
          color: AppColors.textOnPrimary,
          height: 1,
        ),
      ),
    );

    final url = imageUrl?.trim();
    if (url == null || url.isEmpty) return fallback;

    return ClipOval(
      child: Image.network(
        url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.medium,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
            wasSynchronouslyLoaded || frame != null ? child : fallback,
        errorBuilder: (context, error, stackTrace) => fallback,
      ),
    );
  }
}

/// The child's avatar: always an illustrated penguin, never an emoji. A child
/// with no saved character shows [fallbackCharacterId], the server's default
/// for a child with no gender.
class DsChildAvatar extends StatelessWidget {
  const DsChildAvatar({
    super.key,
    required this.color,
    this.characterId,
    this.headItemId,
    this.accessoryItemId,
    this.vehicleItemId,
    this.size = 38,
    this.alive = false,
  });

  factory DsChildAvatar.fromLook({
    Key? key,
    required ChildAvatarLook look,
    required Color color,
    double size = 38,
  }) {
    return DsChildAvatar(
      key: key,
      color: color,
      characterId: look.characterId,
      headItemId: look.headItemId,
      accessoryItemId: look.accessoryItemId,
      vehicleItemId: look.vehicleItemId,
      size: size,
    );
  }

  /// Kept for callers that tint around the avatar; the penguin art has its
  /// own background.
  final Color color;
  final String? characterId;
  final String? headItemId;
  final String? accessoryItemId;
  final String? vehicleItemId;
  final double size;

  /// See [SafiniAvatar.alive].
  final bool alive;

  @override
  Widget build(BuildContext context) {
    final id = characterId;
    return SafiniAvatar(
      characterId: id == null || id.isEmpty ? fallbackCharacterId : id,
      headItemId: headItemId,
      accessoryItemId: accessoryItemId,
      vehicleItemId: vehicleItemId,
      size: size,
      alive: alive,
    );
  }
}

/// Initials for "Everyone"; otherwise the child's in-app face. Never a photo.
class DsKidFace extends StatelessWidget {
  const DsKidFace({
    super.key,
    required this.color,
    required this.name,
    this.initial,
    this.avatar,
    this.size = 24,
    this.fontSize,
  });

  final Color color;
  final String name;
  final String? initial;
  final ChildAvatarLook? avatar;
  final double size;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    if (initial != null) {
      return DsInitialAvatar(
        name: name,
        label: initial,
        color: color,
        size: size,
        fontSize: fontSize,
      );
    }
    return DsChildAvatar.fromLook(
      look: avatar ?? const ChildAvatarLook(),
      color: color,
      size: size,
    );
  }
}

/// The rounded picture tile that leads a task or app row (keyed by emoji):
/// `34-46px;border-radius:9-16px;background:#EFEBE3 | #DCEDE5`.
class DsEmojiTile extends StatelessWidget {
  const DsEmojiTile({
    super.key,
    required this.emoji,
    this.size = 34,
    this.radius = AppRadius.sm,
    this.background = AppColors.fill,
    this.fontSize,
    this.opacity = 1,
  });

  final String emoji;
  final double size;
  final double radius;
  final Color background;
  final double? fontSize;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(radius),
        ),
        // The emoji is only a key: Safini draws its own picture for it.
        child: SafiniArtImage.emoji(emoji, size: (fontSize ?? size * 0.5) * 1.5),
      ),
    );
  }
}

/// The 6-7px presence dot next to a child's status line.
class DsStatusDot extends StatelessWidget {
  const DsStatusDot({
    super.key,
    required this.online,
    this.size = 6,
    this.color,
  });

  const DsStatusDot.tinted({super.key, required this.color, this.size = 7})
    : online = false;

  final bool online;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color ?? (online ? AppColors.success : AppColors.chevron),
        shape: BoxShape.circle,
      ),
    );
  }
}
