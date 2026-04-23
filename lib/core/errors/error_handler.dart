import 'package:dartz/dartz.dart';
import '../constants/app_strings.dart';
import 'exceptions.dart';
import 'failures.dart';

/// Maps exceptions to typed [Failure]s, keeping repositories clean.
abstract final class ErrorHandler {
  static Either<Failure, T> handle<T>(T Function() call) {
    try {
      return Right(call());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return const Left(UnexpectedFailure(AppStrings.unexpectedFailureMessage));
    }
  }
}
