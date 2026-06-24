import 'package:google_maps_flutter/google_maps_flutter.dart';

class EmergencyRequestModel {
  final LatLng latLng;
  final String address;

  EmergencyRequestModel({
    required this.latLng,
    required this.address,
  });
}
