import 'dart:math';

enum OrderStatus { pending, accepted, completed, cancelled }

class TowOrder {
  final String id;
  final String pickup;
  final String dropoff;
  final String truckType;
  final DateTime dateTime;
  final double distanceKm;
  final double price;
  final OrderStatus status;
  final String providerName;

  // ====== NEW FIELDS ======
  final String? vehicleType;
  final bool hasIssue;
  final String? issueType;
  final String? issueDescription;
  final bool isUrgent;
  final String paymentMethod;

  const TowOrder(
      this.providerName, {
        required this.id,
        required this.pickup,
        required this.dropoff,
        required this.truckType,
        required this.dateTime,
        required this.distanceKm,
        required this.price,
        required this.status,

        // ===== NEW REQUIRED DEFAULTS =====
        this.vehicleType,
        this.hasIssue = false,
        this.issueType,
        this.issueDescription,
        this.isUrgent = false,
        this.paymentMethod = "cash",
      });

  TowOrder copyWith({
    String? pickup,
    String? dropoff,
    String? truckType,
    DateTime? dateTime,
    double? distanceKm,
    double? price,
    OrderStatus? status,
    String? providerName,
    String? vehicleType,
    bool? hasIssue,
    String? issueType,
    String? issueDescription,
    bool? isUrgent,
    String? paymentMethod,
  }) {
    return TowOrder(
      providerName ?? this.providerName,
      id: id,
      pickup: pickup ?? this.pickup,
      dropoff: dropoff ?? this.dropoff,
      truckType: truckType ?? this.truckType,
      dateTime: dateTime ?? this.dateTime,
      distanceKm: distanceKm ?? this.distanceKm,
      price: price ?? this.price,
      status: status ?? this.status,
      vehicleType: vehicleType ?? this.vehicleType,
      hasIssue: hasIssue ?? this.hasIssue,
      issueType: issueType ?? this.issueType,
      issueDescription:
      issueDescription ?? this.issueDescription,
      isUrgent: isUrgent ?? this.isUrgent,
      paymentMethod:
      paymentMethod ?? this.paymentMethod,
    );
  }

  static double deg2rad(double deg) =>
      deg * pi / 180;
}
