import 'package:dartz/dartz.dart';
import '../errors/failures.dart';

/// 🎯 Base UseCase
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// 📭 No Parameters
class NoParams {
  const NoParams();
}
