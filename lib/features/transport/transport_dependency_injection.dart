import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'data/datasources/bus_remote_data_source.dart';
import 'data/datasources/bus_remote_data_source_impl.dart';
import 'data/repositories/bus_repository_impl.dart';
import 'domain/repositories/bus_repository.dart';

// Data Sources
final busRemoteDataSourceProvider = Provider<BusRemoteDataSource>((ref) {
  return BusRemoteDataSourceImpl(supabaseClient: Supabase.instance.client);
});

// Repositories
final busRepositoryProvider = Provider<BusRepository>((ref) {
  return BusRepositoryImpl(remoteDataSource: ref.watch(busRemoteDataSourceProvider));
});
