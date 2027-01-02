import 'dart:io' show Platform;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_shadows.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/child/data/services/app_block_service.dart';
import 'package:safini/features/location/location_service.dart';
import 'package:safini/features/location/map_marks.dart';
import 'package:safini/features/location/map_style.dart';
import 'package:safini/features/location/parent_map_cubit.dart';

/// Builds the map itself. Tests and previews pass a stand-in, since the
/// Google map is a platform view.
typedef ParentMapBuilder =
    Widget Function(
      BuildContext context,
      ParentMapState state,
      ParentMapCallbacks on,
    );

class ParentMapCallbacks {
  const ParentMapCallbacks({
    required this.onLongPress,
    required this.onCameraMove,
  });

  /// Long-press on the map: add a safe zone there.
  final void Function(double lat, double lng) onLongPress;

  /// The middle of the visible map, as the parent moves it.
  final void Function(double lat, double lng) onCameraMove;
}

/// Where the camera starts before the child's first point: the family's
/// city, from its timezone. Older families store a fixed offset
/// ("UTC+06:00", SAF-127), so those map too. Bishkek when unknown.
LatLng mapCenterFor(String? timezone) {
  const bishkek = LatLng(42.8746, 74.5698);
  const tashkent = LatLng(41.3111, 69.2797);
  const almaty = LatLng(43.2380, 76.9450);
  const astana = LatLng(51.1694, 71.4491);
  final tz = (timezone ?? '').trim();
  switch (tz) {
    case 'Asia/Bishkek':
    case 'Asia/Frunze':
      return bishkek;
    case 'Asia/Tashkent':
    case 'Asia/Samarkand':
      return tashkent;
    case 'Asia/Almaty':
    case 'Asia/Qyzylorda':
      return almaty;
    case 'Asia/Astana':
    case 'Asia/Qostanay':
      return astana;
  }
  final offset = RegExp(r'^(?:UTC|GMT)\+0?5(?::?00)?$', caseSensitive: false);
  if (offset.hasMatch(tz)) return tashkent;
  return bishkek;
}

/// Opens the parent's map for one child (SAF-362), over the current screen.
Future<void> openParentMap(
  BuildContext context, {
  required String childId,
  required String childName,
  String? characterId,
  String? timezone,
}) async {
  final mapsAvailable = await const AppBlockService().hasMapsKey();
  if (!context.mounted) return;
  await Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => BlocProvider(
        create: (_) =>
            ParentMapCubit(LocationService(getIt<Dio>()), childId)..start(),
        child: ParentMapScreen(
          childName: childName,
          characterId: characterId,
          fallbackCenter: mapCenterFor(timezone),
          mapBuilder: mapsAvailable ? null : unavailableMap,
        ),
      ),
    ),
  );
}

/// What a build without a Maps key shows instead of a grey map.
Widget unavailableMap(
  BuildContext context,
  ParentMapState state,
  ParentMapCallbacks on,
) => ColoredBox(
  color: AppColors.fill,
  child: SafeArea(
    child: Align(
      alignment: const Alignment(0, -0.5),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Text(
          S.of(context).mapUnavailable,
          textAlign: TextAlign.center,
          style: AppText.bodyRegular.copyWith(color: AppColors.textSecondary),
        ),
      ),
    ),
  ),
);

enum MyLocation { found, denied, off, unknown }

/// Finds this phone, for the parent's "my location" button.
typedef MyLocator = Future<(MyLocation, LatLng?)> Function();

/// Asks for location the first time, then takes one fix. The parent's place
/// is shown on this phone only and never sent anywhere.
Future<(MyLocation, LatLng?)> locateThisPhone() async {
  const phone = AppBlockService();
  if (!kIsWeb && Platform.isIOS) return locateThisIPhone(phone);
  if (!await phone.hasLocationPermission()) {
    await phone.requestLocationPermission();
    // The system dialog answers asynchronously; wait for it.
    for (var i = 0; i < 40; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      if (await phone.hasLocationPermission()) break;
    }
    if (!await phone.hasLocationPermission()) return (MyLocation.denied, null);
  }
  try {
    final wasOff = !await phone.isLocationEnabled();
    if (wasOff && !await phone.turnOnLocation()) return (MyLocation.off, null);
    var here = await phone.currentLocation();
    // Just switched on, the phone needs a few seconds for its first fix.
    for (var i = 0; wasOff && here == null && i < 8; i++) {
      await Future<void>.delayed(const Duration(seconds: 1));
      here = await phone.currentLocation();
    }
    if (here == null) return (MyLocation.unknown, null);
    return (MyLocation.found, LatLng(here.lat, here.lng));
  } catch (_) {
    return (MyLocation.unknown, null);
  }
}

