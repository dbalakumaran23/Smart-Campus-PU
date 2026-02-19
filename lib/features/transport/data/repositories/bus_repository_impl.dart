import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/bus_location.dart';
import '../../domain/repositories/bus_repository.dart';
import '../datasources/bus_remote_data_source.dart';
import '../models/bus_location_model.dart';

class BusRepositoryImpl implements BusRepository {
  final BusRemoteDataSource remoteDataSource;

  BusRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> updateBusLocation(BusLocation location) async {
    final model = BusLocationModel(
      busId: location.busId,
      driverId: location.driverId,
      latitude: location.latitude,
      longitude: location.longitude,
      heading: location.heading,
      speed: location.speed,
      lastUpdated: location.lastUpdated,
    );
    try {
      await remoteDataSource.updateBusLocation(model);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<List<BusLocation>> getBusLocationsStream() {
    return remoteDataSource.getBusLocationsStream();
  }
}
