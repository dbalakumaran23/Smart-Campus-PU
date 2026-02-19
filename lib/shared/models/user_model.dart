
enum UserRole {
  guest,
  student,
  staff,
  admin,
  driver,
  vendor,
}

class UserModel {
  final String id;
  final String email;
  final String name;
  final UserRole role;

  const UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
  });

  factory UserModel.guest() {
    return const UserModel(
      id: 'guest',
      email: '',
      name: 'Guest',
      role: UserRole.guest,
    );
  }
}
