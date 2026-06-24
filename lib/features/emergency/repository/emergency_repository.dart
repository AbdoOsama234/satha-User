import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../home/data/tow_provider_data.dart';
import '../../home/data/tow_provider_model.dart';

class EmergencyRepository {

  Future<Position> getCurrentLocation() async {
    final permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception("Location permission denied");
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<String> getAddressFromLatLng(LatLng latLng) async {
    final placemarks = await placemarkFromCoordinates(
      latLng.latitude,
      latLng.longitude,
      localeIdentifier: 'ar',
    );

    if (placemarks.isEmpty) return 'موقع محدد';

    final p = placemarks.first;

    return [
      p.street,
      p.subLocality,
      p.locality,
    ].where((e) => e != null && e!.isNotEmpty).join('، ');
  }

  Future<List<TowProvider>> getNearbyProviders() async {
    await Future.delayed(const Duration(seconds: 2));

    return towProviders.where((p) => p.isNearby).toList();
  }
}
