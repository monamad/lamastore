import 'package:lamastore/core/networking/models/service_result.dart';
import 'package:lamastore/features/Auth/domain/entity/user_entity.dart';
import 'package:lamastore/features/Auth/domain/repositories/auth_repository.dart';

class EmailPasswordSignInUseCase {
  final AuthRepository authRepository;

  EmailPasswordSignInUseCase(this.authRepository);

  Future<ServiceResult<UserEntity>> execute(
    String email,
    String password,
  ) async {
    return await authRepository.signInWithEmailAndPassword(email, password);
  }
}
