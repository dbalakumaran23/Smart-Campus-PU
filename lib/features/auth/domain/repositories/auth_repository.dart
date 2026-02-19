import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login({required String email, required String password});
  Future<Either<Failure, User>> signUp({required String email, required String password, required UserRole role});
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, User>> getCurrentUser();
}
