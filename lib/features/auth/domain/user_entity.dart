import '../../../core/constants/app_constants.dart';

class UserEntity {
  final String id;
  final String fullName;
  final String email;
  final UserRole role;
  final bool isActive;

  const UserEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    this.isActive = true,
  });
}