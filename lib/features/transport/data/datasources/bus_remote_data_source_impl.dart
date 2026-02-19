import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/error/exceptions.dart';
import '../datasources/bus_remote_data_source.dart';
import '../models/bus_location_model.dart';

class BusRemoteDataSourceImpl implements BusRemoteDataSource {
  final SupabaseClient supabaseClient;

  BusRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<void> updateBusLocation(BusLocationModel location) async {
    try {
      await supabaseClient.from('bus_locations').upsert(location.toJson(), onConflict: 'driver_id');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Stream<List<BusLocationModel>> getBusLocationsStream() {
    return supabaseClient
        .from('bus_locations')
        .stream(primaryKey: ['id'])
        .map((data) => data.map((json) => BusLocationModel.fromJson(json)).toList());
  }
}
