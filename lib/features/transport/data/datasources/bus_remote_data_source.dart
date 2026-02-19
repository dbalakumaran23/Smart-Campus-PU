import '../models/bus_location_model.dart';

abstract class BusRemoteDataSource {
  Future<void> updateBusLocation(BusLocationModel location);
  Stream<List<BusLocationModel>> getBusLocationsStream();
}
