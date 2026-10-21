import 'package:flutter/widgets.dart';

/// Safini's own illustrations, drawn in Fini's style and palette. The app
/// never shows an emoji: tasks, gifts and app categories still store an emoji
/// as their key (the API and older apps use it), and this maps each one to
/// its picture. Assets are 256px, see `docs/mascot.md` for how they are made.
enum SafiniArt {
  backpack,
  bed,
  bike,
  books,
  broom,
  calendar,
  camera,
  cape,
  chat,
  dinner,
  ferrisWheel('ferris-wheel'),
  flame,
  gamepad,
  gift,
  globe,
  graduation,
  headphones,
  house,
  iceCream('ice-cream'),
  laundry,
  lego,
  lightbulb,
  medal,
  moon,
  music,
  notebookPencil('notebook-pencil'),
  once,
  openBook('open-book'),
  owl,
  palette,
  pencil,
  petBowl('pet-bowl'),
  phone,
  piano,
  pizza,
  plant,
  plate,
  popcorn,
  puppy,
  puzzle,
  repeat,
  rollerSkate('roller-skate'),
  runningShoe('running-shoe'),
  school,
  scrollPhone('scroll-phone'),
  shoppingBag('shopping-bag'),
  soccer,
  sparkles,
  star,
  stopwatch,
  swimRing('swim-ring'),
  teddy,
  tooth,
  trash,
  tv;

  const SafiniArt([this._file]);

  final String? _file;

  String get asset => 'assets/art/${_file ?? name}.png';

  /// The picture for a stored emoji, or null when Safini has none.
  static SafiniArt? forEmoji(String? emoji) {
    if (emoji == null) return null;
    // Drop the emoji presentation selector: '🛏️' and '🛏' are one key.
    return _byEmoji[emoji.replaceAll('️', '').trim()];
  }

  static const _byEmoji = {
    '🏠': house,
    '🎓': graduation,
    '🦷': tooth,
    '⚽': soccer,
    '📚': books,
    '🏃': runningShoe,
    '🧩': puzzle,
    '⭐': star,
    '✨': sparkles,
    '🌱': plant,
    '🔥': flame,
    '🛏': bed,
    '🧹': broom,
    '🧸': teddy,
    '✏': notebookPencil,
    '🎒': backpack,
    '📖': openBook,
    '🦉': owl,
    '🎹': piano,
    '🐕': petBowl,
    '🐶': puppy,
    '🪴': plant,
    '🍽': plate,
    '🧺': laundry,
    '🗑': trash,
    '🎁': gift,
    '🦸': cape,
    '🍦': iceCream,
    '🍕': pizza,
    '🎬': popcorn,
    '🧱': lego,
    '🎮': gamepad,
    '🚲': bike,
    '🎨': palette,
    '🎧': headphones,
    '🏊': swimRing,
    '🎡': ferrisWheel,
    '🛼': rollerSkate,
    '📱': phone,
    '📺': tv,
    '💬': chat,
    '🎵': music,
    '📷': camera,
    '🌐': globe,
    '🛒': shoppingBag,
    '✅': medal,
    '⏱': stopwatch,
    '📋': star,
    '📅': calendar,
    '1⃣': once,
    '🔁': repeat,
  };
}

/// A [SafiniArt] picture at [size]. An emoji with no picture shows
/// [fallback], never the emoji itself.
class SafiniArtImage extends StatelessWidget {
  const SafiniArtImage(this.art, {super.key, this.size = 32});

  /// The picture for a stored emoji key.
  SafiniArtImage.emoji(
    String? emoji, {
    Key? key,
    double size = 32,
    SafiniArt fallback = SafiniArt.star,
  }) : this(SafiniArt.forEmoji(emoji) ?? fallback, key: key, size: size);

  final SafiniArt art;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      art.asset,
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      excludeFromSemantics: true,
    );
  }
}
