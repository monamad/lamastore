import 'package:lamastore/core/networking/models/service_result.dart';
import 'package:lamastore/features/Auth/domain/entity/user_entity.dart';

import '../repositories/auth_repository.dart';

class SignInWithGoogleUseCase {
  final AuthRepository _authRepository;
  SignInWithGoogleUseCase(this._authRepository);

  Future<ServiceResult<UserEntity>> execute() {
    return _authRepository.signInWithGoogle();
  }
}
