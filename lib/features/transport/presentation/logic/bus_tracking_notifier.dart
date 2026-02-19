import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../../domain/entities/bus_location.dart';
import '../../domain/repositories/bus_repository.dart';
import '../../../auth/presentation/logic/auth_notifier.dart';
import '../../transport_dependency_injection.dart';

class BusTrackingState {
  final bool isTracking;
  final BusLocation? lastLocation;
  final String? error;

  const BusTrackingState({this.isTracking = false, this.lastLocation, this.error});

  BusTrackingState copyWith({bool? isTracking, BusLocation? lastLocation, String? error}) {
    return BusTrackingState(
      isTracking: isTracking ?? this.isTracking,
      lastLocation: lastLocation ?? this.lastLocation,
      error: error,
    );
  }
}

class BusTrackingNotifier extends Notifier<BusTrackingState> {
  StreamSubscription<Position>? _positionStreamSubscription;

  @override
  BusTrackingState build() {
    return const BusTrackingState();
  }

  Future<void> startTracking(String busId) async {
    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      final requested = await Geolocator.requestPermission();
      if (requested == LocationPermission.denied) {
        state = state.copyWith(error: 'Location permission denied');
        return;
      }
    }
    
    if (permission == LocationPermission.deniedForever) {
      state = state.copyWith(error: 'Location permission denied forever');
      return;
    }

    state = state.copyWith(isTracking: true, error: null);
    
    final user = ref.read(authStateProvider).user;
    if (user == null) {
      state = state.copyWith(error: 'User not logged in', isTracking: false);
      return;
    }

    final repository = ref.read(busRepositoryProvider);

    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    _positionStreamSubscription = Geolocator.getPositionStream(locationSettings: locationSettings).listen(
      (Position position) {
        final location = BusLocation(
          busId: busId, // This should come from driver selection or assignment
          driverId: user.id,
          latitude: position.latitude,
          longitude: position.longitude,
          heading: position.heading,
          speed: position.speed,
          lastUpdated: DateTime.now(),
        );

        state = state.copyWith(lastLocation: location);
        repository.updateBusLocation(location);
      },
      onError: (error) {
        state = state.copyWith(error: error.toString(), isTracking: false);
        stopTracking();
      },
    );
  }

  void stopTracking() {
    _positionStreamSubscription?.cancel();
    _positionStreamSubscription = null;
    state = state.copyWith(isTracking: false);
  }
}

// Dependency Injection for Feature
// Pass repository provider separately to avoid circular dependencies if needed, 
// but here we define it in transport_dependency_injection.dart usually.
// For simplicity, we assume global providers here or define them.

final busTrackingProvider = NotifierProvider<BusTrackingNotifier, BusTrackingState>(BusTrackingNotifier.new);
