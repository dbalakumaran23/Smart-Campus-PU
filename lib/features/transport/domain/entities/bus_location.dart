import 'package:equatable/equatable.dart';

class BusLocation extends Equatable {
  final String busId;
  final String driverId;
  final double latitude;
  final double longitude;
  final double heading;
  final double speed;
  final DateTime lastUpdated;

  const BusLocation({
    required this.busId,
    required this.driverId,
    required this.latitude,
    required this.longitude,
    required this.heading,
    required this.speed,
    required this.lastUpdated,
  });

  @override
  List<Object?> get props => [busId, driverId, latitude, longitude, heading, speed, lastUpdated];
}
