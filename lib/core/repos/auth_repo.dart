import 'package:dartz/dartz.dart';
import 'package:hcb/entities/data_error.dart';
import 'package:hcb/entities/user_entity.dart';

abstract class AuthRepo {
  Future<Either<DataError, UserEntity?>> login({
    required String username,
    required String password,
  });
}
