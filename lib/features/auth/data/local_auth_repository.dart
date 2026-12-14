import 'package:lastri_app/core/constants/app_constants.dart';
import 'package:lastri_app/features/auth/domain/auth_repository.dart';
import 'package:lastri_app/features/auth/domain/user_entity.dart';

class LocalAuthRepository implements AuthRepository {
  final List<UserEntity> _reporters = [];

  @override
  Future<UserEntity> signIn({
    required String email,
    required String password,
    UserRole? previewRole,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    for (final reporter in _reporters) {
      if (reporter.email.trim().toLowerCase() == normalizedEmail) {
        return reporter;
      }
    }

    final resolvedRole = previewRole ??
        (normalizedEmail.contains('admin')
            ? UserRole.superAdmin
            : UserRole.pelapor);
    return UserEntity(
      id: 'local-${resolvedRole.dbValue}',
      fullName: resolvedRole.label,
      email: email.trim(),
      role: resolvedRole,
    );
  }

  @override
  Future<void> signOut() async {}

  @override
  Future<List<UserEntity>> getReporters() async {
    return List.unmodifiable(_reporters);
  }

  @override
  Future<void> addReporter({
    required String fullName,
    required String email,
  }) async {
    _reporters.add(
      UserEntity(
        id: 'rep-user-${DateTime.now().millisecondsSinceEpoch}',
        fullName: fullName.trim(),
        email: email.trim(),
        role: UserRole.pelapor,
      ),
    );
  }
}