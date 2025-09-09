import 'package:get_it/get_it.dart';
import 'package:lamastore/core/di/modules/auth_di.dart';

class Di {
  final getIt = GetIt.instance;
  void setup() {
    configureAuthDependencies(getIt);
  }
}
