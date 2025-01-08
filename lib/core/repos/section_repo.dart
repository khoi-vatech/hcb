import 'package:dartz/dartz.dart';
import '../../entities/data_error.dart';
import '../../entities/section_entity.dart';

abstract class SectionRepo {
  Future<Either<DataError, List<SectionEntity>?>> getSections();
}
