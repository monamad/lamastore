import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_result.freezed.dart';

@freezed
class ServiceResult<T> with _$ServiceResult<T> {
  const factory ServiceResult.success({required T data}) = _Success<T>;
  const factory ServiceResult.failure({required String message}) = _Failure<T>;
}
