class RequestModel {
  final String id;
  final String serviceType;
  final String clientName;
  final String clientInitials;
  final double distanceKm;
  final int driveMinutes;
  final int minPrice;
  final int maxPrice;
  final double rating;
  final String timeAgo;

  const RequestModel({
    required this.id,
    required this.serviceType,
    required this.clientName,
    required this.clientInitials,
    required this.distanceKm,
    required this.driveMinutes,
    required this.minPrice,
    required this.maxPrice,
    required this.rating,
    required this.timeAgo,
  });
}
