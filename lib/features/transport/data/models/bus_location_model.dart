import '../../domain/entities/bus_location.dart';

class BusLocationModel extends BusLocation {
  const BusLocationModel({
    required super.busId,
    required super.driverId,
    required super.latitude,
    required super.longitude,
    required super.heading,
    required super.speed,
    required super.lastUpdated,
  });

  factory BusLocationModel.fromJson(Map<String, dynamic> json) {
    return BusLocationModel(
      busId: json['bus_id'] as String,
      driverId: json['driver_id'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      heading: (json['heading'] as num).toDouble(),
      speed: (json['speed'] as num).toDouble(),
      lastUpdated: DateTime.parse(json['last_updated'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bus_id': busId,
      'driver_id': driverId,
      'latitude': latitude,
      'longitude': longitude,
      'heading': heading,
      'speed': speed,
      'last_updated': lastUpdated.toIso8601String(),
    };
  }
}
