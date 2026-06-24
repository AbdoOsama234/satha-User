import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../home/data/tow_provider_model.dart';

abstract class EmergencyState {}

class EmergencyInitial extends EmergencyState {}

class EmergencyLoading extends EmergencyState {}

class EmergencyLocationSelected extends EmergencyState {
  final LatLng latLng;
  final String address;

  EmergencyLocationSelected({
    required this.latLng,
    required this.address,
  });
}

class EmergencySearching extends EmergencyState {}

class EmergencyProvidersLoaded extends EmergencyState {
  final List<TowProvider> providers;

  EmergencyProvidersLoaded(this.providers);
}

class EmergencyError extends EmergencyState {
  final String message;
  EmergencyError(this.message);
}
