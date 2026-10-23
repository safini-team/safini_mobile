/// The child's name in previews, hints and screenshots, per app language
/// (Ilkhom, 18 Oct): a name a parent there would recognise.
String sampleChildName(String languageCode) => switch (languageCode) {
  'ru' => 'Аня',
  'uz' => 'Aisha',
  'ky' => 'Акылай',
  'kk' => 'Аида',
  'tr' => 'Elif',
  'es' => 'Sofía',
  'pt' => 'Ana',
  'de' => 'Mia',
  'fr' => 'Léa',
  'id' => 'Putri',
  'ar' => 'ليلى',
  _ => 'Mark',
};
