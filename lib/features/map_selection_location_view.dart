import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as maps;
import 'package:geolocator/geolocator.dart';
import 'package:flutter_google_places_sdk/flutter_google_places_sdk.dart' as places;
import 'package:geocoding/geocoding.dart';

import '../core/constants/app_colors.dart';
import '../place_suggestion.dart';

class MapSelectLocationView extends StatefulWidget {
  final String title;
  const MapSelectLocationView({super.key, required this.title});

  @override
  State<MapSelectLocationView> createState() => _MapSelectLocationViewState();
}

class _MapSelectLocationViewState extends State<MapSelectLocationView> {
  late final places.FlutterGooglePlacesSdk _places;
  maps.GoogleMapController? _controller;

  final TextEditingController _searchController = TextEditingController();

  List<PlaceSuggestion> _suggestions = [];
  maps.LatLng? _selectedLatLng;
  String? _address;
  bool _resolvingAddress = false;

  static const maps.LatLng _fallbackLocation =
  maps.LatLng(24.7136, 46.6753); // الرياض

  @override
  void initState() {
    super.initState();
    _places = places.FlutterGooglePlacesSdk(
      'AIzaSyBDJ5s8ORghEYD0ttmVrMgVH334Uk4tMH0', // ⚠️ يفضّل env
    );
    _moveToCurrentLocation();
  }

  /// 📍 موقعي الحالي (safe)
  Future<void> _moveToCurrentLocation() async {
    final permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) return;

    final position = await Geolocator.getCurrentPosition();

    if (!mounted || _controller == null) return;

    _controller!.animateCamera(
      maps.CameraUpdate.newLatLngZoom(
        maps.LatLng(position.latitude, position.longitude),
        15,
      ),
    );
  }

  /// 🔍 Autocomplete
  Future<void> _searchPlaces(String query) async {
    if (query.trim().isEmpty) {
      setState(() => _suggestions.clear());
      return;
    }

    final result = await _places.findAutocompletePredictions(
      query,
      countries: ['SA'],
    );

    if (!mounted) return;

    setState(() {
      _suggestions = result.predictions
          .map(
            (p) => PlaceSuggestion(
          placeId: p.placeId,
          description: p.fullText,
        ),
      )
          .toList();
    });
  }

  /// 📌 اختيار مكان من البحث
  Future<void> _selectPlace(PlaceSuggestion suggestion) async {
    final details = await _places.fetchPlace(
      suggestion.placeId,
      fields: [places.PlaceField.Location, places.PlaceField.Address],
    );

    final location = details.place?.latLng;
    if (location == null || !mounted) return;

    final latLng = maps.LatLng(location.lat, location.lng);

    _controller?.animateCamera(
      maps.CameraUpdate.newLatLngZoom(latLng, 15),
    );

    setState(() {
      _selectedLatLng = latLng;
      _address = details.place?.address;
      _suggestions.clear();
      _searchController.text = suggestion.description;
    });
  }

  /// 🔄 Reverse Geocoding (LatLng → Address)
  Future<String> _getAddressFromLatLng(maps.LatLng latLng) async {
    try {
      final placemarks = await placemarkFromCoordinates(
        latLng.latitude,
        latLng.longitude,
        localeIdentifier: 'ar',
      );

      if (placemarks.isEmpty) return 'موقع محدد على الخريطة';

      final p = placemarks.first;

      return [
        p.street,
        p.subLocality,
        p.locality,
        p.administrativeArea,
      ].where((e) => e != null && e!.isNotEmpty).join('، ');
    } catch (_) {
      return 'موقع محدد على الخريطة';
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(widget.title),
      ),
      body: Stack(
        children: [
          /// 🗺 Map
          maps.GoogleMap(
            initialCameraPosition: const maps.CameraPosition(
              target: _fallbackLocation,
              zoom: 14,
            ),
            onMapCreated: (c) => _controller = c,
            onTap: (latLng) async {
              setState(() {
                _resolvingAddress = true;
                _selectedLatLng = latLng;
              });

              final address = await _getAddressFromLatLng(latLng);

              if (!mounted) return;

              setState(() {
                _address = address;
                _resolvingAddress = false;
              });
            },
            markers: _selectedLatLng == null
                ? {}
                : {
              maps.Marker(
                markerId: const maps.MarkerId('selected'),
                position: _selectedLatLng!,
              ),
            },
          ),

          /// 🔍 Search + Suggestions
          Positioned(
            top: 12,
            left: 16,
            right: 16,
            child: Column(
              children: [
                Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(14),
                  child: TextField(
                    controller: _searchController,
                    onChanged: _searchPlaces,
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.right,
                    decoration: const InputDecoration(
                      hintText: 'ابحث عن مكان',
                      prefixIcon: Icon(Icons.search),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(14),
                    ),
                  ),
                ),

                if (_suggestions.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1C1E),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: _suggestions.length,
                      separatorBuilder: (_, __) => const Divider(
                        height: 1,
                        color: Color(0xFF2A2A2A),
                      ),
                      itemBuilder: (_, i) {
                        final s = _suggestions[i];
                        return ListTile(
                          onTap: () => _selectPlace(s),
                          leading: const Icon(
                            Icons.location_on_outlined,
                            color:AppColors.primaryLight,
                          ),
                          title: Text(
                            s.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textDirection: TextDirection.rtl,
                            style: const TextStyle(color: Colors.white),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),

          /// ⏳ Loading address
          if (_resolvingAddress)
            const Positioned(
              bottom: 90,
              left: 0,
              right: 0,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),

          /// ✅ Confirm
          if (_selectedLatLng != null && !_resolvingAddress)
            Positioned(
              bottom: 20,
              left: 16,
              right: 16,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryLight,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.pop(context, {
                    'latLng': _selectedLatLng,
                    'address': _address ?? 'موقع محدد',
                  });
                },
                child: const Text(
                  'تأكيد الموقع',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