/// The iPhone path: the system prompt answers through the channel, so there
/// is nothing to poll.
@visibleForTesting
Future<(MyLocation, LatLng?)> locateThisIPhone(AppBlockService phone) async {
  try {
    var status = await phone.iosLocationStatus();
    if (status == 'notDetermined') {
      await phone.iosRequestLocation();
      status = await phone.iosLocationStatus();
    }
    if (status == 'off') return (MyLocation.off, null);
    if (status != 'granted') return (MyLocation.denied, null);
    final here = await phone.iosCurrentLocation();
    if (here == null) return (MyLocation.unknown, null);
    return (MyLocation.found, LatLng(here.lat, here.lng));
  } catch (_) {
    return (MyLocation.unknown, null);
  }
}

class ParentMapScreen extends StatefulWidget {
  const ParentMapScreen({
    super.key,
    required this.childName,
    this.characterId,
    this.mapBuilder,
    this.fallbackCenter = const LatLng(42.8746, 74.5698),
    this.locate = locateThisPhone,
  });

  final String childName;

  /// The child's penguin, which marks their place on the map.
  final String? characterId;
  final ParentMapBuilder? mapBuilder;

  /// Where the camera starts before the first point; see [mapCenterFor].
  final LatLng fallbackCenter;
  final MyLocator locate;

  @override
  State<ParentMapScreen> createState() => _ParentMapScreenState();

  static Widget _circle(Widget icon) => Container(
    width: 38,
    height: 38,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      color: AppColors.surface,
      shape: BoxShape.circle,
      boxShadow: AppShadows.hairline,
    ),
    child: icon,
  );
}

class _ParentMapScreenState extends State<ParentMapScreen> {
  /// The parent's own place, once they asked for it; the map flies there.
  final ValueNotifier<LatLng?> _me = ValueNotifier(null);
  bool _locating = false;

  /// How much of the screen the panel covers: the button rides on its edge.
  final ValueNotifier<double> _panel = ValueNotifier(_Panel.resting);

  /// "Add a place": a pin stays in the middle while the map moves under it.
  bool _placing = false;
  LatLng? _centre;

  void _place(ParentMapCubit cubit) {
    final latest = cubit.state.latest;
    final at =
        _centre ??
        (latest == null
            ? widget.fallbackCenter
            : LatLng(latest.lat, latest.lng));
    setState(() => _placing = false);
    _editZone(
      context,
      cubit,
      widget.childName,
      lat: at.latitude,
      lng: at.longitude,
    );
  }

  @override
  void dispose() {
    _me.dispose();
    _panel.dispose();
    super.dispose();
  }

