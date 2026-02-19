import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/bus_location.dart';

abstract class BusRepository {
  Future<Either<Failure, void>> updateBusLocation(BusLocation location);
  Stream<List<BusLocation>> getBusLocationsStream();
}
