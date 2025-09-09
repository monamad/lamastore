import 'package:lamastore/core/networking/models/service_result.dart';
import 'package:lamastore/features/Auth/domain/entity/user_entity.dart';
import 'package:lamastore/features/Auth/domain/repositories/auth_repository.dart';

class EmailPasswordSignUpUseCase {
  final AuthRepository authRepository;

  EmailPasswordSignUpUseCase(this.authRepository);

  Future<ServiceResult<UserEntity>> execute(
    String email,
    String password,
    String username,
  ) async {
    print('here in usecase');
    return await authRepository.signUpWithEmailAndPassword(
      username,
      email,
      password,
    );
  }
}
