/// The child's name in previews, hints and screenshots, per app language
/// (Ilkhom, 18 Oct): a name a parent there would recognise.
String sampleChildName(String languageCode) => switch (languageCode) {
  'ru' => 'Аня',
  'uz' => 'Aisha',
  'ky' => 'Акылай',
  'kk' => 'Аида',
  _ => 'Mark',
};
