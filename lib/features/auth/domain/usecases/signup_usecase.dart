import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignUpUseCase implements UseCase<User, SignUpParams> {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  @override
  Future<Either<Failure, User>> call(SignUpParams params) async {
    return await repository.signUp(email: params.email, password: params.password, role: params.role);
  }
}

class SignUpParams extends Equatable {
  final String email;
  final String password;
  final UserRole role;

  const SignUpParams({required this.email, required this.password, required this.role});

  @override
  List<Object?> get props => [email, password, role];
}
