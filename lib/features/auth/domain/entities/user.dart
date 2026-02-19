import 'package:equatable/equatable.dart';

enum UserRole { student, driver, vendor, admin, guest }

class User extends Equatable {
  final String id;
  final String email;
  final UserRole role;
  final String? name; // Optional name

  const User({
    required this.id,
    required this.email,
    required this.role,
    this.name,
  });

  @override
  List<Object?> get props => [id, email, role, name];
}
