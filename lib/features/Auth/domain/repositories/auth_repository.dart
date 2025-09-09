import 'package:lamastore/core/networking/models/service_result.dart';
import 'package:lamastore/features/Auth/domain/entity/user_entity.dart';

abstract class AuthRepository {
  Future<ServiceResult<UserEntity>> signInWithGoogle();
  Future<void> signOut();
  Future<ServiceResult<UserEntity>> signInWithEmailAndPassword(
    String email,
    String password,
  );
  Future<ServiceResult<UserEntity>> signUpWithEmailAndPassword(
    String name,
    String email,
    String password,
  );
  Future<void> sendEmailVerification();
  Future<bool> isVerified();
  String get email;
}
