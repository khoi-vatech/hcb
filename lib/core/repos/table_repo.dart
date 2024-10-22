import 'package:dartz/dartz.dart';
import 'package:hcb/entities/data_error.dart';
import 'package:hcb/entities/dto/requests/moved_table_request_dto.dart';
import '../../entities/table_entity.dart';

abstract class TableRepo {
  Future<Either<DataError, List<TableEntity>?>> getTables({String? id});
  Future<Either<DataError, bool>> openTable({
    TableEntity? table,
    bool isOpen = true,
    String? cashierId,
  });

  Future<Either<DataError, bool>> moveTable({
    required MovedTableRequestDto request,
  });
}
