enum ServiceType {
  towing,        // سطحة
  repair,        // إصلاح متنقل
  quickService,  // خدمة سريعة (بطارية - بنشر - وقود)
}

class TowProvider {
  final String name;
  final ServiceType serviceType;
  final bool isNearby;
  final String coverage;
  final double price;
  final double rating;
  final String image;

  const TowProvider({
    required this.name,
    required this.serviceType,
    required this.isNearby,
    required this.coverage,
    required this.price,
    required this.rating,
    required this.image,
  });
}
