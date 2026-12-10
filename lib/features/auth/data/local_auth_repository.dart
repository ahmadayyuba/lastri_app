import '../../../core/constants/app_constants.dart';
import '../domain/auth_repository.dart';
import '../domain/user_entity.dart';

class LocalAuthRepository implements AuthRepository {
  @override
  Future<UserEntity> signIn({
    required String email,
    required String password,
    UserRole? previewRole,
  }) async {
    final resolvedRole = previewRole ?? UserRole.pelapor;
    return UserEntity(
      id: 'local-${resolvedRole.dbValue}',
      fullName: resolvedRole.label,
      email: email.trim(),
      role: resolvedRole,
    );
  }

  @override
  Future<void> signOut() async {}
}