  Future<void> _findMe() async {
    if (_locating) return;
    setState(() => _locating = true);
    final (result, here) = await widget.locate();
    if (!mounted) return;
    setState(() => _locating = false);
    final s = S.of(context);
    switch (result) {
      case MyLocation.found:
        // Same point twice in a row still moves the camera back to it.
        _me.value = null;
        _me.value = here;
      case MyLocation.denied:
        DsToast.show(context, s.mapMyLocationDenied, success: false);
      case MyLocation.off:
        DsToast.show(context, s.mapMyLocationOff, success: false);
      case MyLocation.unknown:
        DsToast.show(context, s.mapMyLocationUnknown, success: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final childName = widget.childName;
    final mapBuilder = widget.mapBuilder;
    final cubit = context.read<ParentMapCubit>();
    final on = ParentMapCallbacks(
      onLongPress: (lat, lng) {
        final state = cubit.state;
        if (!state.sharing || !state.canAddZone || state.saving) return;
        setState(() => _placing = false);
        _editZone(context, cubit, childName, lat: lat, lng: lng);
      },
      onCameraMove: (lat, lng) => _centre = LatLng(lat, lng),
    );
    return PopScope(
      canPop: !_placing,
      onPopInvokedWithResult: (popped, _) {
        if (!popped) setState(() => _placing = false);
      },
      child: Scaffold(
        backgroundColor: AppColors.bgParent,
        body: BlocBuilder<ParentMapCubit, ParentMapState>(
          builder: (context, state) => Stack(
            children: [
              Positioned.fill(
                child:
                    mapBuilder?.call(context, state, on) ??
                    _GoogleMapView(
                      state: state,
                      on: on,
                      characterId: widget.characterId,
                      fallbackCenter: widget.fallbackCenter,
                      me: _me,
                    ),
              ),
              if (!_placing)
                ValueListenableBuilder(
                  valueListenable: _panel,
                  builder: (context, covered, button) {
                    // With the panel pulled up there is no map left to find
                    // yourself on.
                    final shown = covered < 0.7;
                    return Positioned(
                      right: 16,
                      bottom: MediaQuery.sizeOf(context).height * covered + 12,
                      child: IgnorePointer(
                        ignoring: !shown,
                        child: AnimatedOpacity(
                          opacity: shown ? 1 : 0,
                          duration: const Duration(milliseconds: 160),
                          child: button,
                        ),
                      ),
                    );
                  },
                  child: _MyLocationButton(busy: _locating, onTap: _findMe),
                ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: Row(
                    children: [
                      Pressable(
                        key: const ValueKey('map-back'),
                        onTap: () => Navigator.of(context).maybePop(),
                        scale: 0.94,
                        child: ParentMapScreen._circle(
                          const Icon(
                            Icons.arrow_back_rounded,
                            size: 20,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          boxShadow: AppShadows.hairline,
                        ),
                        child: Text(
                          S.of(context).mapTitle,
                          style: AppText.rowTitleStrong,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_placing) ...[
                const _CentrePin(),
                _PlacePicker(
                  myLocation: _MyLocationButton(
                    busy: _locating,
                    onTap: _findMe,
                  ),
                  onPick: () => _place(cubit),
                  onCancel: () => setState(() => _placing = false),
                ),
              ] else
                NotificationListener<DraggableScrollableNotification>(
                  onNotification: (panel) {
                    _panel.value = panel.extent;
                    return false;
                  },
                  child: _Panel(
                    childName: childName,
                    state: state,
                    onAddPlace: () {
                      _panel.value = _Panel.resting;
                      setState(() => _placing = true);
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The map's padding: the panel covers the bottom, the title the top. The
/// camera's middle is the middle of what is left, and so is [_CentrePin].
EdgeInsets _mapPadding(BuildContext context) =>
    EdgeInsets.only(bottom: MediaQuery.sizeOf(context).height * 0.34, top: 56);

/// Points at the place being added. Taps go through to the map.
class _CentrePin extends StatelessWidget {
  const _CentrePin();

  static const double _size = 48;

  @override
  Widget build(BuildContext context) => Positioned.fill(
    child: IgnorePointer(
      child: Padding(
        padding: _mapPadding(context),
        child: Center(
          // The icon's tip is its lower edge: lift it onto the middle.
          child: Transform.translate(
            offset: const Offset(0, -_size * 5 / 12),
            child: const Icon(
              Icons.place_rounded,
              key: ValueKey('map-centre-pin'),
              size: _size,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    ),
  );
}

/// Finds the parent's own phone. Sits on the edge of whatever covers the map.
class _MyLocationButton extends StatelessWidget {
  const _MyLocationButton({required this.busy, required this.onTap});

  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: S.of(context).mapMyLocation,
    child: Pressable(
      key: const ValueKey('map-my-location'),
      onTap: onTap,
      scale: 0.94,
      child: Container(
        width: 48,
        height: 48,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          boxShadow: AppShadows.cardSoft,
        ),
        child: busy
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary,
                ),
              )
            : const Icon(
                Icons.my_location_rounded,
                size: 24,
                color: AppColors.primary,
              ),
      ),
    ),
  );
}

/// Takes the panel's place while a place is being chosen.
class _PlacePicker extends StatelessWidget {
  const _PlacePicker({
    required this.myLocation,
    required this.onPick,
    required this.onCancel,
  });

  final Widget myLocation;
  final VoidCallback onPick;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Align(
      alignment: Alignment.bottomCenter,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 16, 12),
              child: myLocation,
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: AppShadows.hairline,
            ),
            padding: EdgeInsets.fromLTRB(
              20,
              20,
              20,
              20 + MediaQuery.viewPaddingOf(context).bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  s.mapPlaceMove,
                  style: AppText.bodyRegular,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                DsPrimaryButton(
                  key: const ValueKey('map-place-here'),
                  label: s.mapPlaceHere,
                  onTap: onPick,
                ),
                const SizedBox(height: 10),
                DsPrimaryButton.secondary(
                  key: const ValueKey('map-place-cancel'),
                  label: s.cancel,
                  onTap: onCancel,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The Google map: the child's last point, the day's trail and the zones.
class _GoogleMapView extends StatefulWidget {
  const _GoogleMapView({
    required this.state,
    required this.on,
    required this.characterId,
    required this.fallbackCenter,
    required this.me,
  });

  final ParentMapState state;
  final ParentMapCallbacks on;
  final String? characterId;
  final LatLng fallbackCenter;

  /// The parent's own place after "my location"; the camera flies there.
  final ValueNotifier<LatLng?> me;

  @override
  State<_GoogleMapView> createState() => _GoogleMapViewState();
}

class _GoogleMapViewState extends State<_GoogleMapView> {
  GoogleMapController? _controller;
  bool _centred = false;

  /// Turned on the first time the parent finds themselves; the system then
  /// draws its blue dot. The permission is granted by then.
  bool _showMe = false;

  /// The child's mark. Null while it is being drawn: nothing is better than a
  /// red pin that turns into a penguin.
  BitmapDescriptor? _childIcon;

  /// Labels of the places, by name.
  final Map<String, BitmapDescriptor> _placeIcons = {};
  final Set<String> _drawing = {};
  double? _pixelRatio;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final ratio = MediaQuery.devicePixelRatioOf(context);
    if (ratio == _pixelRatio) return;
    _pixelRatio = ratio;
    _drawChild();
    _drawPlaces();
  }

  Future<void> _drawChild() async {
    BitmapDescriptor icon;
    try {
      icon = _icon(await drawChildMark(widget.characterId, _pixelRatio!));
    } catch (_) {
      // The place matters more than the picture.
      icon = BitmapDescriptor.defaultMarker;
    }
    if (mounted) setState(() => _childIcon = icon);
  }

  Future<void> _drawPlaces() async {
    final direction = Directionality.of(context);
    for (final name in {for (final zone in widget.state.zones) zone.name}) {
      if (_placeIcons.containsKey(name) || !_drawing.add(name)) continue;
      try {
        final mark = await drawPlaceMark(
          name,
          _pixelRatio!,
          direction: direction,
        );
        if (!mounted) return;
        setState(() => _placeIcons[name] = _icon(mark));
      } catch (_) {
        // The circle still shows the place, and the panel names it.
      } finally {
        _drawing.remove(name);
      }
    }
  }

  static BitmapDescriptor _icon(MapMark mark) => BitmapDescriptor.bytes(
    mark.png,
    width: mark.size.width,
    height: mark.size.height,
  );

  @override
  void initState() {
    super.initState();
    widget.me.addListener(_flyToMe);
  }

  @override
  void dispose() {
    widget.me.removeListener(_flyToMe);
    super.dispose();
  }

  void _flyToMe() {
    final here = widget.me.value;
    if (here == null) return;
    // The parent took over the camera: the child's first point must not
    // pull it back.
    _centred = true;
    if (!_showMe) setState(() => _showMe = true);
    _controller?.animateCamera(CameraUpdate.newLatLngZoom(here, 16));
  }

  @override
  void didUpdateWidget(covariant _GoogleMapView old) {
    super.didUpdateWidget(old);
    if (old.characterId != widget.characterId) _drawChild();
    _drawPlaces();
    // Once, when the first point arrives; after that the parent pans freely.
    final latest = widget.state.latest;
    if (!_centred && latest != null && _controller != null) {
      _centred = true;
      _controller!.animateCamera(
        CameraUpdate.newLatLngZoom(LatLng(latest.lat, latest.lng), 15),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final latest = state.latest;
    return GoogleMap(
      style: safiniMapStyle,
      initialCameraPosition: CameraPosition(
        target: latest == null
            ? widget.fallbackCenter
            : LatLng(latest.lat, latest.lng),
        zoom: latest == null ? 11 : 15,
      ),
      onMapCreated: (controller) {
        _controller = controller;
        // The point may have arrived while the map was still being created:
        // read it now, not from the build that started the map.
        final now = widget.state.latest;
        if (!_centred && now != null) {
          _centred = true;
          controller.moveCamera(
            CameraUpdate.newLatLngZoom(LatLng(now.lat, now.lng), 15),
          );
        }
      },
      // The panel covers the bottom of the map; keep the pin above it.
      padding: _mapPadding(context),
      // Our own round button finds the parent; the system one stays hidden.
      myLocationEnabled: _showMe,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
      compassEnabled: false,
      onCameraMove: (camera) => widget.on.onCameraMove(
        camera.target.latitude,
        camera.target.longitude,
      ),
      onLongPress: (point) =>
          widget.on.onLongPress(point.latitude, point.longitude),
      markers: {
        if (latest != null && _childIcon != null)
          Marker(
            markerId: const MarkerId('child'),
            position: LatLng(latest.lat, latest.lng),
            icon: _childIcon!,
            anchor: childMarkAnchor,
            zIndexInt: 1,
          ),
        if (state.sharing)
          for (final zone in state.zones)
            if (_placeIcons[zone.name] case final icon?)
              Marker(
                markerId: MarkerId('place-${zone.id}'),
                position: LatLng(zone.lat, zone.lng),
                icon: icon,
                anchor: const Offset(0.5, 0),
                consumeTapEvents: true,
              ),
      },
      circles: {
        // Zones belong to sharing too: nothing of it is drawn while it is off.
        if (state.sharing)
          for (final zone in state.zones)
            Circle(
              circleId: CircleId(zone.id),
              center: LatLng(zone.lat, zone.lng),
              radius: zone.radiusM.toDouble(),
              strokeWidth: 2,
              strokeColor: AppColors.primary,
              fillColor: AppColors.primary.withValues(alpha: 0.12),
            ),
        if (latest?.accuracyM != null)
          Circle(
            circleId: const CircleId('accuracy'),
            center: LatLng(latest!.lat, latest.lng),
            radius: latest.accuracyM!,
            strokeWidth: 0,
            fillColor: AppColors.info.withValues(alpha: 0.12),
          ),
      },
      polylines: {
        if (state.trail.length > 1)
          Polyline(
            polylineId: const PolylineId('trail'),
            points: [for (final p in state.trail) LatLng(p.lat, p.lng)],
            width: 4,
            color: AppColors.primary,
          ),
      },
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({
    required this.childName,
    required this.state,
    required this.onAddPlace,
  });

  final String childName;
  final ParentMapState state;
  final VoidCallback onAddPlace;

  /// Where the panel opens, as a share of the screen.
  static const double resting = 0.38;

  List<Widget> _places(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<ParentMapCubit>();
    return [
      Text(s.mapZones, style: AppText.rowTitleStrong),
      const SizedBox(height: 4),
      Text(
        s.mapZonesHint(childName),
        style: AppText.meta.copyWith(color: AppColors.textSecondary),
      ),
      for (final zone in state.zones)
        DsRow(
          key: ValueKey('map-zone-${zone.id}'),
          title: zone.name,
          subtitle: s.mapZoneRadius(zone.radiusM),
          trailing: Semantics(
            button: true,
            label: s.mapZoneDelete,
            child: Pressable(
              key: ValueKey('map-zone-remove-${zone.id}'),
              onTap: state.saving ? null : () => _removeZone(context, zone),
              scale: 0.9,
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 24,
                  color: AppColors.danger,
                ),
              ),
            ),
          ),
          onTap: () => _editZone(context, cubit, childName, zone: zone),
        ),
      const SizedBox(height: 12),
      if (state.canAddZone)
        DsPrimaryButton(
          key: const ValueKey('map-add-place'),
          label: s.mapAddPlace,
          onTap: state.saving || state.loading ? null : onAddPlace,
        )
      else
        Text(
          s.mapZonesFull,
          style: AppText.meta.copyWith(color: AppColors.textSecondary),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<ParentMapCubit>();
    return DraggableScrollableSheet(
      initialChildSize: resting,
      minChildSize: 0.2,
      maxChildSize: 0.85,
      builder: (context, scroll) => Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: AppShadows.hairline,
        ),
        child: ListView(
          controller: scroll,
          padding: EdgeInsets.fromLTRB(
            20,
            10,
            20,
            20 + MediaQuery.viewPaddingOf(context).bottom,
          ),
          children: [
            Center(
              child: Container(
                width: 36,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.track,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(childName, style: AppText.title3),
            if (_status(context) case final status?) ...[
              const SizedBox(height: 4),
              Text(
                status.$1,
                key: const ValueKey('map-status'),
                style: AppText.meta.copyWith(
                  color: status.$2 ? AppColors.danger : AppColors.textSecondary,
                ),
              ),
            ],
            if (state.failed) ...[
              const SizedBox(height: 14),
              Text(s.mapLoadFailed, style: AppText.bodyRegular),
              const SizedBox(height: 10),
              DsPrimaryButton.secondary(
                label: s.retry,
                onTap: () => cubit.load(),
              ),
            ],
            const SizedBox(height: 6),
            DsRow(
              title: s.mapSharing,
              trailing: DsSwitch(
                key: const ValueKey('map-sharing'),
                value: state.sharing,
                onChanged: state.loading || state.saving
                    ? null
                    : (on) async {
                        if (!await cubit.setSharing(on) && context.mounted) {
                          DsToast.show(
                            context,
                            s.mapSaveFailed,
                            success: false,
                          );
                        }
                      },
              ),
            ),
            if (!state.sharing && !state.loading)
              Text(
                s.mapSharingOff(childName),
                style: AppText.bodyRegular.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            if (state.sharing) ...[
              const SizedBox(height: 6),
              // Until there is a place, adding one comes before the trail.
              if (state.zones.isEmpty && !state.loading) ...[
                ..._places(context),
                const SizedBox(height: 22),
              ],
              _Days(state: state),
              if (!state.loading && state.trail.isEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  s.mapNoPoints,
                  style: AppText.meta.copyWith(color: AppColors.textSecondary),
                ),
              ],
              if (state.zones.isNotEmpty) ...[
                const SizedBox(height: 22),
                ..._places(context),
              ],
            ],
          ],
        ),
      ),
    );
  }

  /// One line under the child's name, and whether it is a problem.
  (String, bool)? _status(BuildContext context) {
    final s = S.of(context);
    final locale = Localizations.localeOf(context).toString();
    final phone = state.phone;
    if (state.loading && state.latest == null) return null;
    if (!phone.paired) return (s.mapNoPhone(childName), true);
    if (!state.sharing) return null;
    if (phone.turnedOff) return (s.mapTurnedOff(childName), true);
    final seen = phone.lastSeenAt;
    if (seen != null &&
        DateTime.now().difference(seen) > const Duration(minutes: 15)) {
      return (s.mapOffline(_when(seen, locale)), true);
    }
    final latest = state.latest;
    if (latest == null) return (s.mapWaiting(childName), false);
    return (s.mapHereSince(_when(latest.recordedAt, locale)), false);
  }

  /// "14:05" today, "12 Nov 14:05" before that.
  static String _when(DateTime at, String locale) {
    final now = DateTime.now();
    final today =
        at.year == now.year && at.month == now.month && at.day == now.day;
    return today
        ? DateFormat.Hm(locale).format(at)
        : DateFormat.MMMd(locale).add_Hm().format(at);
  }
}

/// Today and the six days before it. History goes back 30 days.
class _Days extends StatelessWidget {
  const _Days({required this.state});

  final ParentMapState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ParentMapCubit>();
    final locale = Localizations.localeOf(context).toString();
    final today = cubit.today;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < 7; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Builder(
              builder: (context) {
                final day = DateTime(today.year, today.month, today.day - i);
                return DsCategoryChip(
                  key: ValueKey('map-day-$i'),
                  label: i == 0
                      ? S.of(context).mapToday
                      : DateFormat.MMMd(locale).format(day),
                  selected: state.day == day,
                  onTap: () => cubit.selectDay(day),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

/// Asks first: the alerts for the place stop with it.
Future<void> _removeZone(BuildContext context, SafeZone zone) async {
  final cubit = context.read<ParentMapCubit>();
  final sure = await showDsSheet<bool>(
    context: context,
    builder: (sheetContext) {
      final s = S.of(sheetContext);
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(s.mapZoneDeleteAsk(zone.name), style: AppText.title3),
          const SizedBox(height: 20),
          DsPrimaryButton(
            key: const ValueKey('map-zone-remove-yes'),
            label: s.mapZoneDelete,
            background: AppColors.danger,
            shadow: const [],
            onTap: () => Navigator.of(sheetContext).pop(true),
          ),
          const SizedBox(height: 10),
          DsPrimaryButton.secondary(
            label: s.cancel,
            onTap: () => Navigator.of(sheetContext).pop(false),
          ),
        ],
      );
    },
  );
  if (sure != true || await cubit.deleteZone(zone) || !context.mounted) return;
  DsToast.show(context, S.of(context).mapSaveFailed, success: false);
}

/// Adds a zone at [lat]/[lng], or edits [zone].
Future<void> _editZone(
  BuildContext context,
  ParentMapCubit cubit,
  String childName, {
  SafeZone? zone,
  double? lat,
  double? lng,
}) {
  return showDsSheet<void>(
    context: context,
    builder: (sheetContext) => BlocProvider.value(
      value: cubit,
      child: _ZoneForm(zone: zone, lat: lat, lng: lng),
    ),
  );
}

class _ZoneForm extends StatefulWidget {
  const _ZoneForm({this.zone, this.lat, this.lng});

  final SafeZone? zone;
  final double? lat;
  final double? lng;

  @override
  State<_ZoneForm> createState() => _ZoneFormState();
}

class _ZoneFormState extends State<_ZoneForm> {
  late final TextEditingController _name = TextEditingController(
    text: widget.zone?.name ?? '',
  );
  late double _radius = (widget.zone?.radiusM ?? 200).toDouble();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final cubit = context.read<ParentMapCubit>();
    final s = S.of(context);
    final name = _name.text.trim();
    if (name.isEmpty) return;
    final zone = widget.zone;
    final ok = zone == null
        ? await cubit.addZone(
            name: name,
            lat: widget.lat!,
            lng: widget.lng!,
            radiusM: _radius.round(),
          )
        : await cubit.updateZone(zone, name: name, radiusM: _radius.round());
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop();
    } else if (cubit.hitFreeLimit) {
      // The Safini Pro sheet is already on top: take this one from under it.
      final route = ModalRoute.of(context);
      if (route != null) Navigator.of(context).removeRoute(route);
    } else {
      DsToast.show(context, s.mapSaveFailed, success: false);
    }
  }

  Future<void> _delete() async {
    final s = S.of(context);
    final ok = await context.read<ParentMapCubit>().deleteZone(widget.zone!);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop();
    } else {
      DsToast.show(context, s.mapSaveFailed, success: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final saving = context.select((ParentMapCubit c) => c.state.saving);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(widget.zone?.name ?? s.mapAddZoneTitle, style: AppText.title3),
          const SizedBox(height: 16),
          TextField(
            key: const ValueKey('map-zone-name'),
            controller: _name,
            maxLength: 40,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: s.mapZoneName,
              hintText: s.mapZoneNameHint,
              counterText: '',
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          Text(s.mapZoneRadius(_radius.round()), style: AppText.rowTitle),
          Slider(
            key: const ValueKey('map-zone-radius'),
            value: _radius,
            min: SafeZone.minRadius.toDouble(),
            max: SafeZone.maxRadius.toDouble(),
            divisions: (SafeZone.maxRadius - SafeZone.minRadius) ~/ 50,
            activeColor: AppColors.primary,
            onChanged: (value) => setState(() => _radius = value),
          ),
          const SizedBox(height: 12),
          DsPrimaryButton(
            key: const ValueKey('map-zone-save'),
            label: s.save,
            busy: saving,
            onTap: _name.text.trim().isEmpty ? null : _save,
          ),
          if (widget.zone != null) ...[
            const SizedBox(height: 9),
            DsPrimaryButton.secondary(
              key: const ValueKey('map-zone-delete'),
              label: s.mapZoneDelete,
              onTap: saving ? null : _delete,
            ),
          ],
        ],
      ),
    );
  }
}
