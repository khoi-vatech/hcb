import 'package:dartz/dartz.dart';

import '../../entities/data_error.dart';

abstract class TestConnectionRepo {
  Future<Either<DataError, bool>> testConnection({
    String? newHost,
    String? newPath,
  });
  Future<Either<DataError, bool>> checkValidDate();
  Future<Either<DataError, List<String>?>> getLoggedUser({
    required String username,
  });
  Future<Either<DataError, bool?>> setLoggedUser({
    String username = '',
  });
}
