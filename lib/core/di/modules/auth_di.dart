import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:lamastore/core/networking/services/email_password_sign_in_service.dart';
import 'package:lamastore/core/networking/services/user_auth_service.dart';
import 'package:lamastore/features/Auth/data/repositories_impl/auth_repository_impl.dart';
import 'package:lamastore/core/networking/services/google_sign_up_service.dart';
import 'package:lamastore/features/Auth/domain/repositories/auth_repository.dart';

void configureAuthDependencies(GetIt sl) {
  final GoogleSignIn signIn = GoogleSignIn.instance;
  signIn.initialize(
    serverClientId:
        '609256052281-mtljsqq98k0d633ll007rs0r7j6i1kr0.apps.googleusercontent.com',
  );

  // Register external dependencies
  sl.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn.instance);
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<EmailPasswordSignInService>(
    () => EmailPasswordSignInService(sl.get<FirebaseAuth>()),
  );

  // Register services
  sl.registerLazySingleton<GoogleSignUpService>(
    () => GoogleSignUpService(sl.get<GoogleSignIn>(), sl.get<FirebaseAuth>()),
  );
  sl.registerLazySingleton<UserAuthService>(
    () => UserAuthService(sl.get<FirebaseAuth>()),
  );
  // Register repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      sl.get<GoogleSignUpService>(),
      sl.get<EmailPasswordSignInService>(),
      sl.get<UserAuthService>(),
    ),
  );
}
