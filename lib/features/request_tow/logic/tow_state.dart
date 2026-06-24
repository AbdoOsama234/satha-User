import 'package:google_maps_flutter/google_maps_flutter.dart';

class TowState {
  final bool isEmergency;

  final String? pickupLocation;
  final LatLng? pickupLatLng;

  final String? dropoffLocation;
  final LatLng? dropoffLatLng;

  final String? selectedType;
  final DateTime? selectedDateTime;

  final double? distanceKm;
  final double? price;

  const TowState({
    required this.isEmergency,
    this.pickupLocation,
    this.pickupLatLng,
    this.dropoffLocation,
    this.dropoffLatLng,
    this.selectedType,
    this.selectedDateTime,
    this.distanceKm,
    this.price,
  });

  factory TowState.initial() {
    return const TowState(isEmergency: false);
  }

  bool get isValid =>
      pickupLocation != null &&
          dropoffLocation != null &&
          selectedType != null &&
          selectedDateTime != null &&
          price != null;

  TowState copyWith({
    bool? isEmergency,
    String? pickupLocation,
    LatLng? pickupLatLng,
    String? dropoffLocation,
    LatLng? dropoffLatLng,
    String? selectedType,
    DateTime? selectedDateTime,
    double? distanceKm,
    double? price,
  }) {
    return TowState(
      isEmergency: isEmergency ?? this.isEmergency,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      pickupLatLng: pickupLatLng ?? this.pickupLatLng,
      dropoffLocation: dropoffLocation ?? this.dropoffLocation,
      dropoffLatLng: dropoffLatLng ?? this.dropoffLatLng,
      selectedType: selectedType ?? this.selectedType,
      selectedDateTime: selectedDateTime ?? this.selectedDateTime,
      distanceKm: distanceKm ?? this.distanceKm,
      price: price ?? this.price,
    );
  }
}
