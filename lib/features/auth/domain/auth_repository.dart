import '../../../core/constants/app_constants.dart';
import 'user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> signIn({
    required String email,
    required String password,
    UserRole? previewRole,
  });

  Future<void> signOut();

  Future<List<UserEntity>> getReporters();

  Future<void> addReporter({
    required String fullName,
    required String email,
  });
}