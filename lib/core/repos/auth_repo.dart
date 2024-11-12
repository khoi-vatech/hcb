import 'package:dartz/dartz.dart';

import '../../entities/data_error.dart';
import '../../entities/user_entity.dart';


abstract class AuthRepo {
  Future<Either<DataError, UserEntity?>> login({
    required String username,
    required String password,
  });
}
