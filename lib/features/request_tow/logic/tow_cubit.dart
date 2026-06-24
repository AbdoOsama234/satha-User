import 'dart:math' as math;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'tow_state.dart';

class TowCubit extends Cubit<TowState> {
  TowCubit() : super(TowState.initial());

  void setPickup(String address, LatLng latLng) {
    emit(state.copyWith(
      pickupLocation: address,
      pickupLatLng: latLng,
    ));

    _recalculatePrice();
  }

  void setDropoff(String address, LatLng latLng) {
    emit(state.copyWith(
      dropoffLocation: address,
      dropoffLatLng: latLng,
    ));

    _recalculatePrice();
  }

  void selectType(String type) {
    emit(state.copyWith(selectedType: type));

    _recalculatePrice();
  }

  void setEmergency(bool value) {
    emit(state.copyWith(isEmergency: value));
  }

  void setDateTime(DateTime dt) {
    emit(state.copyWith(selectedDateTime: dt));
  }

  /// ===== حساب المسافة =====
  double _calculateDistanceKm(LatLng a, LatLng b) {
    const earthRadius = 6371;

    final dLat = _deg2rad(b.latitude - a.latitude);
    final dLng = _deg2rad(b.longitude - a.longitude);

    final h = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_deg2rad(a.latitude)) *
            math.cos(_deg2rad(b.latitude)) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);

    return 2 * earthRadius * math.asin(math.sqrt(h));
  }

  double _deg2rad(double deg) => deg * math.pi / 180;

  /// ===== إعادة حساب السعر =====
  void _recalculatePrice() {
    final pickup = state.pickupLatLng;
    final dropoff = state.dropoffLatLng;
    final type = state.selectedType;

    if (pickup == null || dropoff == null || type == null) return;

    final km = _calculateDistanceKm(pickup, dropoff);

    double basePrice = 120;

    switch (type) {
      case 'سطحة هيدروليك':
        basePrice = 180;
        break;

      case 'نقل ثقيل':
        basePrice = 220;
        break;

      case 'مغلقة':
        basePrice = 260;
        break;

      case 'سطحة عادية':
      default:
        basePrice = 120;
    }

    final finalPrice = basePrice + (km * 8);

    emit(state.copyWith(
      distanceKm: km,
      price: finalPrice,
    ));
  }
}
