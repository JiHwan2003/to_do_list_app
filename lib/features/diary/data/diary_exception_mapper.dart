import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/data/utils/core_exception_mapper.dart';

Failure mapDiaryExceptionToFailure(dynamic e) {
  return mapCoreExceptionToFailure(e);
}
