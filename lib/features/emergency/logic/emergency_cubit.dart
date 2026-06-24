import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../repository/emergency_repository.dart';
import 'emergency_state.dart';

class EmergencyCubit extends Cubit<EmergencyState> {
  final EmergencyRepository repository;

  EmergencyCubit(this.repository)
      : super(EmergencyInitial());

  Future<void> selectLocation(LatLng latLng) async {
    emit(EmergencyLoading());

    try {
      final address =
      await repository.getAddressFromLatLng(latLng);

      emit(EmergencyLocationSelected(
        latLng: latLng,
        address: address,
      ));
    } catch (e) {
      emit(EmergencyError("فشل تحديد الموقع"));
    }
  }

  Future<void> searchProviders() async {
    emit(EmergencySearching());

    try {
      final providers =
      await repository.getNearbyProviders();

      emit(EmergencyProvidersLoaded(providers));
    } catch (e) {
      emit(EmergencyError("فشل تحميل السطحات"));
    }
  }
}
