/// Google map colours in Safini's own palette: paper ground, soft green parks
/// and coin-coloured main roads. Shops and transport icons are left out, so
/// the child and the family's places are what the parent sees first.
///
/// It is applied inside the app, without a cloud map ID.
const String safiniMapStyle = '''
[
  {"elementType": "geometry", "stylers": [{"color": "#f7f5f0"}]},
  {"elementType": "labels.icon", "stylers": [{"visibility": "off"}]},
  {"elementType": "labels.text.fill", "stylers": [{"color": "#4a5a54"}]},
  {"elementType": "labels.text.stroke", "stylers": [{"color": "#fffdf8"}]},
  {"featureType": "administrative", "elementType": "geometry.stroke", "stylers": [{"color": "#d5cfc3"}]},
  {"featureType": "landscape.man_made", "elementType": "geometry.fill", "stylers": [{"color": "#f3efe7"}]},
  {"featureType": "landscape.man_made", "elementType": "geometry.stroke", "stylers": [{"color": "#d5cfc3"}]},
  {"featureType": "landscape.natural", "elementType": "geometry.fill", "stylers": [{"color": "#f7f5f0"}]},
  {"featureType": "poi", "elementType": "geometry.fill", "stylers": [{"color": "#efebe3"}]},
  {"featureType": "poi.business", "stylers": [{"visibility": "off"}]},
  {"featureType": "poi.park", "elementType": "geometry.fill", "stylers": [{"color": "#cfe5d3"}]},
  {"featureType": "poi.park", "elementType": "labels.text.fill", "stylers": [{"color": "#14603f"}]},
  {"featureType": "road", "elementType": "geometry.fill", "stylers": [{"color": "#ffffff"}]},
  {"featureType": "road", "elementType": "geometry.stroke", "stylers": [{"color": "#e4dfd4"}]},
  {"featureType": "road.arterial", "elementType": "geometry.fill", "stylers": [{"color": "#fbecd0"}]},
  {"featureType": "road.highway", "elementType": "geometry.fill", "stylers": [{"color": "#f6dcab"}]},
  {"featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [{"color": "#e9cb91"}]},
  {"featureType": "transit", "stylers": [{"visibility": "off"}]},
  {"featureType": "water", "elementType": "geometry.fill", "stylers": [{"color": "#bfe0e3"}]},
  {"featureType": "water", "elementType": "labels.text.fill", "stylers": [{"color": "#2e6f8e"}]}
]
''';
