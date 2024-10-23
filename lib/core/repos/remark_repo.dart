import 'package:dartz/dartz.dart';
import '../../entities/data_error.dart';
import '../../entities/remark_entity.dart';

abstract class RemarkRepo {
  Future<Either<DataError, List<RemarkEntity>?>> getRemarks({
    required String subMenuId,
  });
}
